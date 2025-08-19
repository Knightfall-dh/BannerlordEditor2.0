import os
import cv2
import json


path = 'R://ad1259.banners//output//'

def resize():
    def resize_webp(file: str):
        sizes = {
            "64": (64, 64),
            "96": (96, 96),
            "128": (128, 128)
        }

        img_path = os.path.join(path, file)
        img = cv2.VideoCapture(img_path)
        success, frame = img.read()

        filename = os.path.basename(file)

        for folder, size in sizes.items():
            resized = cv2.resize(frame, size, interpolation=cv2.INTER_AREA)
            output_path = os.path.join(path, folder, filename)
            cv2.imwrite(output_path, resized)
            print(f"Saved resized image: {output_path}")

    files = os.listdir(path)
    for file in files:
        if file.endswith('.webp'):
            resize_webp(file)


class JsonGenerator:
    dds_data = []
    png_data = []
    ids = []
    map = {}

    def __init__(self):
        self.build_map()

    def build_map(self):
        path_f = 'R://ad1259.banners//output_filtered//'

        def strip_leading_numbers(file: str, folder_number: str):
            return file.replace(folder_number, '')

        for root, dirs, files in os.walk(path_f):
            for file in files:
                if file.endswith('.webp'):
                    file = file.replace('.webp', '')
                    self.ids.append(int(file))
                    material_name, folder_number = self.build_data( os.path.basename(root) )
                    self.map[file] = {
                        "id": file,
                        "materialName": material_name,
                        "textureIndex": int(strip_leading_numbers(file, folder_number))-1,
                        "iconGroup": 6
                    }
        print(self.ids)
        #print(self.map)
        # json_data = json.dumps(self.map, indent=4)
        with open('banners_addendum.json', 'w') as json_file:
            json.dump(self.map, json_file, indent=4)

    def build_data(self, parent_folder: str):
        name_parts = parent_folder.split('_')
        material_name = name_parts[0]
        folder_number = name_parts[2]
        return material_name, folder_number

JsonGenerator()