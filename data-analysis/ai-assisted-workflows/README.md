# ai-assisted-workflows/ — memakai AI untuk mempercepat kerja data

Jalur ini melatih pemakaian AI secara **terukur**: bukan supaya pekerjaan jadi lebih cepat saja,
tapi supaya hasilnya bisa diverifikasi dan tidak menambah kesalahan baru.

## Status

⬜ **Belum ada materi.** Folder ini masih kosong — menunggu latihan dibuat.

## Rencana isi

| Level | Isi |
|---|---|
| 1 | Menyusun prompt untuk eksplorasi data: menjelaskan skema, meminta ringkasan, meminta dugaan anomali |
| 2 | Drafting query: minta AI menulis SQL/Python, lalu verifikasi hasilnya sendiri |
| 3 | Troubleshooting: memakai AI untuk membaca error dan mengusulkan perbaikan |
| 4 | Verifikasi output AI: kapan boleh dipercaya, kapan wajib diuji ulang |

## Prinsip

**AI mempercepat, bukan menggantikan verifikasi.** Setiap output AI tetap harus diuji dengan
penilai otomatis atau dibandingkan dengan hasil manual. Tanpa itu, AI hanya memindahkan
kesalahan lebih cepat ke ujung proses.

## Bentuk bukti yang bisa dicatat

Karena jalur ini tidak punya kunci jawaban, buktinya berupa **log kasus nyata**:

| Yang dicatat | Contoh |
|---|---|
| Masalah awal | Error `no such column: l.nama_sumber` di soal SQL paket-1 no. 4 |
| Prompt yang dipakai | — |
| Usulan AI | — |
| Hasil verifikasi | Skor penilai sebelum vs sesudah |

Log ini yang nanti bisa ditunjukkan sebagai bukti "AI-assisted workflow", bukan sekadar
pernyataan bahwa pernah memakai AI.
