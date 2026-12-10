import os
from PIL import Image, ImageDraw, ImageFont, ImageFilter

# Output Paths
ARTIFACTS_DIR_PRIMARY = "/Users/dmytro/Library/Caches/Google/AndroidStudio2026.2.3/projects/sensilence.5c466835/.artifacts/3125c1e1-e8ce-4ebf-89e1-f42444e87720"
ARTIFACTS_DIR_LOCAL = "/Users/dmytro/development/iOS/personal/production_projects/Sensilence/.artifacts"

os.makedirs(ARTIFACTS_DIR_PRIMARY, exist_ok=True)
os.makedirs(ARTIFACTS_DIR_LOCAL, exist_ok=True)

# Image Dimensions
WIDTH = 5244
HEIGHT = 2950

# Safe Zone Boundaries
SAFE_X1, SAFE_Y1 = 1350, 520
SAFE_X2, SAFE_Y2 = 3894, 2430

# Colors (Dark atmospheric palette matching App's dark theme & #E61414 Brand Red)
BG_DARK = (10, 10, 14)               # Dark charcoal base
RED_BRAND = (230, 20, 20)            # #E61414 Brand Red
CARD_BG = (20, 20, 26)               # Dark glass card fill
CARD_BORDER = (55, 22, 26)           # Subtle dark red card border
TEXT_WHITE = (255, 255, 255)
TEXT_GREY = (185, 185, 192)

# Fonts
FONT_BOLD_PATH = '/System/Library/Fonts/Supplemental/Arial Bold.ttf'
FONT_REGULAR_PATH = '/System/Library/Fonts/Supplemental/Arial.ttf'

font_title_uk = ImageFont.truetype(FONT_BOLD_PATH, 164)
font_title_en = ImageFont.truetype(FONT_BOLD_PATH, 125)
font_subtitle = ImageFont.truetype(FONT_REGULAR_PATH, 58)
font_pill = ImageFont.truetype(FONT_BOLD_PATH, 42)
font_card_title = ImageFont.truetype(FONT_BOLD_PATH, 52)
font_card_sub = ImageFont.truetype(FONT_REGULAR_PATH, 38)
font_footer = ImageFont.truetype(FONT_BOLD_PATH, 44)

def draw_background(width, height):
    """Generates a high-end dark background with ambient red lighting and subtle acoustic lines."""
    base = Image.new("RGB", (width, height), BG_DARK)
    
    # Layer 1: Radial Glow behind the safe area center
    glow_layer = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    glow_draw = ImageDraw.Draw(glow_layer)
    
    center_x, center_y = width // 2, height // 2
    
    for r in range(1900, 0, -25):
        alpha = int(110 * (1 - (r / 1900) ** 1.8))
        glow_draw.ellipse(
            [center_x - r, center_y - r, center_x + r, center_y + r],
            fill=(120, 12, 14, alpha)
        )
    
    glow_layer = glow_layer.filter(ImageFilter.GaussianBlur(radius=90))
    base.paste(glow_layer, (0, 0), glow_layer)
    
    # Layer 2: Subtle decorative ambient acoustic arcs
    lines_layer = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    lines_draw = ImageDraw.Draw(lines_layer)
    
    for i in range(-10, 11):
        y_offset = i * 160
        lines_draw.arc(
            [center_x - 2800, center_y - 1200 + y_offset, center_x + 2800, center_y + 1200 + y_offset],
            start=180, end=360, fill=(230, 20, 20, 15), width=2
        )
    base.paste(lines_layer, (0, 0), lines_layer)
    return base

def draw_rounded_card(draw, box, radius, fill, outline, outline_width=2):
    x1, y1, x2, y2 = box
    draw.rounded_rectangle([x1, y1, x2, y2], radius=radius, fill=fill, outline=outline, width=outline_width)

def draw_vector_checkmark(draw, center_x, center_y, radius):
    """Draws a crisp vector checkmark badge inside PIL without font character dependency."""
    # Outer dark red ring
    draw.ellipse([center_x - radius - 4, center_y - radius - 4, center_x + radius + 4, center_y + radius + 4], fill=(45, 15, 18))
    # Main red circle
    draw.ellipse([center_x - radius, center_y - radius, center_x + radius, center_y + radius], fill=RED_BRAND)
    
    # Vector checkmark stroke
    scale = radius / 34.0
    p1 = (center_x - int(12 * scale), center_y - int(1 * scale))
    p2 = (center_x - int(3 * scale), center_y + int(9 * scale))
    p3 = (center_x + int(13 * scale), center_y - int(9 * scale))
    draw.line([p1, p2, p3], fill=TEXT_WHITE, width=int(6 * scale), joint="round")

