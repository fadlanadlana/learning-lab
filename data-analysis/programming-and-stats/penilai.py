"""Penilai bersama. Kunci tiap level ada di cek_jawaban.py, bukan di jawaban.py."""
import argparse
import copy
import importlib.util
import math
import traceback
from numbers import Real
from pathlib import Path


DATA = Path(__file__).resolve().parent / "level-1" / "data"


def cocok(hasil, acuan):
    if isinstance(acuan, Real):
        return (isinstance(hasil, Real) and not isinstance(hasil, bool)
                and math.isclose(hasil, acuan, rel_tol=0, abs_tol=1e-6))
    if isinstance(acuan, dict):
        return (isinstance(hasil, dict) and hasil.keys() == acuan.keys()
                and all(cocok(hasil[k], v) for k, v in acuan.items()))
    if isinstance(acuan, list) and acuan and isinstance(acuan[0], dict):
        # CSV: tipe hasil konversi tiap sel juga bagian dari soal.
        return (isinstance(hasil, list) and len(hasil) == len(acuan)
                and all(isinstance(a, dict) and a.keys() == b.keys()
                        and all(type(a[k]) is type(v) and a[k] == v for k, v in b.items())
                        for a, b in zip(hasil, acuan)))
    if isinstance(acuan, (list, tuple)):
        return (isinstance(hasil, type(acuan)) and len(hasil) == len(acuan)
                and all(cocok(a, b) for a, b in zip(hasil, acuan)))
    return isinstance(hasil, type(acuan)) and hasil == acuan


def periksa(fungsi, args, acuan):
    hasil = fungsi(*args)
    if not cocok(hasil, acuan):
        raise AssertionError(f"Hasil {type(hasil).__name__} belum sesuai. Cek nilai dan format.")


def nilai(folder, soal, pemeriksa=periksa):
    parser = argparse.ArgumentParser(description="Latihan Python dan statistika marketing")
    parser.add_argument("--detail", type=int, choices=range(1, len(soal) + 1),
                        help="Cek satu soal dengan petunjuk, tanpa nilai kelulusan.")
    nomor = parser.parse_args().detail
    spec = importlib.util.spec_from_file_location("jawaban", folder / "jawaban.py")
    modul = importlib.util.module_from_spec(spec)
    try:
        spec.loader.exec_module(modul)
    except Exception:
        print("GAGAL memuat jawaban.py. Periksa baris berikut:")
        traceback.print_exc()
        return 1

    print(f"Python + statistika marketing | {folder.name}")
    benar = 0
    for no, (nama, petunjuk, kasus) in enumerate(soal, 1):
        if nomor and no != nomor:
            continue
        if nomor:
            print("Petunjuk:", petunjuk)
        for i, (args, acuan) in enumerate(kasus, 1):
            try:
                fungsi = getattr(modul, nama, None)
                if not callable(fungsi):
                    raise ValueError("Nama fungsi tidak ditemukan di jawaban.py")
                pemeriksa(fungsi, copy.deepcopy(args), acuan)
            except NotImplementedError:
                print(f"{no:2}. KOSONG  {nama}")
                break
            except Exception as exc:
                print(f"{no:2}. SALAH   {nama} (uji {i}): {type(exc).__name__}: {str(exc)[:160]}")
                if not nomor:
                    print("    Petunjuk:", petunjuk)
                break
        else:
            benar += 1
            print(f"{no:2}. BENAR   {nama} ({len(kasus)} uji)")
    if nomor:
        return 0 if benar else 1
    print(f"\nSKOR: {benar} / {len(soal)} benar")
    if benar == len(soal):
        print("STATUS: LULUS SEMPURNA")
        return 0
    if benar >= len(soal) - 2:
        print("STATUS: LULUS BERSYARAT - lengkapi sebelum lanjut")
    else:
        print("STATUS: BELUM LULUS - ulangi soal SALAH atau KOSONG")
    return 1
