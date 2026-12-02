<template>
  <section class="report-panel" aria-labelledby="rental-report-title">
    <header class="report-heading">
      <div>
        <p class="eyebrow">RENTAL PERFORMANCE</p>
        <h2 id="rental-report-title">{{ title }}</h2>
        <p class="report-description">{{ rangeLabel }}</p>
      </div>
      <button class="refresh-button" type="button" :disabled="loading" @click="loadReport">
        {{ loading ? 'Updating…' : 'Update report' }}
      </button>
    </header>

    <div class="report-controls">
      <label>
        Period
        <select v-model="period" @change="loadReport">
          <option value="day">Day</option>
          <option value="week">Week</option>
          <option value="month">Month</option>
          <option value="custom">Custom range</option>
        </select>
      </label>

      <label v-if="period === 'day' || period === 'week'">
        {{ period === 'day' ? 'Date' : 'Choose a date in the week' }}
        <input v-model="selectedDate" type="date" @change="loadReport" />
      </label>
      <label v-else-if="period === 'month'">
        Month
        <input v-model="selectedMonth" type="month" @change="loadReport" />
      </label>
      <template v-else>
        <label>From<input v-model="customFrom" type="date" @change="loadReport" /></label>
        <label>To<input v-model="customTo" type="date" :min="customFrom" @change="loadReport" /></label>
      </template>

      <label class="chart-metric-control">
        Chart
        <select v-model="chartMetric">
          <option value="rental_value">Rental sales value</option>
          <option value="bookings">Approved rentals</option>
        </select>
      </label>
    </div>

    <p v-if="error" class="report-message error-message" role="alert">{{ error }}</p>
    <p v-else-if="loading && !report" class="report-message">Loading report…</p>
    <template v-else-if="report">
      <div class="report-summary">
        <article>
          <span>Approved rentals</span>
          <strong>{{ number(report.summary?.approved_bookings) }}</strong>
          <small>Pickup dates within this period</small>
        </article>
        <article>
          <span>Rental sales value</span>
          <strong>{{ money(report.summary?.approved_rental_value) }}</strong>
          <small>Approved booking value</small>
        </article>
        <article>
          <span>Average per rental</span>
          <strong>{{ money(report.summary?.average_booking_value) }}</strong>
          <small>For approved rentals in this period</small>
        </article>
      </div>

      <div class="chart-title-row">
        <div>
          <h3>{{ chartMetric === 'rental_value' ? 'Rental sales by date' : 'Approved rentals by date' }}</h3>
          <p>{{ chartMetric === 'rental_value' ? 'PHP value grouped by pickup date' : 'Approved bookings grouped by pickup date' }}</p>
        </div>
        <strong>{{ chartMetric === 'rental_value' ? money(report.summary?.approved_rental_value) : number(report.summary?.approved_bookings) }}</strong>
      </div>

      <div class="chart-scroll" role="img" :aria-label="chartLabel">
        <div v-for="item in report.series" :key="item.date" class="chart-column" :title="tooltip(item)">
          <span class="bar-value">{{ compactValue(item) }}</span>
          <div class="bar-area"><i :style="{ height: barHeight(item) }"></i></div>
          <small>{{ axisLabel(item.date) }}</small>
        </div>
      </div>
      <p class="report-footnote">Sales value is calculated from approved rental amounts and discounts. Uploaded payment proof is not treated as confirmed cash collection.</p>
    </template>
  </section>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import api from '@/api'

const props = defineProps({
  endpoint: { type: String, required: true },
  title: { type: String, default: 'Rentals and sales' },
})

const today = new Date()
const localDate = (date) => `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`
const localMonth = (date) => `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}`
const period = ref('month')
const selectedDate = ref(localDate(today))
const selectedMonth = ref(localMonth(today))
const customFrom = ref(`${localMonth(today)}-01`)
const customTo = ref(localDate(today))
const chartMetric = ref('rental_value')
const report = ref(null)
const loading = ref(false)
const error = ref('')

function localDateObject(value) {
  const [year, month, day] = value.split('-').map(Number)
  return new Date(year, month - 1, day, 12)
}

const range = computed(() => {
  if (period.value === 'day') return { from: selectedDate.value, to: selectedDate.value }
  if (period.value === 'week') {
    const start = localDateObject(selectedDate.value)
    start.setDate(start.getDate() - ((start.getDay() + 6) % 7))
    const end = new Date(start)
    end.setDate(end.getDate() + 6)
    return { from: localDate(start), to: localDate(end) }
  }
  if (period.value === 'month') {
    const [year, month] = selectedMonth.value.split('-').map(Number)
    return { from: `${selectedMonth.value}-01`, to: localDate(new Date(year, month, 0, 12)) }
  }
  return { from: customFrom.value, to: customTo.value }
})

const rangeLabel = computed(() => {
  if (!range.value.from || !range.value.to) return 'Choose a date range.'
  const format = (value) => localDateObject(value).toLocaleDateString(undefined, { dateStyle: 'medium' })
  return range.value.from === range.value.to ? format(range.value.from) : `${format(range.value.from)} – ${format(range.value.to)}`
})
const number = (value) => new Intl.NumberFormat().format(Number(value || 0))
const money = (value) => new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP', maximumFractionDigits: 0 }).format(Number(value || 0))
const maxValue = computed(() => Math.max(0, ...(report.value?.series || []).map((item) => Number(item[chartMetric.value] || 0))))
const chartLabel = computed(() => `${chartMetric.value === 'rental_value' ? 'Rental sales value' : 'Approved rentals'} from ${rangeLabel.value}`)

