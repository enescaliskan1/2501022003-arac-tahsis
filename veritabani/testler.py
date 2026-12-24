"""Betikleri boş bir veritabanında kurar, sorguları ve T-01..T-20 testlerini çalıştırır.

Kullanım:  python veritabani/testler.py
Ek paket gerekmez (sqlite3 Python ile gelir). Her test temiz bir veritabanında çalışır.
"""
import sqlite3
import sys
from pathlib import Path

KLASOR = Path(__file__).resolve().parent
TALEP = ("INSERT INTO talep(kullanici_id,gidilecek_yer,gorev_aciklamasi,baslangic_zamani,"
         "bitis_zamani,yolcu_sayisi,olusturma_zamani) VALUES ({k},'Gebze','Test görevi',"
         "'{bas}','{bit}',2,'2026-12-24 17:00')")
TAHSIS = ("INSERT INTO tahsis(talep_id,arac_id,filo_sorumlusu_id,tahsis_zamani) "
          "VALUES ({t},{a},1,'2026-12-24 17:00')")
ONAY = ("INSERT INTO onay(talep_id,onaylayan_id,karar,gerekce,karar_zamani) "
        "VALUES ({t},{o},'{karar}',{g},'2026-12-24 17:00')")


def oku(ad):
    return (KLASOR / ad).read_text(encoding="utf-8")


def kur():
    db = sqlite3.connect(":memory:")
    db.executescript(oku("01-tablolar.sql"))
    db.executescript(oku("02-ornek-veri.sql"))
    db.execute("PRAGMA foreign_keys = ON")
    return db


def sorgular():
    """03-sorgular.sql içindeki SELECT ifadelerini sırayla verir."""
    satirlar = [s for s in oku("03-sorgular.sql").splitlines() if not s.lstrip().startswith("--")]
    return [s.strip() for s in "\n".join(satirlar).split(";") if s.strip()]


def calistir(db, sql):
    imlec = db.execute(sql)
    return [s[0] for s in imlec.description], imlec.fetchall()


