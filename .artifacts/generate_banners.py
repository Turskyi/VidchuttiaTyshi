import os
import math
from PIL import Image, ImageDraw, ImageFont, ImageFilter

# Canvas Dimensions: 3840 x 2560 (3:2 Aspect Ratio)
WIDTH, HEIGHT = 3840, 2560

# Paths
ASSETS_DIR = "/Users/dmytro/development/iOS/personal/production_projects/Sensilence/Sensilence/Assets.xcassets/AppIcon.appiconset"
ICON_PATH = os.path.join(ASSETS_DIR, "AppIcon-1024.png")
OUTPUT_DIR = "/Users/dmytro/development/iOS/personal/production_projects/Sensilence/.artifacts"

# Fonts
FONT_ARIAL_BOLD = "/System/Library/Fonts/Supplemental/Arial Bold.ttf"
FONT_ARIAL_REGULAR = "/System/Library/Fonts/Supplemental/Arial.ttf"

def get_font(size, weight="bold"):
    try:
        if weight == "bold":
            return ImageFont.truetype(FONT_ARIAL_BOLD, size)
        else:
            return ImageFont.truetype(FONT_ARIAL_REGULAR, size)
    except Exception:
        return ImageFont.load_default()

def create_gradient_background(width, height):
    # Base background canvas (RGBA)
    bg = Image.new("RGBA", (width, height), (0, 0, 0, 255))
    draw = ImageDraw.Draw(bg)

    # Linear background gradient (Top-Left to Bottom-Right)
    # Colors: Deep Midnight Indigo (#0D1120) to Dark Obsidian Slate (#06080E)
    for y in range(height):
        t = y / float(height)
        r = int(13 * (1 - t) + 6 * t)
        g = int(17 * (1 - t) + 8 * t)
        b = int(32 * (1 - t) + 14 * t)
        draw.line([(0, y), (width, y)], fill=(r, g, b, 255))

    # Radial glowing spots for warmth & depth
    glow = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    glow_draw = ImageDraw.Draw(glow)

    # Radial Glow 1 (behind Icon area - Purple/Violet accent)
    cx1, cy1, max_r1 = 900, 1280, 1100
    for r in range(max_r1, 0, -15):
        alpha = int(45 * (1 - (r / max_r1)**1.5))
        if alpha > 0:
            glow_draw.ellipse(
                [cx1 - r, cy1 - r, cx1 + r, cy1 + r],
                fill=(95, 45, 145, alpha)
            )

    # Radial Glow 2 (behind text area - Deep Teal/Indigo accent)
    cx2, cy2, max_r2 = 2700, 1280, 1300
    for r in range(max_r2, 0, -20):
        alpha = int(35 * (1 - (r / max_r2)**1.5))
        if alpha > 0:
            glow_draw.ellipse(
                [cx2 - r, cy2 - r, cx2 + r, cy2 + r],
                fill=(30, 80, 150, alpha)
            )

    glow = glow.filter(ImageFilter.GaussianBlur(80))
    bg = Image.alpha_composite(bg, glow)

    # Decorative background element: subtle sound waves
    wave_overlay = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    wave_draw = ImageDraw.Draw(wave_overlay)

    for wave_idx, (freq, amp, y_offset, alpha, color) in enumerate([
        (0.003, 140, 1950, 25, (140, 160, 240)),
        (0.002, 180, 2020, 18, (180, 120, 250)),
        (0.004, 100, 1880, 30, (90, 200, 240)),
    ]):
        points = []
        for x in range(0, width + 40, 20):
            y = y_offset + math.sin(x * freq + wave_idx) * amp + math.cos(x * 0.001) * 40
            points.append((x, y))
        for i in range(len(points) - 1):
            wave_draw.line([points[i], points[i+1]], fill=color + (alpha,), width=4)

    bg = Image.alpha_composite(bg, wave_overlay)
    return bg

