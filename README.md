# learning-lab

Latihan pribadi **data analysis** dari pemula sampai mahir. Setiap latihan punya **penilai
otomatis**, jadi saya tahu salah/benar tanpa perlu tutor.

Enam jalur: SQL, spreadsheets, data cleaning & prep, Python & statistik, BI & visualisasi,
serta AI-assisted workflow.

Repo: <https://github.com/fadlanadlana/learning-lab>

## Struktur

```
learning-lab/
└── data-analysis/
    ├── sql/                          # query, join, agregasi, CTE, window function
    │   ├── level-1/                  # SELECT, WHERE, GROUP BY — 10 paket x 12 soal
    │   └── level-2/                  # subquery, CTE, JOIN bertingkat, window — 3 paket x 12 soal
    ├── spreadsheets/                 # rumus & analisis spreadsheet (Excel/Sheets/LibreOffice)
    │   ├── level-1/                  # pemula   : 1 workbook, 16 tugas
    │   ├── level-2/                  # menengah : 3 workbook tema marketing, 14 tugas/file
    │   ├── level-3/                  # mahir    : dashboard PivotTable + pembersihan data
    │   └── selesai/                  # salinan hasil pengerjaan (bukti lulus)
    ├── data-cleaning-prep/           # membersihkan data kotor sebelum dianalisis
    │   └── level-1/                  # 5 dataset x ~2.500 baris + checklist 37 item
    ├── programming-and-stats/        # Python & statistika untuk marketing
    │   ├── level-1/                  # 12 soal: Python dasar, statistik deskriptif, KPI iklan
    │   └── level-2/                  # 12 soal: pandas, sebaran, funnel, laporan kanal
    ├── bi-visualization/             # Power BI / Tableau / Looker Studio, chart & dashboard
    └── ai-assisted-workflows/        # memakai AI untuk eksplorasi data, drafting query, troubleshooting
```

## Enam jalur latihan

| # | Jalur | Fokus | Status |
|---:|---|---|---|
| 1 | **sql/** | Querying, join, agregasi, CTE, window function | level-1 🟡 8/10 · level-2 ✅ 3/3 |
| 2 | **spreadsheets/** | Eksplorasi cepat, PivotTable, lookup, persiapan data | level-1–3 ✅ semua lulus |
| 3 | **data-cleaning-prep/** | Missing values, duplikat, outlier, format berantakan | dataset siap, belum dikerjakan |
| 4 | [**programming-and-stats/**](data-analysis/programming-and-stats/) | Python dan statistika untuk analisis marketing | level-1 ⬜ · level-2 ⬜ |
| 5 | **bi-visualization/** | Chart jelas & dashboard interaktif | ⬜ belum ada materi |
| 6 | **ai-assisted-workflows/** | AI untuk mempercepat eksplorasi & troubleshooting | ⬜ belum ada materi |

## Level

| Level | Nama | Fokus |
|---|---|---|
| 1 | Pemula | rumus dasar, query dasar, referensi absolut, IF, format angka |
| 2 | Menengah | SUMIFS bertingkat, lookup, teks, tanggal, subquery, CTE |
| 3 | Mahir | PivotTable, Power Query, SUMPRODUCT, JOIN bertingkat, kualitas data |
| 4 | Expert | window function, VBA/Apps Script, DAX, otomasi end-to-end, model analisis |

Dataset bersama: `penjualan`, `kampanye_iklan`, dan `lead` dipakai di beberapa jalur, jadi satu angka
bisa dikerjakan dengan SUMIFS di spreadsheet, `GROUP BY` di SQL, dan dict comprehension di Python.

## Progres

Angka di bawah berasal dari penilai otomatis, bukan perkiraan.

| Jalur | Set latihan | Hasil | 
|---|---|---:|
| SQL level-1 | 10 paket × 12 soal | **96/120** soal benar (8 paket lulus) |
| SQL level-2 | 3 paket × 12 soal | **36/36** — sempurna |
| Spreadsheets level-1 | 1 workbook, 16 tugas | **16/16** |
| Spreadsheets level-2 | 3 workbook, 14 tugas/file | **42/42** |
| Spreadsheets level-3 | dashboard PivotTable | **13/13** |
| Spreadsheets level-3 | pembersihan data | **12/12** + tabel `DataBersih` |
| Python & statistika level-1 | 12 fungsi | belum dikerjakan |
| Python & statistika level-2 | 12 fungsi | belum dikerjakan |
| Data cleaning | 5 dataset | belum dikerjakan |

**Yang sedang dikerjakan:** SQL level-1 paket-9 & paket-10.

**Berikutnya:** `data-cleaning-prep/level-1` (dataset dan kunci sudah siap) dan
`programming-and-stats/level-1`.

## Cara memakai file latihan

### Workbook spreadsheet

1. Buka file `.xlsx` di aplikasi spreadsheet (Excel di PC, atau Google Sheets kalau di HP).
2. Baca sheet **1_Brief** — masalah, tujuan, aturan, kriteria lulus.
3. Kerjakan sheet **2_Latihan** — isi hanya sel kuning; jangan ubah data dan parameter.
4. Cek sheet **3_Validasi** — status BENAR/SALAH per tugas plus skor otomatis.
5. Ulangi sampai lulus, commit, push, baru naik level.

### Soal SQL

```
cd data-analysis/sql/level-1
python pendukung/cek_jawaban.py                       # nilai paket utama
python paket-1/pendukung/cek_jawaban.py --detail 8    # lihat detail yang salah
```

Paket 2–10 punya penilai sendiri: `python paket-N/pendukung/cek_jawaban.py`.

### Spreadsheet level-3 (PivotTable & Power Query)

```
cd data-analysis/spreadsheets/level-3
python pendukung/cek_kerja.py latihan/level-3-dashboard-penjualan-pivot.xlsx
python pendukung/cek_kerja.py latihan/level-3-pembersihan-data.xlsx
```

### Python & statistika marketing

Baca `soal.md`, lalu isi `jawaban.py` di level yang sedang dikerjakan.

```
cd data-analysis/programming-and-stats/level-1
python cek_jawaban.py --detail 1
python cek_jawaban.py
```

Setelah 12/12, ikuti [panduan Level 2 (pandas)](data-analysis/programming-and-stats/level-2/).

### Data cleaning

```
cd data-analysis/data-cleaning-prep/level-1
python _tools/cek_hasil.py salinan-01-penjualan.xlsx 01-penjualan-retail.xlsx
```

## Catatan teknis

- Semua kunci dihitung dengan rumus, bukan angka mati — kalau data diubah, kunci ikut menyesuaikan.
- Penilai memakai path relatif terhadap lokasi skripnya (`__file__`), jadi bisa dijalankan dari
  folder mana pun dan repo bisa dipindah tanpa mengubah kode.
- Jalur SQL memakai SQLite di memori: tidak butuh server atau instalasi apa pun.
- Di Windows pakai `python`, bukan `python3` — `python3.exe` di sana hanya stub Microsoft Store.
