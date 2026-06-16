from PIL import Image

def crop_image(path, output_path):
    img = Image.open(path)
    img = img.convert("RGBA")
    
    # Get bounding box of non-transparent pixels
    bbox = img.getbbox()
    if bbox:
        # Crop to the bounding box plus a small margin if needed
        cropped_img = img.crop(bbox)
        
        # Create a new square image with white background to center it if it's not square
        width, height = cropped_img.size
        new_size = max(width, height)
        
        # Create a new image with transparent background (or white if desired)
        # keeping transparent background for now as it's safer for icon generation
        final_img = Image.new("RGBA", (new_size, new_size), (0, 0, 0, 0))
        
        # Paste the cropped image in center
        offset = ((new_size - width) // 2, (new_size - height) // 2)
        final_img.paste(cropped_img, offset)
        
        # Resize if it's huge, but let's keep it high res
        final_img.save(output_path)
        print(f"Image cropped and saved to {output_path}")
    else:
        print("Image is empty or fully transparent")

if __name__ == "__main__":
    crop_image("assets/app-icon/app_logo1.png", "assets/app-icon/app_logo_cropped.png")
