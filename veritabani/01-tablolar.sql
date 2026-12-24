-- Kurum Aracı Tahsis Sistemi - tablolar ve iş kuralları (SQLite 3)
-- Zaman alanları 'YYYY-MM-DD HH:MM', tarih alanları 'YYYY-MM-DD' biçimindedir.
-- Betik boş bir veritabanında çalıştırılır.

PRAGMA foreign_keys = ON;

CREATE TABLE birim (
    birim_id        INTEGER      PRIMARY KEY,
    birim_adi       VARCHAR(60)  NOT NULL UNIQUE,
    aylik_km_kotasi INTEGER      NOT NULL CHECK (aylik_km_kotasi > 0)
);

CREATE TABLE kullanici (
    kullanici_id  INTEGER      PRIMARY KEY,
    birim_id      INTEGER      NOT NULL REFERENCES birim(birim_id),
    ad_soyad      VARCHAR(80)  NOT NULL,
    eposta        VARCHAR(120) NOT NULL UNIQUE,
    sifre_ozeti   VARCHAR(100) NOT NULL,
    rol           VARCHAR(10)  NOT NULL CHECK (rol IN ('PERSONEL', 'AMIR', 'FILO')),
    ehliyet_bitis DATE         CHECK (ehliyet_bitis IS date(ehliyet_bitis))
);

CREATE TABLE arac (
    arac_id       INTEGER     PRIMARY KEY,
    plaka         VARCHAR(12) NOT NULL UNIQUE,
    marka_model   VARCHAR(60) NOT NULL,
    koltuk_sayisi INTEGER     NOT NULL CHECK (koltuk_sayisi BETWEEN 2 AND 17),
    guncel_km     INTEGER     NOT NULL CHECK (guncel_km >= 0),
    muayene_bitis DATE        NOT NULL CHECK (muayene_bitis IS date(muayene_bitis)),
    durum         VARCHAR(10) NOT NULL DEFAULT 'AKTIF'
                  CHECK (durum IN ('AKTIF', 'BAKIMDA', 'PASIF'))
);

CREATE TABLE talep (
    talep_id         INTEGER      PRIMARY KEY,
    kullanici_id     INTEGER      NOT NULL REFERENCES kullanici(kullanici_id),
    gidilecek_yer    VARCHAR(100) NOT NULL,
    gorev_aciklamasi VARCHAR(250) NOT NULL,
    baslangic_zamani DATETIME     NOT NULL
                     CHECK (baslangic_zamani IS strftime('%Y-%m-%d %H:%M', baslangic_zamani)),
    bitis_zamani     DATETIME     NOT NULL
                     CHECK (bitis_zamani IS strftime('%Y-%m-%d %H:%M', bitis_zamani)),
    yolcu_sayisi     INTEGER      NOT NULL CHECK (yolcu_sayisi >= 1),   -- sürücü dahil
    durum            VARCHAR(15)  NOT NULL DEFAULT 'BEKLIYOR'
                     CHECK (durum IN ('BEKLIYOR', 'ONAYLANDI', 'REDDEDILDI',
                                      'TAHSISLI', 'TESLIM_EDILDI', 'TAMAMLANDI')),
    olusturma_zamani DATETIME     NOT NULL
                     CHECK (olusturma_zamani IS strftime('%Y-%m-%d %H:%M', olusturma_zamani)),
    CHECK (bitis_zamani > baslangic_zamani)
);

CREATE TABLE onay (
    onay_id      INTEGER      PRIMARY KEY,
    talep_id     INTEGER      NOT NULL UNIQUE REFERENCES talep(talep_id),
    onaylayan_id INTEGER      NOT NULL REFERENCES kullanici(kullanici_id),
    karar        VARCHAR(10)  NOT NULL CHECK (karar IN ('ONAYLANDI', 'REDDEDILDI')),
    gerekce      VARCHAR(250),
    karar_zamani DATETIME     NOT NULL
                 CHECK (karar_zamani IS strftime('%Y-%m-%d %H:%M', karar_zamani)),
    CONSTRAINT red_gerekcesi_zorunlu
        CHECK (karar = 'ONAYLANDI' OR length(trim(coalesce(gerekce, ''))) >= 5)
);

