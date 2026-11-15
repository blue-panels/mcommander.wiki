#!/usr/bin/env python3
"""Pictures and texts for the duplicates demo: copies, resized, recompressed,
lighter, blurred, grey and unrelated pictures, and two texts that differ only
in their line endings.

    python3 dup_images.py <dir>
"""

import os
import random
import shutil
import sys

from PIL import Image, ImageDraw, ImageEnhance, ImageFilter

D = sys.argv[1]
W, H = 1600, 1200


def sunset(sun_x=0.62):
    im = Image.new("RGB", (W, H))
    d = ImageDraw.Draw(im)
    for y in range(H):
        t = y / H
        d.line([(0, y), (W, y)], fill=(int(250 - 120 * t), int(140 - 100 * t), int(60 + 120 * t)))
    cx, cy, r = int(W * sun_x), int(H * 0.55), 170
    d.ellipse([cx - r, cy - r, cx + r, cy + r], fill=(255, 230, 120))
    d.rectangle([0, int(H * 0.72), W, H], fill=(30, 40, 70))
    return im


def forest():
    im = Image.new("RGB", (W, H), (190, 220, 240))
    d = ImageDraw.Draw(im)
    rnd = random.Random(1)
    for _ in range(60):
        x = rnd.randint(0, W)
        h = rnd.randint(300, 900)
        w = rnd.randint(80, 200)
        g = rnd.randint(70, 140)
        d.polygon([(x, H - h), (x - w, H), (x + w, H)], fill=(20, g, 40))
    return im


def city():
    im = Image.new("RGB", (W, H), (40, 50, 90))
    d = ImageDraw.Draw(im)
    rnd = random.Random(2)
    x = 0
    while x < W:
        w = rnd.randint(80, 220)
        h = rnd.randint(250, 950)
        c = rnd.randint(60, 120)
        d.rectangle([x, H - h, x + w, H], fill=(c, c, c + 20))
        for wy in range(H - h + 20, H - 20, 60):
            for wx in range(x + 15, x + w - 15, 40):
                if rnd.random() < 0.5:
                    d.rectangle([wx, wy, wx + 18, wy + 28], fill=(250, 220, 120))
        x += w + rnd.randint(5, 30)
    return im


def flowers():
    im = Image.new("RGB", (W, H), (90, 160, 70))
    d = ImageDraw.Draw(im)
    rnd = random.Random(3)
    for _ in range(40):
        x = rnd.randint(0, W)
        y = rnd.randint(0, H)
        r = rnd.randint(30, 90)
        d.ellipse([x - r, y - r, x + r, y + r],
                  fill=(rnd.randint(200, 255), rnd.randint(50, 200), rnd.randint(50, 200)))
    return im


def save(im, rel, **kw):
    p = os.path.join(D, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    im.save(p, **kw)


s = sunset()
save(s, "2024/sunset.jpg", quality=92)
save(s, "export/sunset.png")
save(s, "phone/IMG_0001.jpg", quality=35)
save(s.resize((400, 300), Image.LANCZOS), "phone/thumbs/sunset_small.jpg", quality=85)
save(ImageEnhance.Brightness(s).enhance(1.15), "edited/sunset_bright.jpg", quality=90)
save(s.filter(ImageFilter.GaussianBlur(3)), "edited/sunset_blur.jpg", quality=90)
save(sunset(0.40), "2024/sunset_other_shot.jpg", quality=92)

f = forest()
save(f, "2024/forest.jpg", quality=92)
save(f.resize((800, 600), Image.LANCZOS), "phone/IMG_0002.jpg", quality=60)
save(f.convert("L").convert("RGB"), "edited/forest_bw.png")

c = city()
save(c, "2023/city.png")
save(c, "backup/city_copy.jpg", quality=80)
shutil.copy(os.path.join(D, "2023/city.png"), os.path.join(D, "backup/city.png"))

save(flowers(), "2023/flowers.jpg", quality=90)

os.makedirs(os.path.join(D, "notes"), exist_ok=True)
text = "line one\nline two  \nthe end\n"
with open(os.path.join(D, "notes/readme.txt"), "w", newline="") as fp:
    fp.write(text)
with open(os.path.join(D, "notes/readme_windows.txt"), "w", newline="") as fp:
    fp.write(text.replace("\n", "\r\n"))
with open(os.path.join(D, "notes/other.txt"), "w") as fp:
    fp.write("something else\n")
