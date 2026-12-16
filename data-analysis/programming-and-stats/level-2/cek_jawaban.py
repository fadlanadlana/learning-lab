"""Kunci dinamis level 2. Kerjakan hanya jawaban.py."""
from math import isclose
from tempfile import TemporaryDirectory
from pathlib import Path
import sys

BASE = Path(__file__).resolve().parent
sys.path.insert(0, str(BASE.parent))
from penilai import DATA, nilai, periksa

try:
    import pandas as pd
except ModuleNotFoundError as exc:
    sys.exit(f"{exc}. Dari folder level-2 jalankan: python -m pip install -r requirements.txt")


def cek(fungsi, args, acuan):
    if not isinstance(acuan, pd.DataFrame):
        return periksa(fungsi, args, acuan)
    if args[-1] is None:  # tujuan ekspor selalu baru, bukan file milik peserta
        with TemporaryDirectory() as tmp:
            tujuan = Path(tmp) / "laporan.csv"
            fungsi(args[0], tujuan)
            if not tujuan.is_file():
                raise ValueError("File belum dibuat di path yang diberikan.")
            hasil = pd.read_csv(tujuan)
    else:
        hasil = fungsi(*args)
    if not isinstance(hasil, pd.DataFrame):
        raise TypeError("Kembalikan DataFrame, bukan Series atau hasil print.")
    if list(hasil.columns) != list(acuan.columns):
        raise ValueError(f"Kolom dan urutan yang diminta: {list(acuan.columns)}")
    if "tanggal" in acuan and not pd.api.types.is_datetime64_any_dtype(hasil.tanggal):
        raise TypeError("Ubah tanggal menjadi datetime.")
    if len(hasil) != len(acuan):
        raise ValueError("Jumlah baris berbeda. Cek filter dan duplikasi.")
    for kolom in acuan:
        a, b = hasil[kolom].reset_index(drop=True), acuan[kolom].reset_index(drop=True)
        pesan = f"Periksa kolom {kolom}, urutan baris dan nilai kosong."
        if pd.api.types.is_numeric_dtype(b):
            if not pd.api.types.is_numeric_dtype(a) or pd.api.types.is_bool_dtype(a):
                raise TypeError(f"Kolom {kolom} harus numerik.")
            if not a.isna().equals(b.isna()) or not all(
                isclose(x, y, rel_tol=0, abs_tol=1e-6) for x, y in zip(a.dropna(), b.dropna())
            ):
                raise ValueError(pesan)
            continue
        try:
            pd.testing.assert_series_equal(a, b, check_dtype=False, check_exact=False,
                                           atol=1e-6, rtol=0)
        except AssertionError:
            raise ValueError(pesan) from None


