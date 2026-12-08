# Copyright 2026 HvK_Okla
# Licensed under the Apache License, Version 2.0
# See the LICENSE file in the tools/ directory for details.

from PIL import Image, ImageDraw

WIDTH = 256
HEIGHT = 32
RADIUS = 8 

def create_rounded_rect(draw, x0, y0, x1, y1, radius, fill):
    draw.rounded_rectangle([x0, y0, x1, y1], radius=radius, fill=fill)

def generate_bar(filename, color_start, color_end, bg_color=(0, 0, 0, 180)):
    img_bg = Image.new("RGBA", (WIDTH, HEIGHT), (0, 0, 0, 0))
    draw_bg = ImageDraw.Draw(img_bg)
    create_rounded_rect(draw_bg, 0, 0, WIDTH-1, HEIGHT-1, RADIUS, bg_color)
    img_bg.save(f"../textures/{filename}_bg.png")

    
    img_fill = Image.new("RGBA", (WIDTH, HEIGHT), (0, 0, 0, 0))
    draw_fill = ImageDraw.Draw(img_fill)
    
   
    for y in range(HEIGHT):
        
        r = int(color_start[0] + (color_end[0] - color_start[0]) * (y / HEIGHT))
        g = int(color_start[1] + (color_end[1] - color_start[1]) * (y / HEIGHT))
        b = int(color_start[2] + (color_end[2] - color_start[2]) * (y / HEIGHT))
        
        
        draw_fill.line([(0, y), (WIDTH, y)], fill=(r, g, b, 255))
    
    
    mask = Image.new("L", (WIDTH, HEIGHT), 0)
    draw_mask = ImageDraw.Draw(mask)
    draw_mask.rounded_rectangle([0, 0, WIDTH-1, HEIGHT-1], radius=RADIUS, fill=255)
    
    img_fill.putalpha(mask)
    img_fill.save(f"../textures/{filename}_fill.png")



generate_bar("eldoria_hud_health", (50, 205, 50), (0, 100, 0))


generate_bar("eldoria_hud_shield", (0, 191, 255), (0, 0, 139))