def prepare_app_icon(size=780):
    icon_src = Image.open(ICON_PATH).convert("RGBA")
    icon_resized = icon_src.resize((size, size), Image.Resampling.LANCZOS)

    # Squircle rounded corner mask
    mask = Image.new("L", (size, size), 0)
    mask_draw = ImageDraw.Draw(mask)
    corner_radius = int(size * 0.22)  # ~170px radius for 780px
    mask_draw.rounded_rectangle([0, 0, size, size], radius=corner_radius, fill=255)

    icon_card = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    icon_card.paste(icon_resized, (0, 0), mask)

    pad = 100
    container = Image.new("RGBA", (size + pad * 2, size + pad * 2), (0, 0, 0, 0))

    # Soft drop shadow
    shadow = Image.new("RGBA", (size + pad * 2, size + pad * 2), (0, 0, 0, 0))
    shadow_draw = ImageDraw.Draw(shadow)
    shadow_draw.rounded_rectangle(
        [pad, pad + 15, pad + size, pad + size + 15],
        radius=corner_radius,
        fill=(0, 0, 0, 160)
    )
    shadow = shadow.filter(ImageFilter.GaussianBlur(35))
    container = Image.alpha_composite(container, shadow)

    # Ambient glow behind icon card
    glow = Image.new("RGBA", (size + pad * 2, size + pad * 2), (0, 0, 0, 0))
    glow_draw = ImageDraw.Draw(glow)
    glow_draw.rounded_rectangle(
        [pad - 10, pad - 10, pad + size + 10, pad + size + 10],
        radius=corner_radius + 10,
        fill=(130, 90, 240, 80)
    )
    glow = glow.filter(ImageFilter.GaussianBlur(40))
    container = Image.alpha_composite(container, glow)

    # Paste masked icon
    container.paste(icon_card, (pad, pad), icon_card)

    # Subtle border stroke
    stroke_layer = Image.new("RGBA", (size + pad * 2, size + pad * 2), (0, 0, 0, 0))
    stroke_draw = ImageDraw.Draw(stroke_layer)
    stroke_draw.rounded_rectangle(
        [pad, pad, pad + size, pad + size],
        radius=corner_radius,
        outline=(255, 255, 255, 60),
        width=5
    )
    container = Image.alpha_composite(container, stroke_layer)

    return container, size + pad * 2, pad

