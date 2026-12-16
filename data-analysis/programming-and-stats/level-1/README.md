# Level 1 · Membaca performa iklan dengan Python

Kamu membantu tim marketing mengevaluasi Google, Meta, dan TikTok. Targetnya:
bisa mengolah baris CSV sendiri dan menjelaskan mengapa kanal dengan klik terbanyak
belum tentu paling efisien. Gunakan Python 3.10+ tanpa pandas.

## Pertama kali menulis fungsi?

Contoh pemanasan, **bukan soal yang dinilai**: hitung sisa anggaran harian.

```python
def sisa_anggaran(batas, terpakai):
    sisa = batas - terpakai
    return sisa

print(sisa_anggaran(50000, 30000))
```

`def` memberi nama fungsi. `batas` dan `terpakai` menerima input; baris menjorok empat
spasi adalah isi fungsi. `return` mengirim hasil ke pemanggil. `print` hanya menampilkan
hasil dan tidak menggantikan `return`.

1. Buka [soal.md](soal.md) dan [jawaban.py](jawaban.py) berdampingan. Mulai dari nomor 1.
2. Di bawah deskripsi fungsi, ganti `raise NotImplementedError` dengan kodemu. Jangan ganti nama fungsi atau parameter.
3. Simpan, lalu jalankan dari folder `level-1`:

```sh
python cek_jawaban.py --detail 1
python cek_jawaban.py
```

Kerjakan satu blok per sesi. Jika salah, coba dulu contoh kecil di soal dan perhatikan tipe
hasilnya. Penilai menyediakan data untuk nomor berikutnya walau pembaca CSV belum selesai.
Setelah **12/12**, lanjut ke [Level 2](../level-2/).
