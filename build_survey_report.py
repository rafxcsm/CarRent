from docx import Document
from docx.shared import Inches, Pt, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.table import WD_TABLE_ALIGNMENT, WD_CELL_VERTICAL_ALIGNMENT
from docx.oxml import OxmlElement
from docx.oxml.ns import qn


OUTPUT = r"C:\Users\Admin\CarRent\Survey_Results_and_Discussion.docx"


def set_cell_shading(cell, fill):
    tc_pr = cell._tc.get_or_add_tcPr()
    shd = tc_pr.find(qn("w:shd"))
    if shd is None:
        shd = OxmlElement("w:shd")
        tc_pr.append(shd)
    shd.set(qn("w:fill"), fill)


def set_cell_margins(cell, top=90, start=120, bottom=90, end=120):
    tc = cell._tc
    tc_pr = tc.get_or_add_tcPr()
    tc_mar = tc_pr.first_child_found_in("w:tcMar")
    if tc_mar is None:
        tc_mar = OxmlElement("w:tcMar")
        tc_pr.append(tc_mar)
    for margin, value in (("top", top), ("start", start), ("bottom", bottom), ("end", end)):
        node = tc_mar.find(qn(f"w:{margin}"))
        if node is None:
            node = OxmlElement(f"w:{margin}")
            tc_mar.append(node)
        node.set(qn("w:w"), str(value))
        node.set(qn("w:type"), "dxa")


def set_table_borders(table, color="D9D9D9", size="6"):
    tbl_pr = table._tbl.tblPr
    borders = tbl_pr.first_child_found_in("w:tblBorders")
    if borders is None:
        borders = OxmlElement("w:tblBorders")
        tbl_pr.append(borders)
    for edge in ("top", "left", "bottom", "right", "insideH", "insideV"):
        tag = qn(f"w:{edge}")
        element = borders.find(tag)
        if element is None:
            element = OxmlElement(f"w:{edge}")
            borders.append(element)
        element.set(qn("w:val"), "single")
        element.set(qn("w:sz"), size)
        element.set(qn("w:space"), "0")
        element.set(qn("w:color"), color)


def set_table_width(table, width_dxa, column_widths):
    tbl_pr = table._tbl.tblPr
    tbl_w = tbl_pr.find(qn("w:tblW"))
    if tbl_w is None:
        tbl_w = OxmlElement("w:tblW")
        tbl_pr.append(tbl_w)
    tbl_w.set(qn("w:w"), str(width_dxa))
    tbl_w.set(qn("w:type"), "dxa")
    layout = tbl_pr.find(qn("w:tblLayout"))
    if layout is None:
        layout = OxmlElement("w:tblLayout")
        tbl_pr.append(layout)
    layout.set(qn("w:type"), "fixed")
    grid_columns = table._tbl.tblGrid.findall(qn("w:gridCol"))
    for index, width in enumerate(column_widths):
        width_dxa_for_column = round(width * 1440)
        table.columns[index].width = Inches(width)
        if index < len(grid_columns):
            grid_columns[index].set(qn("w:w"), str(width_dxa_for_column))
    for row in table.rows:
        for index, cell in enumerate(row.cells):
            cell.width = Inches(column_widths[index])


def set_run_font(run, name="Arial", size=10.5, color="222222", bold=None, italic=None):
    run.font.name = name
    run._element.get_or_add_rPr().rFonts.set(qn("w:ascii"), name)
    run._element.get_or_add_rPr().rFonts.set(qn("w:hAnsi"), name)
    run.font.size = Pt(size)
    run.font.color.rgb = RGBColor.from_string(color)
    if bold is not None:
        run.bold = bold
    if italic is not None:
        run.italic = italic


doc = Document()
section = doc.sections[0]
section.top_margin = Inches(0.68)
section.bottom_margin = Inches(0.68)
section.left_margin = Inches(0.82)
section.right_margin = Inches(0.82)