CREATE TABLE tahsis (
    tahsis_id         INTEGER      PRIMARY KEY,
    talep_id          INTEGER      NOT NULL UNIQUE REFERENCES talep(talep_id),
    arac_id           INTEGER      NOT NULL REFERENCES arac(arac_id),
    filo_sorumlusu_id INTEGER      NOT NULL REFERENCES kullanici(kullanici_id),
    tahsis_zamani     DATETIME     NOT NULL
                      CHECK (tahsis_zamani IS strftime('%Y-%m-%d %H:%M', tahsis_zamani)),
    teslim_zamani     DATETIME     CHECK (teslim_zamani IS strftime('%Y-%m-%d %H:%M', teslim_zamani)),
    cikis_km          INTEGER      CHECK (cikis_km >= 0),
    iade_zamani       DATETIME     CHECK (iade_zamani IS strftime('%Y-%m-%d %H:%M', iade_zamani)),
    donus_km          INTEGER,
    iade_notu         VARCHAR(250),
    CONSTRAINT teslim_alanlari_birlikte CHECK ((teslim_zamani IS NULL) = (cikis_km IS NULL)),
    CONSTRAINT iade_alanlari_birlikte   CHECK ((iade_zamani IS NULL) = (donus_km IS NULL)),
    CONSTRAINT iade_teslimden_sonra
        CHECK (iade_zamani IS NULL OR (teslim_zamani IS NOT NULL AND iade_zamani >= teslim_zamani)),
    CONSTRAINT donus_km_cikistan_kucuk_olamaz CHECK (donus_km IS NULL OR donus_km >= cikis_km)
);

CREATE INDEX ix_talep_kullanici ON talep(kullanici_id);
CREATE INDEX ix_tahsis_arac     ON tahsis(arac_id);

-- ---------------------------------------------------------------- İŞ KURALLARI

-- Karar tablosu: talep kabul kuralı (İ-02)
CREATE TRIGGER trg_talep_kontrol BEFORE INSERT ON talep
BEGIN
    SELECT RAISE(ABORT, 'Yeni talep BEKLIYOR durumunda açılır')
     WHERE NEW.durum <> 'BEKLIYOR';
    SELECT RAISE(ABORT, 'Talebi yalnızca PERSONEL rolü açabilir')
     WHERE (SELECT rol FROM kullanici WHERE kullanici_id = NEW.kullanici_id) <> 'PERSONEL';
    SELECT RAISE(ABORT, 'Bitiş zamanı başlangıçtan sonra olmalıdır')
     WHERE NEW.bitis_zamani <= NEW.baslangic_zamani;
    SELECT RAISE(ABORT, 'Ehliyet görev bitişinde geçerli değil')
     WHERE coalesce((SELECT ehliyet_bitis FROM kullanici
                      WHERE kullanici_id = NEW.kullanici_id), '') < date(NEW.bitis_zamani);
    SELECT RAISE(ABORT, 'Süresi geçmiş, iade edilmemiş araç var')
     WHERE EXISTS (SELECT 1 FROM tahsis th JOIN talep t ON t.talep_id = th.talep_id
                    WHERE t.kullanici_id = NEW.kullanici_id
                      AND th.teslim_zamani IS NOT NULL AND th.iade_zamani IS NULL
                      AND t.bitis_zamani < NEW.olusturma_zamani);
END;

-- Kararı yalnızca talep sahibinin birim amiri verir (İ-04)
CREATE TRIGGER trg_onay_kontrol BEFORE INSERT ON onay
BEGIN
    SELECT RAISE(ABORT, 'Talep onay beklemiyor')
     WHERE (SELECT durum FROM talep WHERE talep_id = NEW.talep_id) <> 'BEKLIYOR';
    SELECT RAISE(ABORT, 'Kararı yalnızca talep sahibinin birim amiri verebilir')
     WHERE NOT EXISTS (SELECT 1
                         FROM talep t
                         JOIN kullanici p ON p.kullanici_id = t.kullanici_id
                         JOIN kullanici a ON a.birim_id = p.birim_id
                        WHERE t.talep_id = NEW.talep_id
                          AND a.kullanici_id = NEW.onaylayan_id AND a.rol = 'AMIR');
END;

CREATE TRIGGER trg_onay_sonrasi AFTER INSERT ON onay
BEGIN
    UPDATE talep SET durum = NEW.karar WHERE talep_id = NEW.talep_id;
END;