def generate_banner(lang="EN"):
    canvas = create_gradient_background(WIDTH, HEIGHT)

    # Prepare App Icon
    icon_size = 780
    icon_container, container_dim, pad = prepare_app_icon(size=icon_size)

    # Positioning: Left-aligned layout
    icon_x = 380
    icon_y = int((HEIGHT - icon_size) / 2) - pad

    canvas.paste(icon_container, (icon_x, icon_y), icon_container)

    # Text Block Position
    text_x = icon_x + container_dim - pad + 120
    content_center_y = HEIGHT // 2

    # Language Strings
    if lang == "UK":
        badge_text = "ОФІЦІЙНИЙ ДОДАТОК ГУРТУ"
        title_text = "Відчуття.Тиші"
        tagline_text = "Альтернативний рок та інтерактивна лірика"
        chips = ["5 Альбомів", "29 Пісень", "Синхронізовані Тексти", "Режим Караоке"]
    else: # EN
        badge_text = "OFFICIAL BAND APP"
        title_text = "Відчуття.Тиші"
        tagline_text = "Alternative Rock & Interactive Audio Experience"
        chips = ["5 Albums", "29 Songs", "Synchronized Lyrics", "Karaoke Mode"]

    # Fonts
    font_badge = get_font(52, "bold")
    font_title = get_font(180, "bold")
    font_tagline = get_font(84, "regular")
    font_chip = get_font(56, "bold")

    start_y = content_center_y - 280

    # Separate overlay for transparent UI elements to ensure proper alpha compositing
    ui_overlay = Image.new("RGBA", (WIDTH, HEIGHT), (0, 0, 0, 0))
    overlay_draw = ImageDraw.Draw(ui_overlay)

    # 1. Badge Pill
    badge_bbox = font_badge.getbbox(badge_text)
    badge_w = badge_bbox[2] - badge_bbox[0]
    badge_h = badge_bbox[3] - badge_bbox[1]
    pill_padding_x = 44
    pill_padding_y = 20
    pill_rect = [
        text_x,
        start_y,
        text_x + badge_w + pill_padding_x * 2,
        start_y + badge_h + pill_padding_y * 2
    ]

    # Draw Badge Pill with high-contrast vibrant purple fill and bright border
    overlay_draw.rounded_rectangle(
        pill_rect,
        radius=26,
        fill=(115, 75, 235, 230),        # Vibrant solid purple pill
        outline=(200, 180, 255, 255),    # Bright border
        width=3
    )
    overlay_draw.text(
        (text_x + pill_padding_x, start_y + pill_padding_y - 4),
        badge_text,
        font=font_badge,
        fill=(255, 255, 255, 255)
    )

    # 2. Main Title: ONLY "Відчуття.Тиші"
    title_y = pill_rect[3] + 45

    # Title Drop Shadow
    overlay_draw.text((text_x + 4, title_y + 4), title_text, font=font_title, fill=(0, 0, 0, 200))
    # Title Text
    overlay_draw.text((text_x, title_y), title_text, font=font_title, fill=(255, 255, 255, 255))

    # 3. Tagline
    tagline_y = title_y + 210
    overlay_draw.text((text_x + 2, tagline_y + 2), tagline_text, font=font_tagline, fill=(0, 0, 0, 180))
    overlay_draw.text((text_x, tagline_y), tagline_text, font=font_tagline, fill=(210, 220, 245, 255))

    # 4. Feature Chips / Pills
    chips_y = tagline_y + 140
    curr_chip_x = text_x
    for chip_text in chips:
        c_bbox = font_chip.getbbox(chip_text)
        c_w = c_bbox[2] - c_bbox[0]
        c_h = c_bbox[3] - c_bbox[1]

        px, py = 40, 22
        chip_rect = [
            curr_chip_x,
            chips_y,
            curr_chip_x + c_w + px * 2,
            chips_y + c_h + py * 2
        ]

        # Draw Feature Pill with dark high-contrast slate-indigo fill and distinct border
        overlay_draw.rounded_rectangle(
            chip_rect,
            radius=30,
            fill=(42, 48, 82, 230),       # Dark slate-indigo pill fill
            outline=(130, 145, 220, 255),  # Distinct lavender border
            width=3
        )
        # Text inside pill: Pure white for maximum readability
        overlay_draw.text(
            (curr_chip_x + px, chips_y + py - 4),
            chip_text,
            font=font_chip,
            fill=(255, 255, 255, 255)
        )

        curr_chip_x += c_w + px * 2 + 28

    # Composite UI elements onto background
    canvas = Image.alpha_composite(canvas, ui_overlay)

    # Convert canvas to 24-bit RGB mode (no alpha channel / transparency) for App Store Connect
    final_image = canvas.convert("RGB")

    # Save Output
    os.makedirs(OUTPUT_DIR, exist_ok=True)
    out_name = f"AppStore_Search_{lang}.png"
    out_path = os.path.join(OUTPUT_DIR, out_name)
    final_image.save(out_path, "PNG", optimize=True)
    print(f"Generated: {out_path} ({WIDTH}x{HEIGHT}px)")

    # Also update AppStore_Header_<lang>.png for compatibility
    header_path = os.path.join(OUTPUT_DIR, f"AppStore_Header_{lang}.png")
    final_image.save(header_path, "PNG", optimize=True)
    print(f"Updated: {header_path} ({WIDTH}x{HEIGHT}px)")

if __name__ == "__main__":
    generate_banner("EN")
    generate_banner("UK")
