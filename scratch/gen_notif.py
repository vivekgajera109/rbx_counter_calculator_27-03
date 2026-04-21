from PIL import Image, ImageDraw, ImageFont
import random

def create_notification_banner():
    width, height = 1000, 500
    # Create a blue gradient background
    img = Image.new('RGB', (width, height), (30, 60, 200))
    draw = ImageDraw.Draw(img)
    
    # Simple Gradient
    for i in range(height):
        r = int(30 + (20 * i / height))
        g = int(60 + (80 * i / height))
        b = int(200 + (30 * i / height))
        draw.line((0, i, width, i), fill=(r, g, b))
    
    # Draw some "Credit Card" shapes
    def draw_card(draw, x, y, rotate):
        card = Image.new('RGBA', (400, 250), (255, 255, 255, 40))
        c_draw = ImageDraw.Draw(card)
        c_draw.rounded_rectangle([0, 0, 400, 250], radius=20, outline=(255,255,255,100), width=2)
        # Add a "Chip"
        c_draw.rectangle([30, 80, 80, 130], fill=(200, 200, 100, 150))
        # Add "Visa" logo text (simplified)
        # c_draw.text((300, 180), "VISA", fill=(255,255,255,200))
        
        rotated = card.rotate(rotate, expand=True, resample=Image.BICUBIC)
        img.paste(rotated, (x, y), rotated)

    draw_card(draw, 400, 50, 10)
    draw_card(draw, 500, 150, -5)
    
    # Add a "Bank" icon shape (simplified)
    draw.polygon([(800, 100), (850, 50), (900, 100)], outline=(255, 255, 255), width=5)
    draw.rectangle([810, 100, 890, 180], outline=(255, 255, 255), width=5)
    
    # Add some text
    draw.text((50, 50), "RBX Reward Active", fill=(255, 255, 255))
    draw.text((50, 100), "Click to claim your daily bonus", fill=(255, 255, 255, 180))

    img.save('notification_banner.png')
    print("Notification banner generated.")

if __name__ == "__main__":
    create_notification_banner()
