# spreadsheets/ — konsep & rumus spreadsheet

Yang dilatih di sini adalah logika dan rumusnya, bukan menunya. Setiap file `.xlsx` di folder ini
harus bisa dibuka dan dikerjakan apa adanya di **Microsoft Excel**, **Google Sheets**, maupun
**LibreOffice Calc** — satu-satunya perbedaan yang diizinkan adalah tata letak UI.

Latihan membersihkan data mentah ada di [`../data-cleaning-prep/`](../data-cleaning-prep/),
sedangkan latihan visualisasi & dashboard ada di [`../bi-visualization/`](../bi-visualization/).

## Level tersedia

- [`level-1/`](level-1/) — Laporan Penjualan Tim Sales: SUM, AVERAGE, MIN, MAX, COUNT, SUMIF,
  COUNTIF, AVERAGEIF, IF, IFERROR, ROUND, persentase, referensi absolut. 24 baris data, 16 tugas
  rekap, validasi otomatis + skor.
- [`level-2/`](level-2/) — 3 file bertema marketing (kinerja kampanye digital, engagement
  media sosial, funnel lead campaign): SUMIFS & COUNTIFS multi-kriteria, VLOOKUP, INDEX-MATCH,
  IF bertingkat, PROPER/TRIM, pengurangan tanggal, IFERROR.
- [`level-3/`](level-3/) — 2 file: `level-3-dashboard-penjualan-pivot.xlsx` (PivotTable,
  SUMIFS bertingkat, growth, SUMPRODUCT unik) dan `level-3-pembersihan-data.xlsx` (duplikat,
  ISTEXT, TRIM/LEN, Power Query).
- [`selesai/`](selesai/) — salinan hasil pengerjaan sebagai bukti lulus.

## Level berikutnya (belum dibuat)

- **level-4 / Expert** — model 3-statement sederhana, audit formula, penanganan data besar,
  jembatan ke SQL/Python (data yang sama dikerjakan ulang di sana).

## Konvensi tiap level

Setiap file punya 3 sheet dengan urutan tetap:

1. `1_Brief` — masalah kerja nyata, tujuan yang ingin dicapai, aturan, kriteria lulus.
2. `2_Latihan` — data mentah + sel kuning yang harus diisi dengan rumus.
3. `3_Validasi` — jawaban dibandingkan dengan rumus kunci, keluar BENAR/SALAH + skor.
## Cara menilai

Buka sheet `3_Validasi` langsung di workbook — status BENAR/SALAH per tugas dan skor otomatis.

Untuk level-3 yang memakai PivotTable dan Power Query, penilai dijalankan dari terminal:

```
cd data-analysis/spreadsheets/level-3
python pendukung/cek_kerja.py latihan/level-3-dashboard-penjualan-pivot.xlsx
python pendukung/cek_kerja.py latihan/level-3-pembersihan-data.xlsx
```

Kunci jawaban disimpan di `level-3/pendukung/kunci/*.json` — di luar workbook, jadi tidak bisa
dilihat sambil mengerjakan.
