# Level 2 · Kanal mana yang layak diuji dengan anggaran tambahan?

Gunakan pandas di [jawaban.py](jawaban.py) dan [data Level 1](../level-1/data/).
Penilai mengirimkan DataFrame langsung kecuali parameter `path`. `df` adalah data iklan
bertanggal `datetime`; `leads`, `master` dan `penjualan` berasal dari CSV sesuai namanya.
Input bisa berupa sebagian data atau dalam urutan berbeda. Jangan membulatkan hasil.

Untuk keluaran DataFrame, **ikuti urutan kolom** yang diminta. Indeks tidak dinilai;
kunci kelompok harus berupa kolom biasa. Untuk rasio, `0.04` berarti 4%.

## A. Volume, efisiensi, dan konsistensi

### 1. `baca_iklan(path)` · Membaca ekspor iklan

Kembalikan DataFrame berisi semua kolom dan baris CSV dalam urutan asli. `tanggal` harus
bertipe datetime, bukan teks. Pertahankan ID kampanye sebagai teks dan metrik sebagai angka.
Petunjuk: pelajari `pd.read_csv`, `parse_dates`, dan `.dtypes`.

### 2. `kpi_kanal(df)` · Rasio berbobot

Buat satu baris per kanal, urut A–Z. Kembalikan DataFrame dengan kolom berikut:

| Kolom | Definisi per kanal |
|---|---|
| `kanal` | Nama kanal |
| `biaya`, `konversi` | Total masing-masing kolom |
| `ctr` | Total klik / total impresi |
| `cvr` | Total konversi / total klik (conversion rate setelah klik) |
| `cpa` | Total biaya / total konversi |
| `roas` | Total revenue / total biaya |

Semua penyebut per kanal di soal iklan ini positif. Pakai `groupby` untuk merangkum
sebelum membagi. Bandingkan dengan pendekatan `dict` di Level 1.

### 3. `variasi_konversi(df)` · Varians dan simpangan baku

Dua kanal bisa mencatat rata-rata yang sama, tetapi satu kanal jauh lebih berubah-ubah.
Anggap setiap baris suatu kanal sebagai satu pengamatan sampel. Kembalikan DataFrame
`kanal, varians, std`, urut kanal A–Z, dari kolom `konversi` per kanal.

Varians sampel = jumlah kuadrat selisih dari mean dibagi `n - 1`. Simpangan baku (`std`)
adalah akar varians sehingga kembali ke satuan konversi. Gunakan `ddof=1`.

## B. Memeriksa hari yang tidak biasa

### 4. `outlier_biaya(df)` · Kuartil dan IQR

Cari biaya yang tidak biasa di **seluruh input**, bukan per kanal. Ambil kuartil 25% dan
75% (`Q1`, `Q3`, interpolasi linear). Rentang separuh tengah data adalah `IQR = Q3 - Q1`.
Tandai biaya **di bawah** `Q1 - 1.5 × IQR` atau **di atas** `Q3 + 1.5 × IQR`.
Kembalikan list tanggal teks `YYYY-MM-DD` dari terlama, atau `[]` jika tidak ada.

Jangan langsung menghapus barisnya. Periksa apakah ada kampanye beranggaran besar yang sah.

### 5. `z_konversi(df, batas)` · Jarak dari rata-rata

Untuk setiap baris, hitung seberapa jauh konversi dari rata-rata seluruh input dalam satuan
simpangan baku sampel: `z = (konversi - mean) / std`. Ambil **kedua arah** dengan
`abs(z) >= batas`. Format hasil sama dengan nomor 4. Sampel uji punya `std` positif.
Ingat: nomor 4 memeriksa belanja; nomor 5 memeriksa hasilnya.

### 6. `korelasi(df, kanal)` · Hubungan biaya dan konversi

Kembalikan satu angka: korelasi Pearson antara `biaya` dan `konversi` hanya untuk kanal
yang diminta. Gunakan `.corr()` pada dua kolom yang barisnya sejajar. Hasil mendekati +1
berarti keduanya cenderung naik bersama secara linear, bukan bukti bahwa menambah biaya
pasti menyebabkan kenaikan konversi. Setiap kanal uji memiliki variasi pada kedua kolom.

