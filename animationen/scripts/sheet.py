"""Setzt die Teilbilder einer Animation zu einem Bogen zusammen: ganze Seite links, Schritte rechts."""
import sys
from PIL import Image

out, page, *steps = sys.argv[1:]
page = Image.open(page).convert('RGB')
W = 620
cells = []
for f in steps:
    im = Image.open(f).convert('RGB')
    im.thumbnail((W, 900))
    cells.append(im)
cols = 2 if len(cells) > 4 else 1
colh = [0] * cols
pos = []
for im in cells:
    c = colh.index(min(colh))
    pos.append((c, colh[c]))
    colh[c] += im.height + 10
width = page.width + cols * (W + 10)
height = max([page.height, *colh])
sheet = Image.new('RGB', (width, height), (255, 0, 255))
sheet.paste((200, 200, 200), (0, 0, width, height))
sheet.paste(page, (0, 0))
for im, (c, y) in zip(cells, pos):
    sheet.paste(im, (page.width + 10 + c * (W + 10), y))
sheet.thumbnail((2400, 3200))
sheet.save(out)
