# data-cleaning-prep/ — membersihkan data sebelum dianalisis

Jalur ini melatih apa yang dikerjakan **sebelum** analisis dimulai: mengenali data kotor,
memutuskan perlakuan per kolom, dan membuktikan tidak ada baris yang hilang tanpa jejak.

## Status

| Level | Isi | Status |
|---|---|---|
| [`level-1/`](level-1/) | 5 dataset × ~2.500 baris + checklist 37 item (6 area) | Dataset siap, **belum dikerjakan** |

## Enam area masalah yang dilatih

1. **Fix rows and columns** — header, baris kosong, footer, tipe kolom, grain
2. **Missing Values** — kolom wajib, keputusan per kolom
3. **Standardise Numbers** — teks ke angka, pemisah, mata uang, satuan, persen
4. **Standardise Text** — TRIM, kapitalisasi, variasi penulisan, karakter tersembunyi
5. **Fix Invalid Values** — negatif, tanggal mustahil, nol, outlier
6. **Filter Data** — duplikat, dummy, rekonsiliasi

## Urutan kerja yang benar

```
struktur → missing → angka → teks → invalid → duplikat → rekonsiliasi
```

Jangan dibalik. Kalau nilai diperbaiki di atas struktur yang masih rusak, semua hitungan
membengkak. Contoh nyata: `COUNTA` ikut menghitung baris header duplikat sebagai data,
jadi hasilnya 720 padahal seharusnya 120.

## Cara menilai

```
cd data-analysis/data-cleaning-prep/level-1
python _tools/cek_hasil.py salinan-01-penjualan.xlsx 01-penjualan-retail.xlsx
```

Kunci jawaban (jumlah masalah per kategori) ada di `kunci/*.json` — terpisah dari workbook,
jadi tidak bisa dilihat sambil mengerjakan.
