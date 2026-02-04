from PIL import Image, ImageOps
import os

try:
    input_path = 'assets/images/profile.jpg'
    output_path = 'assets/images/favicon.png'
    
    if not os.path.exists(input_path):
        print(f"Error: {input_path} not found.")
        exit(1)

    img = Image.open(input_path).convert("RGBA")
    
    # Create a circular mask
    mask = Image.new('L', img.size, 0)
    import ImageDraw
    draw = ImageDraw.Draw(mask) 
    draw.ellipse((0, 0) + img.size, fill=255)
    
    # Apply mask
    output = ImageOps.fit(img, mask.size, centering=(0.5, 0.5))
    output.putalpha(mask)
    
    # Resize to standard favicon size (e.g., 64x64 or 32x32, but keeping high res 192x192 is fine for modern browsers)
    # Let's keep it relatively high res but square.
    # Actually, the mask logic above assumes img is square. 
    # Let's crop it to square first.
    
    width, height = img.size
    min_dim = min(width, height)
    
    # Center crop to square
    left = (width - min_dim)/2
    top = (height - min_dim)/2
    right = (width + min_dim)/2
    bottom = (height + min_dim)/2
    
    img = img.crop((left, top, right, bottom))
    
    # Redo mask for square image
    mask = Image.new('L', img.size, 0)
    from PIL import ImageDraw
    draw = ImageDraw.Draw(mask)
    draw.ellipse((0, 0) + img.size, fill=255)
    
    img.putalpha(mask)
    
    img.save(output_path)
    print(f"Success: Created {output_path}")

except ImportError:
    print("Error: PIL (Pillow) library not found.")
except Exception as e:
    print(f"Error: {e}")