def kasus():
    path = DATA / "kampanye_iklan.csv"
    iklan = pd.read_csv(path, parse_dates=["tanggal"])
    lead = pd.read_csv(DATA / "lead.csv")
    master = pd.read_csv(DATA / "master_sumber.csv")
    jual = pd.read_csv(DATA / "penjualan.csv")
    tips = {
        "baca_iklan": "Baca semua kolom, termasuk tanggal sebagai datetime.",
        "kpi_kanal": "Jumlahkan dulu per kanal, baru hitung rasio. Periksa urutan kolom.",
        "variasi_konversi": "Gunakan penyebut n-1, bukan n. Hitung per kanal.",
        "outlier_biaya": "Gunakan kedua pagar global; kembalikan tanggal, bukan indeks.",
        "z_konversi": "Gunakan simpangan baku sampel global dan nilai absolut z.",
        "korelasi": "Saring kanal sebelum membandingkan dua kolom numerik.",
        "gabung_lead": "Pertahankan semua lead, termasuk yang kodenya tidak dikenal.",
        "funnel_sumber": "Hitung seluruh lead sebagai penyebut. Tanpa Won, biaya per Won kosong.",
        "tren_promo": "Saring transaksi promo dulu. Periode pertama tidak punya pembanding.",
        "banding_ctr": "Gunakan A sebagai acuan. Bedakan poin persentase dan perubahan relatif.",
        "prioritas": "Cek syarat volume sebelum mengurutkan ROAS. Jangan bulatkan.",
        "ekspor_laporan": "Cek nama kolom, urutan ROAS, pemisah koma dan indeks tambahan.",
    }
    uji = {nama: [] for nama in tips}
    uji["baca_iklan"].append(((path,), iklan))
    for df in (iklan, iklan.iloc[17:2:-1]):
        grup = df.groupby("kanal")
        t = grup[["impresi", "klik", "biaya", "konversi", "revenue"]].sum()
        t["ctr"] = t.klik / t.impresi
        t["cvr"] = t.konversi / t.klik
        t["cpa"] = t.biaya / t.konversi
        t["roas"] = t.revenue / t.biaya
        kpi = t[["biaya", "konversi", "ctr", "cvr", "cpa", "roas"]].reset_index()
        uji["kpi_kanal"].append(((df,), kpi))
        variasi = grup.konversi.agg(varians="var", std="std").reset_index()
        uji["variasi_konversi"].append(((df,), variasi))
        q1, q3 = df.biaya.quantile([0.25, 0.75])
        pagar = 1.5 * (q3 - q1)
        ekstrem = ~df.biaya.between(q1 - pagar, q3 + pagar)
        tanggal = df.tanggal.dt.strftime("%Y-%m-%d")
        uji["outlier_biaya"].append(((df,), sorted(tanggal[ekstrem])))
        z = (df.konversi - df.konversi.mean()) / df.konversi.std()
        for batas in (1, 2):
            uji["z_konversi"].append(((df, batas), sorted(tanggal[z.abs() >= batas])))
        for kanal, bagian in grup:
            r = bagian.biaya.corr(bagian.konversi)
            uji["korelasi"].append(((df, kanal), r))
        for a, b in (("Google", "Meta"), ("TikTok", "Google")):
            awal, akhir = t.loc[a, "ctr"], t.loc[b, "ctr"]
            uji["banding_ctr"].append(((df, a, b), {
                "selisih_pp": (akhir - awal) * 100, "lift_relatif": akhir / awal - 1}))
        laporan = kpi.sort_values(["roas", "kanal"], ascending=[False, True])
        for batas in (0, 100, t.konversi.max(), t.konversi.max() + 1):
            lolos = laporan[laporan.konversi >= batas]
            pilih = None if lolos.empty else lolos.kanal.iloc[0]
            uji["prioritas"].append(((df, int(batas)), pilih))
        uji["ekspor_laporan"].append(((df, None), laporan))
        if df is iklan:
            seri = df.sort_values("kanal", ascending=False).assign(revenue=2 * df.biaya)
            laporan_seri = kpi.assign(roas=2.0)  # kpi sudah urut kanal A-Z
            uji["prioritas"].append(((seri, 0), laporan_seri.kanal.iloc[0]))
            uji["ekspor_laporan"].append(((seri, None), laporan_seri))

    for data, ref in ((lead, master), (lead.iloc[::-3], master.iloc[1:])):
        gabung = data.join(ref.set_index("kode_sumber"), on="kode_sumber")
        uji["gabung_lead"].append(((data, ref), gabung))
        gabung = gabung.assign(won=gabung.status.eq("Won").astype(int))
        funnel = gabung.groupby("nama_sumber").agg(
            lead=("id_lead", "size"), won=("won", "sum"), biaya=("biaya_per_lead", "sum"))
        funnel["win_rate"] = funnel.won / funnel.lead
        funnel["biaya_per_won"] = funnel.pop("biaya") / funnel.won.where(funnel.won > 0)
        uji["funnel_sumber"].append(((data, ref), funnel.reset_index()))
    for data in (jual, jual.iloc[::-2]):
        promo = data[data.diskon > 0].groupby("bulan").revenue.sum().reset_index()
        promo["growth"] = promo.revenue.pct_change()
        uji["tren_promo"].append(((data,), promo))
    return [(nama, tips[nama], uji[nama]) for nama in tips]


if __name__ == "__main__":
    sys.exit(nilai(BASE, kasus(), cek))
