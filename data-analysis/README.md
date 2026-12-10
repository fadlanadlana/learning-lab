# data-analysis/

Enam jalur latihan data analysis. Semua materi latihan berada di dalam folder ini.

| Jalur | Isi | Penilai |
|---|---|---|
| [`sql/`](sql/) | Querying database: SELECT, JOIN, agregasi, CTE, subquery, window function | `pendukung/cek_jawaban.py` |
| [`spreadsheets/`](spreadsheets/) | Rumus & analisis spreadsheet: SUMIFS, lookup, PivotTable, dashboard | sheet `3_Validasi` / `pendukung/cek_kerja.py` |
| [`data-cleaning-prep/`](data-cleaning-prep/) | Missing values, duplikat, outlier, format berantakan | `_tools/cek_hasil.py` |
| [`programming-and-stats/`](programming-and-stats/) | Python untuk data (stdlib → pandas) + statistik dasar | `cek_jawaban.py` |
| [`bi-visualization/`](bi-visualization/) | Power BI, Tableau, Looker Studio: chart & dashboard interaktif | — |
| [`ai-assisted-workflows/`](ai-assisted-workflows/) | AI untuk eksplorasi data, drafting query, troubleshooting | — |

## Cara kerja umum

Semua jalur memakai pola yang sama:

1. **Baca brief dulu** — masalah, tujuan, aturan, kriteria lulus.
2. **Kerjakan latihan** — jangan ubah data dan parameter.
3. **Jalankan penilai otomatis** — tahu salah/benar tanpa tutor.
4. **Baru naik level** setelah lulus, lalu commit & push.

Penilai selalu memakai path relatif terhadap lokasi skripnya (`__file__`), jadi bisa dijalankan
dari folder mana pun dan repo bisa dipindah tanpa mengubah kode.

## Dataset bersama

`penjualan`, `kampanye_iklan`, dan `lead` dipakai di beberapa jalur sekaligus. Jadi satu angka bisa
dikerjakan dengan SUMIFS di spreadsheet, `GROUP BY` di SQL, dan dict comprehension di Python —
hasilnya harus sama. Ini yang membuat latihan terasa seperti kerja nyata, bukan tiga latihan terpisah.

## Jalur yang belum dibuat

`bi-visualization/` dan `ai-assisted-workflows/` masih kosong. Isinya direncanakan mengikuti
pola yang sama: satu folder per level, berisi brief, latihan, dan cara menilai sendiri.