def generate_header(lang):
    print(f"\n--- Generating App Store Header ({lang.upper()}) ---")
    img = draw_background(WIDTH, HEIGHT)
    draw = ImageDraw.Draw(img)
    
    if lang == "uk":
        top_pill_text = "ФАН-ДОДАТОК"
        title_text = "Відчуття.Тиші"
        title_font = font_title_uk
        subtitle_text = "Український рок  •  Дискографія  •  Тексти  •  Караоке"
        footer_text = "Без реклами   •   Офлайн-режим   •   Зручні віджети"
        cards_data = [
            ("Дискографія", "Альбоми гурту та сингли Zigmund Afraid"),
            ("Режим Караоке", "Миттєве перемикання на мінусівку без втрати позиції"),
            ("Тексти пісень", "Повноекранний перегляд з автопрокруткою"),
            ("Віджет та Офлайн", "Цитата дня на початковому екрані та офлайн-режим")
        ]
    else:
        top_pill_text = "FAN APP"
        title_text = "Відчуття.Тиші (Sense.Of.Silence)"
        title_font = font_title_en
        subtitle_text = "Ukrainian Rock  •  Discography  •  Lyrics  •  Karaoke"
        footer_text = "No Ads   •   Offline Mode   •   Lyric Widgets"
        cards_data = [
            ("Band Discography", "Albums by the band & Zigmund Afraid side project"),
            ("Karaoke Toggle", "Seamless switch between original & instrumental tracks"),
            ("Full-Screen Lyrics", "Synchronized text with auto-scrolling & font controls"),
            ("Widget & Offline", "Lyric quote Home Screen widget & offline listening")
        ]

    # --- 1. TOP CATEGORY PILL BADGE ---
    bbox = font_pill.getbbox(top_pill_text)
    pw = (bbox[2] - bbox[0]) + 80
    ph = 72
    px1 = (WIDTH - pw) // 2
    py1 = 570
    px2 = px1 + pw
    py2 = py1 + ph
    
    draw_rounded_card(draw, [px1, py1, px2, py2], radius=36, fill=(35, 14, 16), outline=RED_BRAND, outline_width=3)
    draw.text(((px1 + px2) // 2, (py1 + py2) // 2 - 1), top_pill_text, font=font_pill, fill=RED_BRAND, anchor="mm")

    # --- 2. MAIN APP TITLE ---
    title_y = 775
    for offset in range(1, 8):
        draw.text((WIDTH // 2, title_y + offset), title_text, font=title_font, fill=(50, 6, 8), anchor="mm")
    draw.text((WIDTH // 2, title_y), title_text, font=title_font, fill=TEXT_WHITE, anchor="mm")

    # --- 3. SUBTITLE ---
    sub_y = 930
    draw.text((WIDTH // 2, sub_y), subtitle_text, font=font_subtitle, fill=TEXT_GREY, anchor="mm")

    # --- 4. GLOWING DIVIDER ACCENT ---
    line_y = 1015
    line_half = 500
    for offset in range(-2, 3):
        draw.line([WIDTH // 2 - line_half, line_y + offset, WIDTH // 2 + line_half, line_y + offset], fill=(100, 16, 18), width=1)
    draw.line([WIDTH // 2 - 240, line_y, WIDTH // 2 + 240, line_y], fill=RED_BRAND, width=4)

    # --- 5. 2x2 FEATURE CARDS GRID ---
    card_w = 1180
    card_h = 340
    gap_x = 80
    gap_y = 50
    
    grid_left_x = (WIDTH - (2 * card_w + gap_x)) // 2  # 1402 px
    row1_y = 1090
    row2_y = row1_y + card_h + gap_y                   # 1480 px

    for idx, (ctitle, csub) in enumerate(cards_data):
        row = idx // 2
        col = idx % 2
        
        cx1 = grid_left_x + col * (card_w + gap_x)
        cy1 = row1_y + row * (card_h + gap_y)
        cx2 = cx1 + card_w
        cy2 = cy1 + card_h
        
        # Base Card
        draw_rounded_card(draw, [cx1, cy1, cx2, cy2], radius=32, fill=CARD_BG, outline=CARD_BORDER, outline_width=3)
        
        # Red top border highlight segment
        draw.line([cx1 + 45, cy1, cx1 + 240, cy1], fill=RED_BRAND, width=4)

        # Checkmark Vector Badge
        icon_cx = cx1 + 80
        icon_cy = cy1 + 95
        draw_vector_checkmark(draw, icon_cx, icon_cy, 34)

        # Card Title
        text_x = cx1 + 145
        draw.text((text_x, cy1 + 72), ctitle, font=font_card_title, fill=TEXT_WHITE, anchor="lm")
        
        # Card Subtitle
        draw.text((cx1 + 50, cy1 + 215), csub, font=font_card_sub, fill=TEXT_GREY, anchor="lm")

    # --- 6. FOOTER PILL NOTICE ---
    foot_bbox = font_footer.getbbox(footer_text)
    fw = (foot_bbox[2] - foot_bbox[0]) + 100
    fh = 80
    fx1 = (WIDTH - fw) // 2
    fy1 = 1910
    fx2 = fx1 + fw
    fy2 = fy1 + fh

    draw_rounded_card(draw, [fx1, fy1, fx2, fy2], radius=40, fill=(18, 18, 24), outline=(60, 60, 72), outline_width=2)
    draw.text(((fx1 + fx2) // 2, (fy1 + fy2) // 2), footer_text, font=font_footer, fill=TEXT_WHITE, anchor="mm")

    # Boundary Verification Report
    print(f"Top element Y: {py1}px (Safe zone min: {SAFE_Y1}px) -> PASSED: {py1 >= SAFE_Y1}")
    print(f"Bottom element Y: {fy2}px (Safe zone max: {SAFE_Y2}px) -> PASSED: {fy2 <= SAFE_Y2}")
    print(f"Left element X: {grid_left_x}px (Safe zone min: {SAFE_X1}px) -> PASSED: {grid_left_x >= SAFE_X1}")
    print(f"Right element X: {grid_left_x + 2*card_w + gap_x}px (Safe zone max: {SAFE_X2}px) -> PASSED: {grid_left_x + 2*card_w + gap_x <= SAFE_X2}")

    filename = f"AppStore_Header_{lang.upper()}.png"
    p1 = os.path.join(ARTIFACTS_DIR_PRIMARY, filename)
    p2 = os.path.join(ARTIFACTS_DIR_LOCAL, filename)
    
    img.save(p1, format="PNG")
    img.save(p2, format="PNG")
    print(f"✅ Generated {lang.upper()} image at:\n  - {p1}\n  - {p2}")

generate_header("uk")
generate_header("en")
