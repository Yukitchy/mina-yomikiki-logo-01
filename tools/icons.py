# 透過正本 seihon/yomikiki-5.png → 透過アイコン一式（apple-touch-icon 180 / favicon 32,16 / favicon.ico）。白の焼き込みはしない
import sys
from PIL import Image
src = Image.open('seihon/yomikiki-5.png').convert('RGBA')
logo = src.crop(src.getbbox())
def icon(size, pad):
    box = size - pad * 2
    t = logo.copy(); t.thumbnail((box, box), Image.LANCZOS)
    c = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    c.alpha_composite(t, ((size - t.width) // 2, (size - t.height) // 2))
    return c
out = sys.argv[1] if len(sys.argv) > 1 else 'seihon'
icon(180, 14).save(f'{out}/apple-touch-icon.png')
icon(32, 1).save(f'{out}/favicon-32.png')
icon(16, 0).save(f'{out}/favicon-16.png')
icon(32, 1).save(f'{out}/favicon.ico', sizes=[(16, 16), (32, 32)], bitmap_format='png')
