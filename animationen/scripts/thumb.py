"""Zeichnung auf 640×400 einpassen, Rand in der Hintergrundfarbe der Zeichnung."""
import sys
from PIL import Image, ImageChops

src, dst = sys.argv[1:]
im = Image.open(src).convert('RGB')
im = im.crop((0, 3, im.width, im.height - 3))  # Ränder benachbarter Knöpfe abschneiden
bg = im.getpixel((2, 2))
box = ImageChops.difference(im, Image.new('RGB', im.size, bg)).convert('L').point(lambda v: 255 if v > 12 else 0).getbbox()
if box:
    x0, y0, x1, y1 = box
    im = im.crop((max(x0 - 16, 0), max(y0 - 16, 0), min(x1 + 16, im.width), min(y1 + 16, im.height)))
k = min(608 / im.width, 368 / im.height, 1.6)
im = im.resize((max(1, round(im.width * k)), max(1, round(im.height * k))), Image.LANCZOS)
out = Image.new('RGB', (640, 400), bg)
out.paste(im, ((640 - im.width) // 2, (400 - im.height) // 2))
out.save(dst, 'WEBP', quality=86, method=6)
