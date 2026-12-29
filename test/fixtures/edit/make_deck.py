"""Makes deck.pptx, the PowerPoint file for the editing tests.

Its slides were moved: the third one that was made is shown first.
"""
import io
import zipfile

from pptx import Presentation
from pptx.chart.data import CategoryChartData
from pptx.enum.chart import XL_CHART_TYPE
from pptx.oxml import parse_xml
from pptx.util import Inches, Pt

A = 'xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main"'
deck = Presentation()

slide = deck.slides.add_slide(deck.slide_layouts[1])
slide.shapes.title.text = 'Goals for 2026'
body = slide.placeholders[1].text_frame
body.text = 'First point'
second = body.add_paragraph()
second.level = 1
run = second.add_run()
run.text = 'Second '
run = second.add_run()
run.text = 'bold'
run.font.bold = True
run.font.size = Pt(30)
run = second.add_run()
run.text = ' words'
body._txBody.append(parse_xml(
    f'<a:p {A}><a:pPr><a:buNone/></a:pPr><a:r><a:rPr lang="en-US" i="1"/>'
    '<a:t>Line one</a:t></a:r><a:br><a:rPr lang="en-US" i="1"/></a:br><a:r>'
    '<a:rPr lang="en-US" i="1"/><a:t>line two</a:t></a:r>'
    '<a:endParaRPr lang="en-US" sz="1800"/></a:p>'))
body._txBody.append(parse_xml(
    f'<a:p {A}><a:endParaRPr lang="en-US" sz="1800" b="1"/></a:p>'))
number = slide.shapes.add_textbox(Inches(8), Inches(7), Inches(1), Inches(.4))
number.text_frame._txBody.remove(number.text_frame._txBody.p_lst[0])
number.text_frame._txBody.append(parse_xml(
    f'<a:p {A}><a:r><a:rPr lang="en-US"/><a:t>Slide </a:t></a:r>'
    '<a:fld id="{B6F15528-21DE-4FAA-801E-634DDDAF4B2B}" type="slidenum">'
    '<a:rPr lang="en-US"/><a:t>2</a:t></a:fld></a:p>'))
slide.notes_slide.notes_text_frame.text = 'A note for the speaker'

slide = deck.slides.add_slide(deck.slide_layouts[5])
slide.shapes.title.text = 'Table and group'
table = slide.shapes.add_table(
    2, 2, Inches(1), Inches(2), Inches(5), Inches(1)).table
for index, cell in enumerate(table.iter_cells()):
    cell.text = f'Cell {index + 1}'
group = slide.shapes.add_group_shape()
box = group.shapes.add_textbox(Inches(1), Inches(4), Inches(3), Inches(1))
box.text_frame.text = 'In a group'

slide = deck.slides.add_slide(deck.slide_layouts[5])
slide.shapes.title.text = 'Shown first'
data = CategoryChartData()
data.categories = ['North', 'South']
data.add_series('Sales', (3, 5))
slide.shapes.add_chart(XL_CHART_TYPE.COLUMN_CLUSTERED, Inches(1), Inches(2),
                       Inches(5), Inches(3), data)

order = deck.slides._sldIdLst
last = order[-1]
order.remove(last)
order.insert(0, last)

plain = io.BytesIO()
deck.save(plain)
with zipfile.ZipFile(plain) as source, \
        zipfile.ZipFile('deck.pptx', 'w', zipfile.ZIP_DEFLATED) as target:
    for item in source.infolist():
        info = zipfile.ZipInfo(item.filename, (2026, 1, 1, 0, 0, 0))
        info.compress_type = zipfile.ZIP_DEFLATED
        target.writestr(info, source.read(item.filename))
