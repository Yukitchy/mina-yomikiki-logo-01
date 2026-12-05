# gen/N.png（ChatGPT生成）→ 透過正本 out/N.png ＋ 地色つきアイコン out/N-tile.png ＋ favicon out/N-32.png。形は触らない
# 透過: 白地で出た画像は「白からの色抜き」（墨・赤のフラットな線なので内側の白も抜けて紙色が透ける＝正）
import sys
from PIL import Image, ImageDraw
def unwhite(im):
    im = im.convert('RGBA'); px = im.load(); W, H = im.size
    if im.getextrema()[3][0] < 250: return im  # 既に透過で出ている
    for y in range(H):
        for x in range(W):
            r, g, b, _ = px[x, y]; a = max(255 - r, 255 - g, 255 - b)
            if a < 8: px[x, y] = (0, 0, 0, 0); continue
            k = a / 255; un = lambda c: max(0, min(255, round((c - 255 * (1 - k)) / k)))
            px[x, y] = (un(r), un(g), un(b), a)
    return im
def square(im, pad=.08):  # 余白を詰めて正方形の真ん中へ
    im = im.crop(im.getchannel('A').point(lambda v: 255 if v > 24 else 0).getbbox())
    s = round(max(im.size) * (1 + 2 * pad)); c = Image.new('RGBA', (s, s)); c.alpha_composite(im, ((s - im.width) // 2, (s - im.height) // 2)); return c
def run(n):
    w = square(unwhite(Image.open(f'gen/{n}.png'))).resize((1024, 1024), Image.LANCZOS); w.save(f'out/{n}.png')
    t = Image.new('RGBA', (1024, 1024)); m = Image.new('L', (1024, 1024)); ImageDraw.Draw(m).rounded_rectangle((0, 0, 1023, 1023), 230, fill=255)
    t.paste(Image.new('RGBA', (1024, 1024), '#F7F5F3'), mask=m); l = w.resize((860, 860), Image.LANCZOS); t.alpha_composite(l, (82, 82)); t.save(f'out/{n}-tile.png')
    t.resize((180, 180), Image.LANCZOS).save(f'out/{n}-180.png'); t.resize((32, 32), Image.LANCZOS).save(f'out/{n}-32.png'); w.resize((16, 16), Image.LANCZOS).save(f'out/{n}-16.png')  # 16pxは透過のまま（本番faviconと同じ）
    og = Image.new('RGB', (1200, 630), '#F7F5F3'); og.paste(w.resize((520, 520), Image.LANCZOS), (340, 55), w.resize((520, 520))); og.save(f'out/{n}-og.jpg', quality=90)
    print(n, 'ok')
for n in sys.argv[1:]: run(n)
