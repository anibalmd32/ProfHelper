# /// script
# requires-python = ">=3.12"
# dependencies = ["pillow>=11"]
# ///
import argparse
import math
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

type Point = tuple[float, float]
type Color = tuple[int, int, int, int]

CANVAS = 512
CENTER = CANVAS / 2
ICON_SIZE = 64
MINIMAP_SIZE = 18
LOGO_SIZE = 400
DEFAULT_OUTPUT = Path(__file__).resolve().parent.parent / "Media" / "ProfHelper.tga"
OUTLINE: Color = (24, 20, 18, 255)
WOOD: Color = (150, 98, 52, 255)
WOOD_LIGHT: Color = (196, 140, 80, 255)
STEEL: Color = (196, 205, 214, 255)
STEEL_LIGHT: Color = (236, 241, 245, 255)
GOLD: Color = (236, 184, 64, 255)
DEEP_TEAL: Color = (10, 22, 28, 255)


def rotated_rect(center: Point, length: float, width: float, angle_degrees: float) -> list[Point]:
    angle = math.radians(angle_degrees)
    ux, uy = math.cos(angle), math.sin(angle)
    vx, vy = -uy, ux
    cx, cy = center
    half_length, half_width = length / 2, width / 2
    return [
        (cx + ux * half_length + vx * half_width, cy + uy * half_length + vy * half_width),
        (cx + ux * half_length - vx * half_width, cy + uy * half_length - vy * half_width),
        (cx - ux * half_length - vx * half_width, cy - uy * half_length - vy * half_width),
        (cx - ux * half_length + vx * half_width, cy - uy * half_length + vy * half_width),
    ]


def outlined_rect(
    draw: ImageDraw.ImageDraw,
    center: Point,
    length: float,
    width: float,
    angle: float,
    fill: Color,
    highlight: Color | None = None,
    border: float = 10,
) -> None:
    draw.polygon(rotated_rect(center, length + border * 2, width + border * 2, angle), fill=OUTLINE)
    draw.polygon(rotated_rect(center, length, width, angle), fill=fill)
    if highlight is None:
        return
    offset_angle = math.radians(angle - 90)
    shifted = (center[0] + math.cos(offset_angle) * width * 0.22, center[1] + math.sin(offset_angle) * width * 0.22)
    draw.polygon(rotated_rect(shifted, length * 0.9, width * 0.28, angle), fill=highlight)


def background(image: Image.Image) -> None:
    glow = Image.new("RGBA", image.size, (0, 0, 0, 0))
    glow_draw = ImageDraw.Draw(glow)
    for step in range(60):
        radius = 244 - step * 3
        shade = step / 60
        color = (int(14 + 30 * shade), int(36 + 60 * shade), int(46 + 66 * shade), 255)
        lift = step * 1.2
        glow_draw.ellipse([CENTER - radius, CENTER - radius - lift, CENTER + radius, CENTER + radius - lift], fill=color)
    mask = Image.new("L", image.size, 0)
    ImageDraw.Draw(mask).ellipse([CENTER - 244, CENTER - 244, CENTER + 244, CENTER + 244], fill=255)
    image.paste(glow, (0, 0), mask)
    ring = ImageDraw.Draw(image)
    ring.ellipse([CENTER - 244, CENTER - 244, CENTER + 244, CENTER + 244], outline=GOLD, width=14)
    ring.ellipse([CENTER - 228, CENTER - 228, CENTER + 228, CENTER + 228], outline=DEEP_TEAL, width=6)


def crescent(arc_center: Point, radius: float, start: float, end: float, thickness: float, offset: float = 0.0) -> list[Point]:
    steps = 48
    outer: list[Point] = []
    inner: list[Point] = []
    for index in range(steps + 1):
        progress = index / steps
        angle = math.radians(start + (end - start) * progress)
        half = thickness * (0.18 + 0.82 * math.sin(math.pi * progress) ** 0.6) / 2
        middle = radius + offset
        outer.append((arc_center[0] + math.cos(angle) * (middle + half), arc_center[1] + math.sin(angle) * (middle + half)))
        inner.append((arc_center[0] + math.cos(angle) * (middle - half), arc_center[1] + math.sin(angle) * (middle - half)))
    return outer + inner[::-1]


