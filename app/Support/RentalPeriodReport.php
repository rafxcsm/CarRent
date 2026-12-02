<?php

namespace App\Support;

use App\Models\Rental;
use Illuminate\Support\Carbon;

class RentalPeriodReport
{
    public function forRange(Carbon $from, Carbon $to, ?int $clientId = null): array
    {
        $series = [];
        $cursor = $from->copy()->startOfDay();
        $lastDay = $to->copy()->startOfDay();

        while ($cursor->lte($lastDay)) {
            $date = $cursor->toDateString();
            $series[$date] = ['date' => $date, 'bookings' => 0, 'rental_value' => 0.0];
            $cursor->addDay();
        }

        $rentals = Rental::query()
            ->whereIn('status', ['approved', 'completed', 'returned'])
            ->whereBetween('rental_start', [$from->copy()->startOfDay(), $to->copy()->endOfDay()])
            ->when($clientId !== null, fn ($query) => $query->where('client_id', $clientId))
            ->with('vehicle:id,rate')
            ->get(['vehicle_id', 'rental_start', 'rental_end', 'daily_rate', 'total_amount', 'discount_status', 'discount_amount']);

        foreach ($rentals as $rental) {
            $date = Carbon::parse($rental->rental_start)->toDateString();
            if (!isset($series[$date])) {
                continue;
            }

            $start = Carbon::parse($rental->rental_start)->startOfDay();
            $end = Carbon::parse($rental->rental_end ?? Carbon::parse($rental->rental_start)->addDay())->startOfDay();
            $days = max(1, (int) $start->diffInDays($end));
            $dailyRate = (float) ($rental->daily_rate ?? $rental->vehicle?->rate ?? 0);
            $value = $rental->total_amount !== null
                ? (float) $rental->total_amount
                : round($dailyRate * $days, 2);

            if ($rental->discount_status === 'verified') {
                $value = round(max(0, $dailyRate - (float) $rental->discount_amount) * $days, 2);
            }

            $series[$date]['bookings']++;
            $series[$date]['rental_value'] += $value;
        }

        $bookingCount = array_sum(array_column($series, 'bookings'));
        $rentalValue = array_sum(array_column($series, 'rental_value'));

        return [
            'from' => $from->toDateString(),
            'to' => $to->toDateString(),
            'summary' => [
                'approved_bookings' => $bookingCount,
                'approved_rental_value' => round($rentalValue, 2),
                'average_booking_value' => $bookingCount > 0 ? round($rentalValue / $bookingCount, 2) : 0,
            ],
            'series' => array_values(array_map(
                fn (array $item) => [...$item, 'rental_value' => round($item['rental_value'], 2)],
                $series
            )),
        ];
    }
}
