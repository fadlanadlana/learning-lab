"""Kunci dinamis level 1. Kerjakan hanya jawaban.py."""
import csv
from collections import Counter
from statistics import mean, median, multimode
from pathlib import Path
import sys

BASE = Path(__file__).resolve().parent
sys.path.insert(0, str(BASE.parent))
from penilai import DATA, nilai


def kasus():
    path = DATA / "kampanye_iklan.csv"
    with path.open(encoding="utf-8", newline="") as f:
        rows = list(csv.DictReader(f))
    for r in rows:
        for kolom in ("impresi", "klik", "biaya", "konversi", "revenue"):
            r[kolom] = int(r[kolom])
    with (DATA / "lead.csv").open(encoding="utf-8", newline="") as f:
        leads = list(csv.DictReader(f))

    soal = [
        ("ctr", "Gunakan pecahan, bukan persen. Periksa penyebut sebelum membagi.",
         [((r["klik"], r["impresi"]), r["klik"] / r["impresi"]) for r in rows[:2]]
         + [((0, 100), 0), ((0, 0), None)]),
        ("cpa", "Tanpa konversi, biaya per konversi tidak terdefinisi.",
         [((r["biaya"], r["konversi"]), r["biaya"] / r["konversi"]) for r in rows[:2]]
         + [((1000, 0), None), ((0, 2), 0)]),
        ("baca_csv", "Periksa semua baris, nama kolom, urutan dan tipe angka.", [((path,), rows)]),
        ("total_revenue", "Akumulasi semua baris sebelum return.", []),
        ("klik_kanal", "Pakai parameter kanal; jangan mengurutkan klik.", []),
        ("pusat_klik", "Untuk jumlah genap, median memakai dua nilai tengah setelah diurutkan.", []),
        ("sebaran_biaya", "Rentang memakai selisih dua nilai ekstrem, bukan jumlah data.", []),
        ("modus_status", "Bisa ada lebih dari satu modus. Urutkan nama status.", []),
        ("konversi_per_kanal", "Jika kanal muncul lagi, tambahkan ke nilai sebelumnya.", []),
        ("ctr_total", "Bobot tiap baris mengikuti impresi, bukan jumlah hari.", []),
        ("roas_total", "Gabungkan nilai rupiah dulu, baru hitung rasionya.", []),
        ("top_kampanye", "Gabungkan ID berulang sebelum mengurutkan. Periksa aturan seri.", []),
    ]
    for data in (rows, rows[1:8], []):
        soal[3][2].append(((data,), sum(r["revenue"] for r in data)))
        total = Counter()
        for r in data:
            total[r["kanal"]] += r["konversi"]
        soal[8][2].append(((data,), dict(total)))
    for kanal in ("Meta", "Google", "Email"):
        soal[4][2].append(((rows, kanal), [r["klik"] for r in rows if r["kanal"] == kanal]))
    for data in (rows, rows[2:9], rows[:1]):
        klik = [r["klik"] for r in data]
        biaya = [r["biaya"] for r in data]
        soal[5][2].append(((klik,), {"mean": mean(klik), "median": median(klik)}))
        soal[6][2].append(((biaya,), {"min": min(biaya), "max": max(biaya),
                                     "range": max(biaya) - min(biaya)}))
    for data in (leads, leads[:5], [{"status": s} for s in ("Won", "New", "New", "Won")]):
        soal[7][2].append(((data,), sorted(multimode(r["status"] for r in data))))
    for i, atas, bawah in ((9, "klik", "impresi"), (10, "revenue", "biaya")):
        for data in (rows, rows[1:6], [dict(rows[0], impresi=0, biaya=0, klik=0)]):
            pembagi = sum(r[bawah] for r in data)
            rasio = sum(r[atas] for r in data) / pembagi if pembagi else None
            soal[i][2].append(((data,), rasio))
    seri = [dict(r, konversi=1) for r in reversed(rows[:3])]
    for data, n in ((rows, 3), (rows[:8], 2), (seri, 5)):
        jumlah = Counter()
        for r in data:
            jumlah[r["id_kampanye"]] += r["konversi"]
        urut = sorted(jumlah.items(), key=lambda x: (-x[1], x[0]))
        soal[11][2].append(((data, n), urut[:n]))
    return soal


if __name__ == "__main__":
    sys.exit(nilai(BASE, kasus()))
