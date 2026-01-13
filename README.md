# 🚀 Flask DevOps & Monitoring Template

Repository ini adalah **kerangka kerja (blueprint) standar** untuk membangun aplikasi Python (Flask) yang siap produksi. Template ini mengintegrasikan praktik terbaik **DevOps** dan **MLOps**, termasuk kontainerisasi, pengujian otomatis, dan pemantauan sistem secara real-time.

![License](https://img.shields.io/badge/license-MIT-blue)
![Python](https://img.shields.io/badge/python-3.9-blue)
![Docker](https://img.shields.io/badge/docker-ready-blue)

## 🌟 Fitur Utama

* **Containerization**: Menggunakan `Dockerfile` yang ringan dan optimal untuk Python.
* **Full Stack Monitoring**: Integrasi siap pakai dengan **Prometheus** (pengumpul data) dan **Grafana** (visualisasi dashboard).
* **Automated Testing**: Kerangka kerja unit test menggunakan `pytest` untuk menjamin kualitas kode.
* **Scalable Architecture**: Struktur yang memisahkan logika aplikasi (`app.py`), konfigurasi, dan infrastruktur.
* **Legacy Ready**: Mudah diadaptasi untuk memodernisasi aplikasi lama.

---

## 🏗️ Struktur Folder

Berikut adalah penjelasan fungsi setiap file dalam template ini:

```text
.
├── app/
│   ├── app.py           # 🧠 Logika Utama & Instrumentasi Monitoring
│   └── test_app.py      # 🧪 Skrip Pengujian Otomatis (Unit Test)
├── Dockerfile           # 📦 Resep pembungkusan aplikasi (Container)
├── docker-compose.yml   # 🎼 Orkestrasi (App + Prometheus + Grafana)
├── prometheus.yml       # ⚙️ Konfigurasi Target Monitoring
└── requirements.txt     # 📚 Daftar Pustaka (Library)

---

## 🚀 Cara Menggunakan

Template ini dirancang fleksibel untuk dua skenario penggunaan:

### Skenario A: Memulai Proyek Baru
1.  Klik tombol hijau **"Use this template"** di halaman GitHub ini untuk membuat repository baru.
2.  Clone repository tersebut ke komputer lokal.
3.  Mulai kembangkan logika bisnismu di file `app/app.py`.
4.  Jalankan aplikasi (lihat panduan "Cara Menjalankan").

### Skenario B: Modernisasi Proyek Lama (Legacy Code)
Jika kamu ingin mengubah proyek Python lama menjadi DevOps-ready:

1.  **Copy Infrastruktur**: Salin file `Dockerfile`, `docker-compose.yml`, dan `prometheus.yml` ke dalam folder proyek lamamu.
2.  **Update Requirements**: Tambahkan library wajib ini ke file `requirements.txt`:
    ```text
    flask
    pytest
    prometheus-client
    ```
3.  **Injeksi Kode Monitoring**: Tambahkan potongan kode berikut ke dalam file utama aplikasimu (misal `app.py` atau `main.py`):

    ```python
    # 1. Import Library (Di paling atas)
    from prometheus_client import Counter, generate_latest, CONTENT_TYPE_LATEST

    # 2. Definisi Alat Ukur (Di bawah 'app = Flask')
    REQUEST_COUNT = Counter('app_requests_total', 'Total request count')

    # 3. Pemicu (Di dalam fungsi/route yang ingin dipantau)
    # REQUEST_COUNT.inc()

    # 4. Route Metrics (Di bagian bawah sebelum 'app.run')
    @app.route('/metrics')
    def metrics():
        return Response(generate_latest(), mimetype=CONTENT_TYPE_LATEST)
    ```

---

## 🖥️ Cara Menjalankan (Lokal)

Prasyarat: Pastikan **Docker Desktop** sudah terinstal dan berjalan.

1.  Buka terminal (Command Prompt/PowerShell) di dalam folder proyek.
2.  Jalankan perintah berikut untuk membangun dan menyalakan semua layanan:
    ```bash
    docker-compose up --build
    ```
3.  Tunggu hingga proses build selesai dan log berhenti bergerak cepat.
    *(Gunakan `Ctrl+C` untuk mematikan server)*

---

## 📊 Akses Layanan

Setelah sistem berjalan, kamu dapat mengakses seluruh stack teknologi melalui browser:

| Layanan | URL | Keterangan |
| :--- | :--- | :--- |
| **Aplikasi Utama** | `http://localhost:5000` | Web App / API Flask kamu |
| **Grafana** | `http://localhost:3000` | Dashboard visual (User/Pass: `admin`/`admin`) |
| **Prometheus** | `http://localhost:9090` | Database pengumpul metrik |
| **Metrik Mentah** | `http://localhost:5000/metrics` | Endpoint data untuk debugging |

> **Tips:** Saat pertama kali login ke Grafana, kamu akan diminta mengganti password. Kamu bisa melewatinya dengan menekan tombol "Skip".

---

## 🛠️ Pengembangan Lanjutan (MLOps)

Template ini sangat ideal untuk dijadikan dasar proyek Machine Learning (MLOps). Langkah penyesuaiannya:

1.  **Library**: Tambahkan library data science (seperti `pandas`, `scikit-learn`, `tensorflow`) ke dalam `requirements.txt`.
2.  **Model Loading**: Load model `.pkl` atau `.h5` kamu pada bagian global di `app/app.py` agar hanya dimuat sekali saat startup.
3.  **Inference API**: Ubah route di `app.py` untuk menerima input JSON, melakukan prediksi, dan mengembalikan hasil JSON.
4.  **Testing**: Perbarui `app/test_app.py` untuk memastikan format output JSON prediksi sudah sesuai standar.

---

## 🤝 Kontribusi

Silakan **Fork** repository ini dan ajukan **Pull Request** jika kamu memiliki ide perbaikan atau fitur tambahan.

---
**Happy Coding & Monitoring!** 🚀