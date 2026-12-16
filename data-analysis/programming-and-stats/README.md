# Python & statistika untuk marketing

**Kanal mana yang layak diuji dengan anggaran tambahan?** Mulai dengan menghitung
performa satu iklan. Lalu bandingkan hasil antarkanal, periksa apakah hasilnya stabil,
dan siapkan laporan yang bisa dibuat ulang. Statistika dipelajari saat menulis Python,
bukan sebagai latihan terpisah.

| Tahap | Latihan | Pertanyaan yang dijawab |
|---|---|---|
| [Level 1 · dasar](level-1/) | 1–4 · fungsi, kondisi, CSV, penjumlahan | Berapa biaya per konversi dan pendapatan iklan? |
| | 5–8 · filter, mean, median, rentang, modus | Apakah rata-rata klik mewakili hari biasa? |
| | 9–12 · dict, rasio gabungan, peringkat | Kampanye mana yang menghasilkan konversi terbanyak? |
| [Level 2 · pandas](level-2/) | 1–3 · DataFrame, groupby, varians, simpangan baku | Kanal mana yang konsisten? |
| | 4–6 · kuartil, IQR, z-score, korelasi | Hari mana yang perlu diperiksa sebelum mengambil keputusan? |
| | 7–9 · merge, funnel, tren promo | Sumber mana yang menghasilkan pelanggan, bukan sekadar lead? |
| | 10–12 · perbandingan, syarat volume, ekspor | Bagaimana memilih kandidat dan membuat laporan CSV? |

## Mulai dari sini

Dari root repo, buka [soal Level 1](level-1/soal.md) dan isi **hanya** [jawaban.py](level-1/jawaban.py).

```sh
cd data-analysis/programming-and-stats/level-1
python cek_jawaban.py --detail 1
python cek_jawaban.py
```

- `--detail N` menampilkan petunjuk dan mengecek satu fungsi. Ganti `N` dengan nomor soal.
- Tanpa opsi: satu poin jika semua uji untuk fungsi tersebut berhasil. **KOSONG** = belum diisi,
  **SALAH** = hasil atau kode perlu diperbaiki, **BENAR** = semua uji fungsi lolos.
- **12/12** lulus sempurna; 10–11 lulus bersyarat. Lengkapi hingga 12/12 sebelum lanjut.
  Simpan progres dengan commit dan push sesuai alur Learning Lab.
- Penilai menyiapkan input tiap soal secara terpisah. Jangan mengubah data, `penilai.py`,
  atau `cek_jawaban.py`. Kembalikan angka tanpa pembulatan (toleransi absolut `0.000001`).

## Data bersama

Kedua level memakai [empat CSV asli](level-1/data/) agar hasil bisa dibandingkan dengan SQL dan spreadsheet.

| CSV | Baris | Satu baris mewakili |
|---|---:|---|
| `kampanye_iklan.csv` | 30 | Kinerja satu kampanye pada satu tanggal. ID kampanye dapat berulang. |
| `lead.csv` | 28 | Satu prospek beserta sumber dan statusnya. `Won` berarti berhasil menjadi pelanggan. |
| `master_sumber.csv` | 4 | Satu kode sumber, nama dan biaya per lead dalam rupiah. |
| `penjualan.csv` | 60 | Satu transaksi. `diskon` berupa pecahan, `revenue` sudah tercatat dalam rupiah. |

Hubungkan lead dan master dengan `kode_sumber`. **Jangan jumlahkan** revenue iklan dan penjualan:
tidak ada ID transaksi bersama untuk memeriksa apakah pendapatan yang sama dihitung dua kali.
