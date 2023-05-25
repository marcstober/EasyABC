import argparse
import os

from PyPDF2 import PdfFileWriter, PdfFileReader

arg_parser = argparse.ArgumentParser(description='')
arg_parser.add_argument('path_str')
args = arg_parser.parse_args()

print('Hello from addfootertopdf.py')
print(args.path_str)
d = os.path.split(args.path_str)[0]

# TODO: Update to new PyPDF2 (actually now PyPDF?)
watermark = PdfFileReader(open(os.path.join(d, 'myfooter.pdf'), 'rb'))
output_file = PdfFileWriter()
input_file = PdfFileReader(args.path_str, 'rb')

page_count = input_file.getNumPages()

for page_number in range(page_count):
    input_page = input_file.getPage(page_number)
    input_page.mergePage(watermark.getPage(0))
    output_file.addPage(input_page)

output_path = 'watermarked.pdf'
with open(output_path, 'wb') as output_stream:
    output_file.write(output_stream)
