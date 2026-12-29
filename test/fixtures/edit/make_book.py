"""Makes book.xlsx, the Excel file for the editing tests.

openpyxl writes the file; the rest adds what only Excel writes: saved results,
a shared formula, an array formula and the list of formula cells (calcChain).
"""
import datetime
import io
import re
import zipfile

from openpyxl import Workbook
from openpyxl.chart import BarChart, Reference
from openpyxl.drawing.image import Image
from openpyxl.styles import Font, PatternFill
from openpyxl.worksheet.table import Table
from PIL import Image as Pixels

book = Workbook()
sales = book.active
sales.title = 'Sales'
for row in [
    ['Item', 'Price', 'Count', 'Total', 'Date', 'Share'],
    ['Pen & ink', 1.5, 10, '=B2*C2', datetime.date(2026, 1, 31), 0.25],
    ['Paper', 4, 25, '=B3*C3', datetime.date(2026, 2, 28), 0.5],
    ['007', 12, 3, '=B4*C4', datetime.date(2026, 3, 31), 0.25],
    ['Sum', None, '=SUM(C2:C4)', '=SUM(D2:D4)', None, None],
]:
    sales.append(row)
sales['H1'] = '=VLOOKUP("Paper",A2:D4,4,FALSE)'
sales['H2'] = '=H1*2'
sales['H3'] = '=IF(D5>200,"high","low")'
sales['H4'] = 'Notes'
sales.merge_cells('H4:I5')
sales.column_dimensions['A'].width = 23.5
sales.row_dimensions[1].height = 28
for cell in sales[1]:
    cell.font = Font(bold=True, color='FFFFFFFF')
    cell.fill = PatternFill('solid', fgColor='FF1F6FEB')
for row in range(2, 5):
    sales.cell(row, 5).number_format = 'yyyy-mm-dd'
    sales.cell(row, 6).number_format = '0%'
    sales.cell(row, 2).number_format = '#,##0.00'

plan = book.create_sheet('My Plan')
plan['A1'] = 'From sales'
plan['B1'] = '=Sales!D5'
plan['B2'] = '=B1/10'
plan['A4'], plan['B4'] = 'Name', 'Goal'
plan['A5'], plan['B5'] = 'North', 7
plan.add_table(Table(displayName='Goals', ref='A4:B5'))
plan['D1'] = 1

chart = BarChart()
chart.add_data(Reference(sales, min_col=4, min_row=1, max_row=4),
               titles_from_data=True)
sales.add_chart(chart, 'K2')
picture = io.BytesIO()
Pixels.new('RGB', (24, 24), (31, 111, 235)).save(picture, 'PNG')
sales.add_image(Image(picture), 'K20')

plain = io.BytesIO()
book.save(plain)
parts = {}
with zipfile.ZipFile(plain) as source:
    for info in source.infolist():
        parts[info.filename] = source.read(info.filename)

results = {
    'sheet1': {
        'D2': 15, 'D3': 100, 'D4': 36, 'C5': 38, 'D5': 151,
        'H1': 100, 'H2': 200, 'H3': 'low',
    },
    'sheet2': {'B1': 151, 'B2': 15.1},
}
chain = []
for number, values in enumerate(results.values(), 1):
    path = f'xl/worksheets/sheet{number}.xml'
    xml = parts[path].decode()
    for name, value in values.items():
        kind = ' t="str"' if isinstance(value, str) else ''
        xml = re.sub(
            rf'<c r="{name}"( s="\d+")?><f>(.*?)</f><v ?/?>(</v>)?</c>',
            lambda m: f'<c r="{name}"{m[1] or ""}{kind}><f>{m[2]}</f>'
                      f'<v>{value}</v></c>',
            xml,
        )
        chain.append((name, number))
    if number == 1:
        xml = xml.replace('<f>B2*C2</f>',
                          '<f t="shared" ref="D2:D4" si="0">B2*C2</f>')
        for row in (3, 4):
            xml = xml.replace(f'<f>B{row}*C{row}</f>', '<f t="shared" si="0"/>')
    else:
        xml = xml.replace(
            '<c r="D1" t="n"><v>1</v></c>',
            '<c r="D1"><f t="array" ref="D1:D2">B1:B2*2</f><v>302</v></c>')
        xml = xml.replace(
            '<c r="B2"><f>', '<c r="B2"><f>').replace(
            '<v>15.1</v></c>', '<v>15.1</v></c><c r="D2"><v>30.2</v></c>')
        chain.append(('D1', 2))
    assert xml.count('<v/>') + xml.count('<v />') == 0, xml
    parts[path] = xml.encode()

# Excel keeps most texts in one shared list.
shared = ['Pen &amp; ink', 'Sum']
xml = parts['xl/worksheets/sheet1.xml'].decode()
for index, text in enumerate(shared):
    inline = f' t="inlineStr"><is><t>{text}</t></is></c>'
    assert inline in xml
    xml = xml.replace(inline, f' t="s"><v>{index}</v></c>')
parts['xl/worksheets/sheet1.xml'] = xml.encode()

main = 'http://schemas.openxmlformats.org/spreadsheetml/2006/main'
parts['xl/calcChain.xml'] = (
    '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>\n'
    f'<calcChain xmlns="{main}">'
    + ''.join(f'<c r="{name}" i="{sheet}"/>' for name, sheet in chain)
    + '</calcChain>').encode()
parts['xl/sharedStrings.xml'] = (
    f'<sst xmlns="{main}" count="2" uniqueCount="2">'
    + ''.join(f'<si><t>{text}</t></si>' for text in shared)
    + '</sst>').encode()
kinds = 'application/vnd.openxmlformats-officedocument.spreadsheetml.'
parts['[Content_Types].xml'] = parts['[Content_Types].xml'].replace(
    b'</Types>',
    ''.join(
        f'<Override PartName="/xl/{part}.xml" ContentType="{kinds}{part}+xml"/>'
        for part in ('calcChain', 'sharedStrings')
        if f'/xl/{part}.xml'.encode() not in parts['[Content_Types].xml']
    ).encode() + b'</Types>')
relation = 'http://schemas.openxmlformats.org/officeDocument/2006/relationships/'
rels = parts['xl/_rels/workbook.xml.rels'].decode()
for part in ('calcChain', 'sharedStrings'):
    if part not in rels:
        rels = rels.replace(
            '</Relationships>',
            f'<Relationship Id="rId_{part}" Type="{relation}{part}" '
            f'Target="{part}.xml"/></Relationships>')
parts['xl/_rels/workbook.xml.rels'] = rels.encode()
parts['xl/workbook.xml'] = re.sub(
    rb'<calcPr[^>]*/>', b'<calcPr calcId="191029"/>', parts['xl/workbook.xml'])

with zipfile.ZipFile('book.xlsx', 'w', zipfile.ZIP_DEFLATED) as target:
    for name, data in parts.items():
        info = zipfile.ZipInfo(name, (2026, 1, 1, 0, 0, 0))
        info.compress_type = zipfile.ZIP_DEFLATED
        target.writestr(info, data)