function axisLabel(value) {
  const date = localDateObject(value)
  if (period.value === 'day') return date.toLocaleDateString(undefined, { weekday: 'short' })
  if (period.value === 'week') return date.toLocaleDateString(undefined, { weekday: 'short' })
  if (period.value === 'month') return String(date.getDate())
  return date.toLocaleDateString(undefined, { month: 'short', day: 'numeric' })
}

function compactValue(item) {
  const value = Number(item[chartMetric.value] || 0)
  if (chartMetric.value === 'bookings') return number(value)
  return value ? new Intl.NumberFormat('en-PH', { notation: 'compact', maximumFractionDigits: 1 }).format(value) : '₱0'
}

function barHeight(item) {
  const value = Number(item[chartMetric.value] || 0)
  return value && maxValue.value ? `${Math.max(4, value / maxValue.value * 100)}%` : '0%'
}

function tooltip(item) {
  const date = localDateObject(item.date).toLocaleDateString(undefined, { dateStyle: 'full' })
  return `${date}: ${number(item.bookings)} approved rentals, ${money(item.rental_value)}`
}

async function loadReport() {
  const { from, to } = range.value
  if (!from || !to || from > to) {
    error.value = 'Choose a valid date range.'
    return
  }

  loading.value = true
  error.value = ''
  try {
    const response = await api.get(props.endpoint, { params: { from, to } })
    report.value = response.data.data
  } catch (err) {
    error.value = err.response?.data?.message || 'Could not load the rental report.'
  } finally {
    loading.value = false
  }
}

onMounted(loadReport)
</script>

<style scoped>
.report-panel { margin-top: 17px; padding: clamp(18px, 2.5vw, 26px); border: 1px solid var(--line-subtle); border-radius: 18px; color: var(--text-primary); background: var(--surface-card); box-shadow: var(--shadow-card); }
.report-heading, .chart-title-row { display: flex; align-items: flex-start; justify-content: space-between; gap: 18px; }
.eyebrow { margin: 0 0 6px; color: var(--blue); font-size: .68rem; font-weight: 850; letter-spacing: .14em; }
.report-heading h2, .chart-title-row h3 { margin: 0; font-size: 1.15rem; letter-spacing: -.03em; }
.report-description, .chart-title-row p { margin: 6px 0 0; color: var(--text-secondary); font-size: .8rem; }
.refresh-button { min-height: 38px; padding: 0 13px; border: 1px solid var(--line-subtle); border-radius: 10px; color: var(--text-primary); background: var(--surface-raised); font-weight: 700; cursor: pointer; white-space: nowrap; }
.refresh-button:hover { border-color: var(--blue-border); color: var(--blue-ink); }
.refresh-button:disabled { opacity: .65; cursor: wait; }
.report-controls { display: flex; flex-wrap: wrap; align-items: end; gap: 11px; margin: 20px 0 16px; padding: 13px; border: 1px solid var(--line-subtle); border-radius: 13px; background: var(--surface-raised); }
.report-controls label { display: grid; min-width: 145px; gap: 6px; color: var(--text-secondary); font-size: .72rem; font-weight: 750; }
.report-controls input, .report-controls select { min-height: 38px; padding: 0 10px; border: 1px solid var(--line-subtle); border-radius: 9px; color: var(--text-primary); background: var(--surface-card); font: inherit; }
.chart-metric-control { margin-left: auto; }
.report-summary { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 12px; }
.report-summary article { display: grid; min-width: 0; gap: 6px; padding: 15px; border: 1px solid var(--line-subtle); border-radius: 12px; background: var(--surface-raised); }
.report-summary span { color: var(--text-secondary); font-size: .75rem; font-weight: 700; }
.report-summary strong { overflow: hidden; color: var(--text-primary); font-size: clamp(1.15rem, 2vw, 1.65rem); letter-spacing: -.045em; text-overflow: ellipsis; white-space: nowrap; }
.report-summary small { color: var(--text-muted); font-size: .68rem; }
.chart-title-row { align-items: end; margin: 24px 0 8px; }
.chart-title-row > strong { color: var(--blue); font-size: 1rem; }
.chart-scroll { display: flex; min-height: 210px; align-items: stretch; gap: 7px; overflow-x: auto; padding: 12px 4px 0; border-top: 1px solid var(--line-subtle); scrollbar-color: var(--line-subtle) transparent; }
.chart-column { display: grid; width: 48px; min-width: 48px; grid-template-rows: 20px 1fr 21px; justify-items: center; gap: 5px; }
.bar-value { overflow: hidden; max-width: 48px; color: var(--text-muted); font-size: .58rem; text-overflow: ellipsis; white-space: nowrap; }
.bar-area { display: flex; width: 100%; height: 150px; align-items: end; justify-content: center; border-bottom: 1px solid var(--line-subtle); background: repeating-linear-gradient(to top, transparent 0, transparent 36px, var(--line-subtle) 37px, transparent 38px); }
.bar-area i { display: block; width: 24px; min-height: 0; border-radius: 6px 6px 2px 2px; background: linear-gradient(180deg, var(--blue), color-mix(in srgb, var(--blue) 62%, var(--success))); transition: height .2s ease; }
.chart-column small { color: var(--text-muted); font-size: .66rem; }
.report-footnote { margin: 11px 0 0; color: var(--text-muted); font-size: .7rem; line-height: 1.5; }
.report-message { padding: 22px; color: var(--text-secondary); text-align: center; }
.error-message { color: var(--danger); }
@media (max-width: 650px) { .report-heading { align-items: flex-start; flex-direction: column; } .report-controls label { flex: 1 1 140px; } .chart-metric-control { margin-left: 0; } .report-summary { grid-template-columns: 1fr; } }
</style>