def pickaxe(draw: ImageDraw.ImageDraw) -> None:
    outlined_rect(draw, (272, 286), 300, 34, -135, WOOD, WOOD_LIGHT)
    head = (150, 164)
    radius = 170
    direction = math.radians(45)
    arc_center = (head[0] + math.cos(direction) * radius, head[1] + math.sin(direction) * radius)
    draw.polygon(crescent(arc_center, radius, 172, 278, 78), fill=OUTLINE)
    draw.polygon(crescent(arc_center, radius, 176, 274, 58), fill=STEEL)
    draw.polygon(crescent(arc_center, radius, 186, 264, 16, offset=14), fill=STEEL_LIGHT)


def hammer(draw: ImageDraw.ImageDraw) -> None:
    outlined_rect(draw, (240, 286), 300, 34, -45, WOOD, WOOD_LIGHT)
    outlined_rect(draw, (234, 292), 40, 42, -45, GOLD)
    outlined_rect(draw, (352, 168), 176, 78, 45, STEEL, STEEL_LIGHT)


def draw_artwork() -> Image.Image:
    image = Image.new("RGBA", (CANVAS, CANVAS), (0, 0, 0, 0))
    background(image)
    tools = Image.new("RGBA", image.size, (0, 0, 0, 0))
    draw = ImageDraw.Draw(tools)
    pickaxe(draw)
    hammer(draw)
    shadow = tools.split()[3].point(lambda alpha: int(alpha * 0.6)).filter(ImageFilter.GaussianBlur(10))
    image.paste(Image.new("RGBA", image.size, (0, 0, 0, 255)), (8, 12), shadow)
    image.alpha_composite(tools)
    return image


def save_previews(artwork: Image.Image, icon: Image.Image, preview_dir: Path) -> None:
    preview_dir.mkdir(parents=True, exist_ok=True)
    artwork.resize((256, 256), Image.Resampling.LANCZOS).save(preview_dir / "preview_smooth.png")
    icon.resize((256, 256), Image.Resampling.NEAREST).save(preview_dir / "preview_pixels.png")
    minimap = icon.resize((MINIMAP_SIZE, MINIMAP_SIZE), Image.Resampling.LANCZOS)
    minimap.resize((MINIMAP_SIZE * 8, MINIMAP_SIZE * 8), Image.Resampling.NEAREST).save(preview_dir / "preview_18px.png")


def save_logo(artwork: Image.Image, logo_path: Path) -> None:
    logo_path.parent.mkdir(parents=True, exist_ok=True)
    artwork.resize((LOGO_SIZE, LOGO_SIZE), Image.Resampling.LANCZOS).save(logo_path)
    print(f"Logo written to {logo_path}")


def parse_arguments() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Draw the ProfHelper addon icon as a 64x64 TGA.")
    parser.add_argument("--output", type=Path, default=DEFAULT_OUTPUT, help="TGA file to write.")
    parser.add_argument("--preview", type=Path, help="Folder for PNG previews.")
    parser.add_argument("--logo", type=Path, help="PNG file for the 400x400 CurseForge logo.")
    return parser.parse_args()


def main() -> None:
    arguments = parse_arguments()
    artwork = draw_artwork()
    icon = artwork.resize((ICON_SIZE, ICON_SIZE), Image.Resampling.LANCZOS)
    arguments.output.parent.mkdir(parents=True, exist_ok=True)
    icon.save(arguments.output)
    if arguments.preview is not None:
        save_previews(artwork, icon, arguments.preview)
    if arguments.logo is not None:
        save_logo(artwork, arguments.logo)
    print(f"Icon written to {arguments.output}")


if __name__ == "__main__":
    main()