normal = doc.styles["Normal"]
normal.font.name = "Arial"
normal._element.rPr.rFonts.set(qn("w:ascii"), "Arial")
normal._element.rPr.rFonts.set(qn("w:hAnsi"), "Arial")
normal.font.size = Pt(10.5)
normal.font.color.rgb = RGBColor(34, 34, 34)
normal.paragraph_format.space_after = Pt(6)
normal.paragraph_format.line_spacing = 1.08

title_style = doc.styles["Title"]
title_style.font.name = "Arial"
title_style._element.rPr.rFonts.set(qn("w:ascii"), "Arial")
title_style._element.rPr.rFonts.set(qn("w:hAnsi"), "Arial")
title_style.font.size = Pt(21)
title_style.font.bold = True
title_style.font.color.rgb = RGBColor(0, 0, 0)
title_style.paragraph_format.space_after = Pt(9)
title_style_paragraph_properties = title_style._element.find(qn("w:pPr"))
if title_style_paragraph_properties is not None:
    title_border = title_style_paragraph_properties.find(qn("w:pBdr"))
    if title_border is not None:
        title_style_paragraph_properties.remove(title_border)

for style_name, size in (("Heading 1", 14), ("Heading 2", 11.5)):
    style = doc.styles[style_name]
    style.font.name = "Arial"
    style._element.rPr.rFonts.set(qn("w:ascii"), "Arial")
    style._element.rPr.rFonts.set(qn("w:hAnsi"), "Arial")
    style.font.size = Pt(size)
    style.font.bold = True
    style.font.color.rgb = RGBColor(0, 0, 0)
    style.paragraph_format.space_before = Pt(10 if style_name == "Heading 1" else 7)
    style.paragraph_format.space_after = Pt(4)
    style.paragraph_format.keep_with_next = True

title_paragraph = doc.add_paragraph("Car Rental System Survey Results and Discussion", style="Title")
title_properties = title_paragraph._p.get_or_add_pPr()
title_border = title_properties.find(qn("w:pBdr"))
if title_border is not None:
    title_properties.remove(title_border)
p = doc.add_paragraph()
p.add_run(
    "The survey indicates generally favorable perceptions of the car rental system among 30 respondents, "
    "with an overall mean rating of 4.32. Performance efficiency and functional suitability received the "
    "highest dimension averages. Respondents also identified clearer booking conflict alerts, filters, and "
    "status updates as useful improvements."
)

doc.add_heading("Results", level=1)
p = doc.add_paragraph()
p.add_run(
    "The 30 respondents were evenly divided among owners/managers, staff, and customers/users, with 10 "
    "in each group. Assuming a five-point scale where higher ratings are more favorable, the mean across "
    "the 15 rating items was 4.32."
)

caption = doc.add_paragraph()
caption.paragraph_format.space_before = Pt(2)
caption.paragraph_format.space_after = Pt(4)
set_run_font(caption.add_run("Mean rating by survey dimension"), size=9.5, color="4A5560", bold=True)

data = [
    ("Performance efficiency", "4.42"),
    ("Functional suitability", "4.41"),
    ("Usability", "4.29"),
    ("Reliability", "4.27"),
    ("Security", "4.22"),
]
table = doc.add_table(rows=1, cols=2)
table.alignment = WD_TABLE_ALIGNMENT.LEFT
table.autofit = False
column_widths = [5.6, 1.05]
set_table_width(table, 9576, column_widths)
set_table_borders(table)

headers = table.rows[0].cells
headers[0].text = "Dimension"
headers[1].text = "Mean / 5"
for idx, cell in enumerate(headers):
    set_cell_shading(cell, "29465B")
    set_cell_margins(cell)
    cell.vertical_alignment = WD_CELL_VERTICAL_ALIGNMENT.CENTER
    for paragraph in cell.paragraphs:
        paragraph.paragraph_format.space_after = Pt(0)
        if idx == 1:
            paragraph.alignment = WD_ALIGN_PARAGRAPH.CENTER
        for run in paragraph.runs:
            set_run_font(run, size=9.5, color="FFFFFF", bold=True)