## C. Dari lead ke pelanggan

### 7. `gabung_lead(leads, master)` · Memperkaya data prospek

Gabungkan berdasarkan `kode_sumber`. Kembalikan DataFrame berisi semua kolom lead dalam
urutan semula, diikuti `nama_sumber, biaya_per_lead`. Pertahankan setiap baris lead dan
urutannya. Jika kode tidak ditemukan di master, biarkan kedua kolom baru kosong (`NaN`/`NA`).
Satu kode di master hanya muncul sekali. Petunjuk: `merge` dengan prinsip `LEFT JOIN`.

### 8. `funnel_sumber(leads, master)` · Tingkat keberhasilan dan biaya

Gunakan hasil penggabungan seperti nomor 7. Untuk laporan ini saja, abaikan sumber yang
tidak cocok. Kelompokkan berdasarkan nama sumber yang ada pada lead, urut A–Z.
Kembalikan DataFrame `nama_sumber, lead, won, win_rate, biaya_per_won`.

- `lead`: jumlah semua prospek di sumber itu, termasuk yang belum selesai diproses.
- `won`: jumlah dengan `status` tepat `Won`. `win_rate` = won dibagi lead.
- `biaya_per_won`: jumlah biaya **semua** lead di sumber itu dibagi won. Bila tidak ada
  yang berhasil, `win_rate` bernilai nol, tetapi `biaya_per_won` harus kosong, bukan nol atau tak hingga.

### 9. `tren_promo(penjualan)` · Pertumbuhan pendapatan promo

Ambil transaksi dengan `diskon > 0`. Jumlahkan `revenue` per `bulan`, urut kronologis.
Kembalikan DataFrame `bulan, revenue, growth`. Pertahankan bulan sebagai teks `YYYY-MM`.
`growth` = perubahan revenue dibagi revenue periode sebelumnya yang tersedia. Periode pertama
kosong (`NaN`). Petunjuk: lihat `.pct_change()`. Tren ini belum membuktikan efek diskon.

## D. Keputusan dan laporan

### 10. `banding_ctr(df, kanal_a, kanal_b)` · Selisih dan lift

Bandingkan CTR gabungan B terhadap A. Kembalikan dict dengan dua kunci:
`selisih_pp` = `(CTR B - CTR A) × 100` dalam poin persentase dan
`lift_relatif` = `(CTR B - CTR A) / CTR A` sebagai pecahan.
Contoh: dari 2% menjadi 3% berarti +1 poin persentase dan lift relatif `0.5`.
Ini perbandingan deskriptif antarkanal, bukan eksperimen acak.

### 11. `prioritas(df, min_konversi)` · Memilih kandidat

Gunakan KPI nomor 2. Hanya kanal dengan total konversi **minimal** `min_konversi` yang
layak. Kembalikan nama kanal dengan ROAS terbesar di antara yang lolos; jika seri,
pilih nama yang lebih awal secara alfabetis. Kembalikan `None` jika tidak ada kandidat.
Coba ubah ambang: apakah pilihanmu tetap sama?

### 12. `ekspor_laporan(df, path)` · Laporan berulang

Simpan seluruh ringkasan nomor 2 ke `path` yang diberikan, **bukan** ke nama file tetap.
Urutkan `roas` menurun, lalu `kanal` A–Z saat seri. Format CSV UTF-8, pemisah koma,
header `kanal,biaya,konversi,ctr,cvr,cpa,roas`, tanpa kolom indeks. Penilai membaca ulang
file; nilai `return` tidak dinilai. Petunjuk: `sort_values` dan `to_csv`.

**Refleksi (tidak dinilai):** Sampaikan rekomendasi dalam tiga kalimat. Sebutkan kandidat
untuk ambang 100 konversi, satu risiko berdasarkan sebaran data, dan satu hal yang akan
kamu uji sebelum menambah anggaran. Jangan menjanjikan hasil dari korelasi saja.
