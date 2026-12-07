import os

def delOldFile(temp_file_path):
    for i in os.listdir(temp_file_path):
        c_path = os.path.join(temp_file_path, i)
        if os.path.isdir(c_path):
            delOldFile(c_path)
        else:
            os.remove(c_path)