for i, (dimension, mean) in enumerate(data):
    cells = table.add_row().cells
    cells[0].text = dimension
    cells[1].text = mean
    for index, cell in enumerate(cells):
        cell.width = Inches(column_widths[index])
    for j, cell in enumerate(cells):
        set_cell_margins(cell)
        cell.vertical_alignment = WD_CELL_VERTICAL_ALIGNMENT.CENTER
        if i % 2 == 1:
            set_cell_shading(cell, "F1F5F8")
        for paragraph in cell.paragraphs:
            paragraph.paragraph_format.space_after = Pt(0)
            if j == 1:
                paragraph.alignment = WD_ALIGN_PARAGRAPH.CENTER
            for run in paragraph.runs:
                set_run_font(run, size=10)
set_table_width(table, 9576, column_widths)

p = doc.add_paragraph()
p.paragraph_format.space_before = Pt(7)
p.add_run(
    "Of the 450 item-level ratings, 417 (92.7%) were 4 or 5, while 33 (7.3%) were 3. No ratings of 1 or 2 "
    "were recorded. Average scores were similar across respondent groups: 4.30 for owners/managers, 4.31 "
    "for staff, and 4.36 for customers/users."
)

p = doc.add_paragraph()
p.add_run(
    "Written comments described vehicle availability, pending bookings, booking status, and fleet scheduling "
    "as useful functions. The most frequent suggested improvement was to make booking and maintenance conflicts "
    "more visible (6 comments). Clearer filters, quick filters for pending requests and date ranges, and a "
    "calendar that is easier to read on a phone each appeared in 4 comments."
)

doc.add_page_break()
doc.add_heading("Discussion", level=1)
p = doc.add_paragraph()
p.add_run(
    "The high overall mean and the concentration of ratings at 4 and 5 suggest that respondents generally "
    "viewed the system favorably. The strongest scores were for performance efficiency and functional "
    "suitability. This pattern is consistent with comments about checking availability, reviewing requests, "
    "and managing fleet schedules, which are central tasks in a car rental system."
)

p = doc.add_paragraph()
p.add_run(
    "The three respondent groups had very similar average scores. This suggests that favorable views were "
    "shared across owners/managers, staff, and customers/users in this sample. The small differences are "
    "descriptive only; with 10 respondents in each group and no statistical tests, they should not be treated "
    "as evidence that one group rated the system significantly higher than another."
)

p = doc.add_paragraph()
p.add_run(
    "Security and reliability had the lowest dimension means, at 4.22 and 4.27. These scores remain favorable "
    "under the assumed scale, but they are lower than the other dimensions and may merit review. Because the "
    "workbook provides dimension codes rather than the wording of each rating item, the scores do not identify "
    "a specific security or reliability concern."
)

p = doc.add_paragraph()
p.add_run("The comments point to practical refinements:")

for text in [
    "Make booking overlaps and vehicle maintenance conflicts easier to notice.",
    "Clarify availability dates and show the next step after a booking is approved or denied.",
    "Improve status and date filters, and make the availability calendar easier to use on a phone.",
    "Show estimated totals and key booking conditions before submission, and provide a short guide for new staff.",
]:
    bullet = doc.add_paragraph(style="List Bullet")
    bullet.paragraph_format.left_indent = Inches(0.28)
    bullet.paragraph_format.first_line_indent = Inches(-0.16)
    bullet.paragraph_format.space_after = Pt(3)
    bullet.paragraph_format.line_spacing = 1.05
    bullet.add_run(text)

doc.add_heading("Interpretation and limitations", level=2)
p = doc.add_paragraph()
p.add_run(
    "The workbook does not state the rating anchors or the sampling method. The interpretation above assumes "
    "a five-point scale in which higher ratings are more favorable. Report these results as descriptive findings "
    "for the 30 records unless the sampling design supports broader conclusions. The Data status column is "
    "blank, and respondent codes begin with SIM; confirm that these are collected survey responses rather than "
    "simulated or test records before presenting them as field data."
)

source = doc.add_paragraph()
source.paragraph_format.space_before = Pt(8)
source.paragraph_format.space_after = Pt(0)
set_run_font(
    source.add_run("Source: Responses worksheet in the supplied survey workbook; 30 respondent records."),
    size=8.5,
    color="59636E",
    italic=True,
)

doc.save(OUTPUT)
print(OUTPUT)
