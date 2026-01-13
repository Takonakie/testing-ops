# Gunakan base image Python yang ringan
FROM python:3.9-slim
 
# Set folder kerja di dalam container
WORKDIR /app

# Copy file requirements dan install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy seluruh kodingan ke dalam container
COPY . .

# Buka port 5000 (sesuai Flask)
EXPOSE 5000

# Perintah yang jalan saat container dinyalakan
CMD ["python", "app.py"]