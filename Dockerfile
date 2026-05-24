# 第一階段：Builder (負責打包與安裝套件)
FROM python:3.10-slim AS builder

WORKDIR /app

COPY requirements.txt .

# 把套件安裝到本地的一個指定資料夾（例如 /install）
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

# 第二階段：Final (真正要拿來運行、極度輕量的精緻餐廳)
# 改用輕量級的 alpine 系統
FROM python:3.10-alpine

WORKDIR /app

# 只從 builder 階段把安裝好的套件「乾淨的成果」複製過來
COPY --from=builder /install /usr/local

# 複製你的主程式
COPY app.py .

EXPOSE 5000

CMD ["python", "app.py"]