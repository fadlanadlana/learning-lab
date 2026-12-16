"""Level 1 | Marketing. Baca soal.md, lalu ganti tiap raise dengan pekerjaanmu.
Cek satu fungsi: python cek_jawaban.py --detail 1 (dari folder level ini).
"""
import csv
import statistics


def ctr(klik, impresi):
    """1. CTR satu iklan sebagai pecahan; None jika tidak ada impresi."""
    raise NotImplementedError


def cpa(biaya, konversi):
    """2. Biaya per konversi dalam rupiah; None jika tidak ada konversi."""
    raise NotImplementedError


def baca_csv(path):
    """3. Baca kampanye menjadi list berisi dict; ubah lima kolom metrik menjadi int."""
    raise NotImplementedError


def total_revenue(rows):
    """4. Jumlahkan revenue iklan, termasuk baris bernilai nol."""
    raise NotImplementedError


def klik_kanal(rows, kanal):
    """5. List klik untuk kanal yang diminta, sesuai urutan input."""
    raise NotImplementedError


def pusat_klik(angka):
    """6. Dict dengan kunci mean dan median."""
    raise NotImplementedError


def sebaran_biaya(angka):
    """7. Dict dengan kunci min, max, range."""
    raise NotImplementedError


def modus_status(leads):
    """8. List semua status lead dengan frekuensi tertinggi, urut A-Z."""
    raise NotImplementedError


def konversi_per_kanal(rows):
    """9. Dict kanal ke total konversi."""
    raise NotImplementedError


def ctr_total(rows):
    """10. CTR gabungan; None jika total impresi nol."""
    raise NotImplementedError


def roas_total(rows):
    """11. ROAS gabungan; None jika total biaya nol."""
    raise NotImplementedError


def top_kampanye(rows, n):
    """12. List tuple (id_kampanye, total konversi), ambil n teratas."""
    raise NotImplementedError
