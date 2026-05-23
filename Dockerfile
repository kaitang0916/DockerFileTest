# 1. FROM (基礎環境)：我們拿官方準備好的 Python 3.10 輕量版當底層
FROM python:3.10-slim

# 2. 設定容器內的工作目錄（進去後的預設資料夾）
WORKDIR /app

# 3. COPY (搬入檔案)：先把套件清單複製進容器
COPY requirements.txt .

# 4. RUN (安裝依賴)：在容器內執行 pip 安裝 Flask
RUN pip install --no-cache-dir -r requirements.txt

# 5. COPY (搬入程式碼)：把本地所有的程式碼 (app.py) 複製到容器的 /app 裡
COPY . .

# 6. 宣告這個容器會對外開放 5000 Port
EXPOSE 5000

# 7. 容器啟動時預設要執行的指令
CMD ["python", "app.py"]