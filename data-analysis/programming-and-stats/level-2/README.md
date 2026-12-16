# Level 2 · Evaluasi kanal dan otomasi laporan

Tim marketing ingin menambah anggaran, tetapi tidak mau memilih kanal hanya karena satu hari
luar biasa. Gunakan pandas untuk mengukur variasi, membandingkan kanal, dan mengekspor laporan.

## Persiapan

Jalankan dari `data-analysis/programming-and-stats/`. Pakai Python 3.10+.
Jika `.venv` dan pandas sudah tersedia, langsung jalankan dua baris terakhir.

**Windows (PowerShell)**

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r level-2/requirements.txt
.\.venv\Scripts\python.exe level-2/cek_jawaban.py --detail 1
.\.venv\Scripts\python.exe level-2/cek_jawaban.py
```

**Linux/macOS**

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r level-2/requirements.txt
.venv/bin/python level-2/cek_jawaban.py --detail 1
.venv/bin/python level-2/cek_jawaban.py
```

## Dari list ke DataFrame

Di Level 1 kamu membaca baris satu per satu. Di pandas, `DataFrame` adalah tabel dan
`Series` adalah satu kolom. Coba contoh ini di konsol Python dengan pandas:

```python
import pandas as pd
contoh = pd.DataFrame({"kanal": ["Meta", "Google"], "klik": [8, 12]})
print(contoh.head())
print(contoh["klik"].max())
```

Baca [soal.md](soal.md), kerjakan [jawaban.py](jawaban.py). Gunakan `--detail N` saat
mencoba satu fungsi. Untuk membaca hasil penilaian, lihat [aturan bersama](../README.md).
Target **12/12**. Soal terakhir memeriksa isi CSV di folder sementara, bukan file pribadimu.
