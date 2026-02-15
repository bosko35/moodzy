import zipfile
import os

zip_path = 'codecanyon-Z1SqZBRM-cinereel-short-drama-web-series-app-flutter-web-android-ios-with-admin-panel.zip'
file_to_extract = 'cinereel_database.sql'

if not os.path.exists(zip_path):
    print(f"Error: Zip file not found at {zip_path}")
    exit(1)

try:
    with zipfile.ZipFile(zip_path, 'r') as zip_ref:
        # Check if file exists in zip
        if file_to_extract in zip_ref.namelist():
            zip_ref.extract(file_to_extract)
            print(f"Successfully extracted {file_to_extract}")
        else:
            print(f"Error: {file_to_extract} not found in zip.")
            # Print closely matching names
            for name in zip_ref.namelist():
                if 'sql' in name:
                    print(f"Found SQL-like file: {name}")
except Exception as e:
    print(f"An error occurred: {e}")