# (no, ihtiyaç, senaryo, girdi, beklenen, SQL adımları, kontrol)
# kontrol: metin  -> son adım bu hata mesajıyla reddedilmeli
#          (sql, değer) -> adımlar başarılı olmalı ve sql bu değeri vermeli
TESTLER = [
    ("T-01", "İ-01, İ-02", "Tüm koşulları sağlayan talep", "Ehliyeti geçerli, gecikmesi olmayan personel",
     "Talep BEKLIYOR durumunda oluşur",
     [TALEP.format(k=7, bas="2027-01-05 08:00", bit="2027-01-05 17:00")],
     ("SELECT durum FROM talep ORDER BY talep_id DESC LIMIT 1", "BEKLIYOR")),
    ("T-02", "İ-02", "Hatalı zaman aralığı", "Bitiş, başlangıçtan önce", "Kayıt oluşmaz, uyarı verilir",
     [TALEP.format(k=7, bas="2027-01-05 17:00", bit="2027-01-05 08:00")],
     "Bitiş zamanı başlangıçtan sonra olmalıdır"),
    ("T-03", "İ-02", "Ehliyet süresi dolmuş", "Ehliyeti 10.12.2026'da biten personel",
     "Kayıt oluşmaz, uyarı verilir",
     [TALEP.format(k=10, bas="2027-01-05 08:00", bit="2027-01-05 17:00")],
     "Ehliyet görev bitişinde geçerli değil"),
    ("T-04", "İ-02, İ-09", "Gecikmiş iadesi olan personel", "15 numaralı talebin aracını getirmemiş personel",
     "Kayıt oluşmaz, uyarı verilir",
     [TALEP.format(k=12, bas="2027-01-05 08:00", bit="2027-01-05 17:00")],
     "Süresi geçmiş, iade edilmemiş araç var"),
    ("T-05", "İ-04", "Başka birimin amiri onaylıyor", "İK talebi, Saha Operasyon amiri",
     "Karar kaydedilmez", [ONAY.format(t=19, o=3, karar="ONAYLANDI", g="NULL")],
     "Kararı yalnızca talep sahibinin birim amiri verebilir"),
    ("T-06", "İ-04", "Gerekçesiz ret", "Ret kararı, gerekçe boş", "Karar kaydedilmez",
     [ONAY.format(t=19, o=6, karar="REDDEDILDI", g="NULL")], "red_gerekcesi_zorunlu"),
    ("T-07", "İ-05", "K1 Hayır: onaysız talebe tahsis", "BEKLIYOR durumundaki talep 19",
     "Tahsis oluşmaz", [TAHSIS.format(t=19, a=1)], "K1: Talep onaylı değil"),
    ("T-08", "İ-07", "K2 Hayır: bakımdaki araç", "Talep 18, 34 KYA 106 (BAKIMDA)",
     "Tahsis oluşmaz", [TAHSIS.format(t=18, a=6)], "K2: Araç kullanıma açık değil"),
    ("T-09", "İ-07", "K3 Hayır: muayenesi geçmiş araç", "Talep 18, 34 KYA 107 (20.12.2026)",
     "Tahsis oluşmaz", [TAHSIS.format(t=18, a=7)], "K3: Araç muayenesi görev bitişinde geçerli değil"),
    ("T-10", "İ-07", "K4 Hayır: koltuk yetersiz", "8 kişilik talep 20, 5 koltuklu araç",
     "Tahsis oluşmaz", [TAHSIS.format(t=20, a=1)], "K4: Koltuk sayısı yetersiz"),
    ("T-11", "İ-06", "K5 Evet: çakışan tahsis", "Talep 18, aynı gün ayrılmış 34 KYA 105",
     "Tahsis oluşmaz", [TAHSIS.format(t=18, a=5)],
     "K5: Araç bu zaman aralığında başka göreve ayrılmış"),
    ("T-12", "İ-05, İ-06, İ-07", "Tüm kararlar olumlu", "Talep 18, boştaki 34 KYA 101",
     "Tahsis oluşur, talep TAHSISLI olur", [TAHSIS.format(t=18, a=1)],
     ("SELECT durum FROM talep WHERE talep_id=18", "TAHSISLI")),
    ("T-13", "İ-08", "İade edilmemiş aracı teslim etme", "34 KYA 103 hâlâ 15 numaralı görevde",
     "Teslim kaydedilmez",
     [TAHSIS.format(t=18, a=3),
      "UPDATE tahsis SET teslim_zamani='2026-12-28 10:00', cikis_km=99999 WHERE talep_id=18"],
     "Araç önceki görevden henüz iade edilmedi"),
    ("T-14", "İ-08", "Dönüş km çıkıştan küçük", "Çıkış km - 10", "İade kaydedilmez",
     ["UPDATE tahsis SET iade_zamani='2026-12-24 17:30', donus_km=cikis_km-10 WHERE talep_id=16"],
     "donus_km_cikistan_kucuk_olamaz"),
    ("T-15", "İ-08", "Geçerli iade", "Çıkış km + 90",
     "Talep TAMAMLANDI olur, aracın km'si güncellenir",
     ["UPDATE tahsis SET iade_zamani='2026-12-24 17:30', donus_km=cikis_km+90 WHERE talep_id=16"],
     ("SELECT t.durum || ', km farkı ' || (a.guncel_km-th.cikis_km) FROM tahsis th "
      "JOIN talep t USING(talep_id) JOIN arac a USING(arac_id) WHERE th.talep_id=16",
      "TAMAMLANDI, km farkı 90")),
    ("T-16", "İ-09", "Geciken iadeler listesi", "S-3 sorgusu, 24.12.2026 17:00",
     "Yalnızca 34 KYA 103 listelenir", [],
     (lambda db: ", ".join(s[1] for s in calistir(db, sorgular()[2])[1]), "34 KYA 103")),
    ("T-17", "İ-10", "R-01 toplamı ham veriyle aynı mı", "S-1 sorgusu, Kasım 2026",
     "Rapor toplamı = iade kayıtlarının km toplamı", [],
     (lambda db: sum(s[3] for s in calistir(db, sorgular()[0])[1])
      - db.execute("SELECT SUM(donus_km-cikis_km) FROM tahsis "
                   "WHERE teslim_zamani LIKE '2026-11%' AND iade_zamani IS NOT NULL").fetchone()[0], 0)),
    ("T-18", "İ-11", "Kotasını aşan birim", "S-2 sorgusu, Kasım 2026",
     "Yalnızca Satış ve İş Geliştirme 'Aşıldı' görünür", [],
     (lambda db: ", ".join(s[0] for s in calistir(db, sorgular()[1])[1] if s[5] == "Aşıldı"),
      "Satış ve İş Geliştirme")),
    ("T-19", "İ-03", "Ret gerekçesi personele görünür", "Reddedilen talep 12",
     "Durum ve gerekçe birlikte okunur", [],
     ("SELECT t.durum || ': ' || o.gerekce FROM talep t JOIN onay o USING(talep_id) WHERE t.talep_id=12",
      "REDDEDILDI: Mesafe kısa, toplu taşıma kullanılmalı")),
    ("T-20", "İ-12", "Aynı plakayla ikinci araç", "34 KYA 101 yeniden giriliyor", "Kayıt oluşmaz",
     ["INSERT INTO arac(plaka,marka_model,koltuk_sayisi,guncel_km,muayene_bitis) "
      "VALUES ('34 KYA 101','Fiat Egea',5,0,'2028-01-01')"], "UNIQUE constraint failed: arac.plaka"),
]


def test_et(test):
    """(geçti mi, gerçekleşen sonuç) döndürür."""
    *_, adimlar, kontrol = test
    db = kur()
    try:
        for i, adim in enumerate(adimlar):
            try:
                db.execute(adim)
            except sqlite3.IntegrityError as hata:
                son_adim = i == len(adimlar) - 1
                gecti = son_adim and isinstance(kontrol, str) and kontrol in str(hata)
                return gecti, f"Reddedildi: {hata}"
        if isinstance(kontrol, str):
            return False, "Hata bekleniyordu, işlem kabul edildi"
        soru, beklenen = kontrol
        deger = soru(db) if callable(soru) else db.execute(soru).fetchone()[0]
        return deger == beklenen, str(deger)
    finally:
        db.close()


def tablo_yaz(basliklar, satirlar):
    en = [max(len(str(x)) for x in sutun) for sutun in zip(basliklar, *satirlar)]
    for satir in [basliklar, ["-" * e for e in en], *satirlar]:
        print("  " + "  ".join(str(x).ljust(e) for x, e in zip(satir, en)))


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    db = kur()
    print("Kayıt sayıları:", ", ".join(
        f"{t}={db.execute(f'SELECT COUNT(*) FROM {t}').fetchone()[0]}"
        for t in ("birim", "kullanici", "arac", "talep", "onay", "tahsis")))
    for i, sql in enumerate(sorgular(), 1):
        print(f"\nS-{i}")
        tablo_yaz(*calistir(db, sql))
    print("\nTestler")
    gecen = 0
    for test in TESTLER:
        gecti, sonuc = test_et(test)
        gecen += gecti
        print(f"  {test[0]} {'GEÇTİ ' if gecti else 'KALDI '} {test[2]} -> {sonuc}")
    print(f"\n{gecen}/{len(TESTLER)} test geçti")
    sys.exit(gecen != len(TESTLER))
