# programming-and-stats/ — Python untuk data + statistik dasar

Dua sub-jalur yang saling menopang: **Python** untuk mengolah data dan mengotomasi pekerjaan,
**stats** untuk memastikan angka yang dihasilkan benar-benar bisa dipercaya.

## Status

| Sub-jalur | Isi | Status |
|---|---|---|
| [`level-1/`](level-1/) | 12 fungsi Python: baca CSV, agregasi, dict, sorting, string cleaning | ⬜ **belum dikerjakan** |
| [`stats/`](stats/) | Statistik dasar: mean/median, sebaran, outlier, korelasi | ⬜ **belum ada materi** |

## level-1 — Python dasar untuk data

Tanpa pandas, sengaja. Tujuannya menguasai dulu tipe data, list, dict, loop, dan fungsi memakai
data CSV yang sama dengan latihan SQL dan spreadsheet.

```
cd data-analysis/programming-and-stats/level-1
python cek_jawaban.py
```

Penilai menampilkan **KOSONG** (fungsi belum diisi / masih `raise NotImplementedError`),
**BENAR**, atau **SALAH** per soal, lalu skor. Desimal dinilai dengan toleransi 4 desimal.

Kriteria lulus: **12/12 BENAR**. 10–11 benar = lulus bersyarat.

## stats — statistik dasar

Rencana isi:

| Level | Isi |
|---|---|
| 1 | Mean, median, modus, min/max, range, kuartil |
| 2 | Standar deviasi, varians, sebaran, deteksi outlier (IQR & z-score) |
| 3 | Korelasi, tren sederhana, membandingkan dua kelompok |
| 4 | Menerjemahkan hasil statistik jadi kesimpulan yang bisa dipakai |

Sampai materi ini dibuat, latihan statistik belum bisa dinilai otomatis — dan itu berarti
klaim "basic statistics" juga belum punya bukti.

## Level berikutnya (belum dibuat)

- **level-2 / Python** — pandas: baca CSV, groupby, merge, dan otomasi laporan.