-- Akış çizelgesi: tahsis algoritması, K1-K5 kararları (İ-05, İ-06, İ-07)
CREATE TRIGGER trg_tahsis_kontrol BEFORE INSERT ON tahsis
BEGIN
    SELECT RAISE(ABORT, 'Tahsisi yalnızca FILO rolü yapabilir')
     WHERE (SELECT rol FROM kullanici WHERE kullanici_id = NEW.filo_sorumlusu_id) <> 'FILO';
    SELECT RAISE(ABORT, 'Teslim ve iade bilgisi tahsisten sonra girilir')
     WHERE NEW.teslim_zamani IS NOT NULL OR NEW.iade_zamani IS NOT NULL;
    SELECT RAISE(ABORT, 'K1: Talep onaylı değil')
     WHERE (SELECT durum FROM talep WHERE talep_id = NEW.talep_id) <> 'ONAYLANDI';
    SELECT RAISE(ABORT, 'K2: Araç kullanıma açık değil')
     WHERE (SELECT durum FROM arac WHERE arac_id = NEW.arac_id) <> 'AKTIF';
    SELECT RAISE(ABORT, 'K3: Araç muayenesi görev bitişinde geçerli değil')
     WHERE (SELECT muayene_bitis FROM arac WHERE arac_id = NEW.arac_id)
         < (SELECT date(bitis_zamani) FROM talep WHERE talep_id = NEW.talep_id);
    SELECT RAISE(ABORT, 'K4: Koltuk sayısı yetersiz')
     WHERE (SELECT koltuk_sayisi FROM arac WHERE arac_id = NEW.arac_id)
         < (SELECT yolcu_sayisi FROM talep WHERE talep_id = NEW.talep_id);
    SELECT RAISE(ABORT, 'K5: Araç bu zaman aralığında başka göreve ayrılmış')
     WHERE EXISTS (SELECT 1
                     FROM tahsis th
                     JOIN talep eski ON eski.talep_id = th.talep_id
                     JOIN talep yeni ON yeni.talep_id = NEW.talep_id
                    WHERE th.arac_id = NEW.arac_id AND th.iade_zamani IS NULL
                      AND eski.baslangic_zamani < yeni.bitis_zamani
                      AND eski.bitis_zamani     > yeni.baslangic_zamani);
END;

CREATE TRIGGER trg_tahsis_sonrasi AFTER INSERT ON tahsis
BEGIN
    UPDATE talep SET durum = 'TAHSISLI' WHERE talep_id = NEW.talep_id;
END;

CREATE TRIGGER trg_tahsis_degismez BEFORE UPDATE OF talep_id, arac_id ON tahsis
BEGIN
    SELECT RAISE(ABORT, 'Tahsisin talebi ve aracı değiştirilemez');
END;

-- Anahtar teslimi (İ-08)
CREATE TRIGGER trg_teslim_kontrol BEFORE UPDATE OF teslim_zamani ON tahsis
WHEN OLD.teslim_zamani IS NULL AND NEW.teslim_zamani IS NOT NULL
BEGIN
    SELECT RAISE(ABORT, 'Araç önceki görevden henüz iade edilmedi')
     WHERE EXISTS (SELECT 1 FROM tahsis
                    WHERE arac_id = NEW.arac_id AND tahsis_id <> NEW.tahsis_id
                      AND teslim_zamani IS NOT NULL AND iade_zamani IS NULL);
    SELECT RAISE(ABORT, 'Çıkış km aracın güncel km değerinden küçük olamaz')
     WHERE NEW.cikis_km < (SELECT guncel_km FROM arac WHERE arac_id = NEW.arac_id);
END;

CREATE TRIGGER trg_teslim_sonrasi AFTER UPDATE OF teslim_zamani ON tahsis
WHEN OLD.teslim_zamani IS NULL AND NEW.teslim_zamani IS NOT NULL
BEGIN
    UPDATE talep SET durum = 'TESLIM_EDILDI' WHERE talep_id = NEW.talep_id;
END;

-- İade (İ-08)
CREATE TRIGGER trg_iade_sonrasi AFTER UPDATE OF iade_zamani ON tahsis
WHEN OLD.iade_zamani IS NULL AND NEW.iade_zamani IS NOT NULL
BEGIN
    UPDATE talep SET durum = 'TAMAMLANDI' WHERE talep_id = NEW.talep_id;
    UPDATE arac  SET guncel_km = NEW.donus_km WHERE arac_id = NEW.arac_id;
END;
