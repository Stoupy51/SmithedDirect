
# ruff: noqa: F841
# Imports
import os

from beet import Context
from PIL import Image
from stewbeet import core
from stewbeet.core import Mem

# Configuration to generate everything about a material
ORES_CONFIGS: dict[str, core.EquipmentsConfig|None] = {
    # See extensive_template/src/setup_definitions.py for an example
}

# Main entry point
def beet_default(ctx: Context):

    # All textures
    textures_folder: str = f"{Mem.ctx.directory}/assets/textures"
    texture_files: list[str] = [x for x in os.listdir(textures_folder) if x.endswith(".png") and x != "code_painting.png"]
    no_dark_mode_items: list[str] = [x[:-4] for x in texture_files if not x.endswith("_dark.png")]
    image_dimensions: dict[str, tuple[int, int]] = {
        item: Image.open(f"{textures_folder}/{item}.png").size for item in no_dark_mode_items
    }

    # For each item, if no dark mode version exists, create it
    for item in no_dark_mode_items:
        dark_mode_texture_path: str = f"{textures_folder}/{item}_dark.png"
        if not os.path.exists(dark_mode_texture_path):
            original_texture_path: str = f"{textures_folder}/{item}.png"
            with Image.open(original_texture_path) as img:
                # Convert to RGBA mode if needed
                img = img.convert("RGBA")
                # Turn all pixels to darker version
                dark_img = Image.new("RGBA", img.size)
                for x in range(img.width):
                    for y in range(img.height):
                        r, g, b, a = img.getpixel((x, y))
                        dark_r = int(r * 0.25)
                        dark_g = int(g * 0.25)
                        dark_b = int(b * 0.25)
                        dark_img.putpixel((x, y), (dark_r, dark_g, dark_b, a))
                dark_img.save(dark_mode_texture_path)

    # Add items to the definitions
    Mem.definitions = {

        # Code painting
        "code_painting": {"id": "minecraft:painting", core.PAINTING_DATA: {"width": 5, "height": 3}},

        # All items
        **{item: {"id": core.CUSTOM_ITEM_VANILLA} for item in no_dark_mode_items},
        **{f"{item}_dark": {"id": core.CUSTOM_ITEM_VANILLA} for item in no_dark_mode_items},
    }

    # Override all models for big items when dropped
    for item, data in Mem.definitions.items():
        if item == "code_painting":
            continue
        ratio: tuple[int, int] = image_dimensions[item.replace("_dark", "")]
        x_on_y: float = ratio[0] / ratio[1]
        if "noise" in item:
            x_on_y = 1.0
        data[core.OVERRIDE_MODEL] = {"display": {"ground": {"scale": [1.69*x_on_y, 1.69, 1.69]}}}
        data["max_stack_size"] = 1

    # Final adjustments, you definitively should keep them!
    core.add_item_model_component()
    core.add_item_name_and_lore_if_missing()
    core.add_private_custom_data_for_namespace()		# Add a custom namespace for easy item detection
    core.add_smithed_ignore_vanilla_behaviours_convention()	# Smithed items convention
    #core.set_manual_components(white_list=["item_name", "lore", "custom_name", "damage", "max_damage"]) # Components to include in the manual when hovering items (here is the default list)

