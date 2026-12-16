"""Level 2 | Marketing. Baca soal.md, lalu ganti tiap raise dengan pekerjaanmu.
Cek satu fungsi: python cek_jawaban.py --detail 1 (dari folder level ini).
"""
import pandas as pd


def baca_iklan(path):
    """1. DataFrame kampanye dengan tanggal bertipe datetime."""
    raise NotImplementedError


def kpi_kanal(df):
    """2. DataFrame: kanal, biaya, konversi, ctr, cvr, cpa, roas."""
    raise NotImplementedError


def variasi_konversi(df):
    """3. DataFrame: kanal, varians, std untuk sampel konversi."""
    raise NotImplementedError


def outlier_biaya(df):
    """4. List tanggal ISO dengan biaya di luar pagar IQR."""
    raise NotImplementedError


def z_konversi(df, batas):
    """5. List tanggal ISO saat nilai absolut z-score mencapai batas."""
    raise NotImplementedError


def korelasi(df, kanal):
    """6. Korelasi Pearson biaya dan konversi di satu kanal."""
    raise NotImplementedError


def gabung_lead(leads, master):
    """7. DataFrame semua lead dengan nama_sumber dan biaya_per_lead."""
    raise NotImplementedError


def funnel_sumber(leads, master):
    """8. DataFrame: nama_sumber, lead, won, win_rate, biaya_per_won."""
    raise NotImplementedError


def tren_promo(penjualan):
    """9. DataFrame: bulan, revenue, growth untuk transaksi berdiskon."""
    raise NotImplementedError


def banding_ctr(df, kanal_a, kanal_b):
    """10. Dict berisi selisih_pp dan lift_relatif CTR B terhadap A."""
    raise NotImplementedError


def prioritas(df, min_konversi):
    """11. Nama kanal dengan ROAS tertinggi setelah syarat volume; None jika tak ada."""
    raise NotImplementedError


def ekspor_laporan(df, path):
    """12. Tulis ringkasan kanal ke CSV sesuai soal 12."""
    raise NotImplementedError
