 #注意tkinter和itertools，Python 自带，不用安装
-----------------------------------------------------------------------------------------------------------------
#PyInstaller 下定位 exe 目录：只认 sys.executable，不要再用 __file__。
 def get_base_dir():
    if getattr(sys, 'frozen', False):
        # PyInstaller exe
        return os.path.dirname(sys.executable)
    else:
        # python script
        return os.path.dirname(os.path.abspath(__file__))

BASE_DIR = get_base_dir()
DB_PATH = os.path.join(BASE_DIR, "database.csv")
-----------------------------------------------------------------------------------------------------------------
