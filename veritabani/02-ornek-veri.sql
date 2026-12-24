-- Kurum Aracı Tahsis Sistemi - örnek veri (tamamı kurgusaldır)
-- Kayıtlar gerçek iş sırasıyla girilir: talep -> onay -> tahsis -> teslim -> iade.
-- Talep durumu ve araç km'si elle yazılmaz, 01-tablolar.sql içindeki tetikleyiciler günceller.

PRAGMA foreign_keys = ON;
BEGIN;

INSERT INTO birim (birim_id, birim_adi, aylik_km_kotasi) VALUES
    (1, 'İdari İşler', 300),
    (2, 'Saha Operasyon', 1200),
    (3, 'Proje ve Etüt', 600),
    (4, 'Satış ve İş Geliştirme', 600),
    (5, 'İnsan Kaynakları', 200);

INSERT INTO kullanici (kullanici_id, birim_id, ad_soyad, eposta, sifre_ozeti, rol, ehliyet_bitis) VALUES
    (1, 1, 'Hatice Demirel', 'hatice.demirel@kuzeyyaka.example', 'ornek-ozet-01', 'FILO', NULL),
    (2, 1, 'Murat Şen', 'murat.sen@kuzeyyaka.example', 'ornek-ozet-02', 'AMIR', NULL),
    (3, 2, 'Selin Kaya', 'selin.kaya@kuzeyyaka.example', 'ornek-ozet-03', 'AMIR', NULL),
    (4, 3, 'Okan Yıldız', 'okan.yildiz@kuzeyyaka.example', 'ornek-ozet-04', 'AMIR', NULL),
    (5, 4, 'Derya Aslan', 'derya.aslan@kuzeyyaka.example', 'ornek-ozet-05', 'AMIR', NULL),
    (6, 5, 'Cem Uçar', 'cem.ucar@kuzeyyaka.example', 'ornek-ozet-06', 'AMIR', NULL),
    (7, 2, 'Emre Aksoy', 'emre.aksoy@kuzeyyaka.example', 'ornek-ozet-07', 'PERSONEL', '2031-05-14'),
    (8, 2, 'Zeynep Koç', 'zeynep.koc@kuzeyyaka.example', 'ornek-ozet-08', 'PERSONEL', '2029-09-02'),
    (9, 3, 'Burak Çelik', 'burak.celik@kuzeyyaka.example', 'ornek-ozet-09', 'PERSONEL', '2030-03-21'),
    (10, 3, 'Elif Arslan', 'elif.arslan@kuzeyyaka.example', 'ornek-ozet-10', 'PERSONEL', '2026-12-10'),
    (11, 4, 'Tolga Er', 'tolga.er@kuzeyyaka.example', 'ornek-ozet-11', 'PERSONEL', '2032-01-30'),
    (12, 4, 'Nazlı Güneş', 'nazli.gunes@kuzeyyaka.example', 'ornek-ozet-12', 'PERSONEL', '2028-07-18'),
    (13, 5, 'Kerem Polat', 'kerem.polat@kuzeyyaka.example', 'ornek-ozet-13', 'PERSONEL', '2033-11-05'),
    (14, 1, 'Ayşe Tunç', 'ayse.tunc@kuzeyyaka.example', 'ornek-ozet-14', 'PERSONEL', '2027-06-25');

INSERT INTO arac (arac_id, plaka, marka_model, koltuk_sayisi, guncel_km, muayene_bitis, durum) VALUES
    (1, '34 KYA 101', 'Fiat Egea', 5, 48210, '2027-08-14', 'AKTIF'),
    (2, '34 KYA 102', 'Fiat Egea', 5, 51940, '2027-08-14', 'AKTIF'),
    (3, '34 KYA 103', 'Renault Clio', 5, 37415, '2027-05-03', 'AKTIF'),
    (4, '34 KYA 104', 'Ford Transit Custom', 9, 88120, '2027-02-19', 'AKTIF'),
    (5, '34 KYA 105', 'Dacia Duster', 5, 64305, '2027-10-22', 'AKTIF'),
    (6, '34 KYA 106', 'Renault Megane', 5, 72880, '2027-04-11', 'BAKIMDA'),
    (7, '34 KYA 107', 'Fiat Doblo', 5, 95460, '2026-12-20', 'AKTIF'),
    (8, '34 KYA 108', 'Volkswagen Caddy', 5, 29875, '2028-03-09', 'AKTIF');

-- Talep 1
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (1, 7, 'Gebze', 'Şantiye haftalık kontrolü', '2026-11-03 08:30', '2026-11-03 17:30', 3, '2026-11-02 09:15');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (1, 1, 3, 'ONAYLANDI', NULL, '2026-11-02 11:40');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (1, 1, 5, 1, '2026-11-02 16:30');
UPDATE tahsis SET teslim_zamani = '2026-11-03 08:30', cikis_km = 64305 WHERE tahsis_id = 1;
UPDATE tahsis SET iade_zamani = '2026-11-03 17:10', donus_km = 64447, iade_notu = NULL WHERE tahsis_id = 1;

-- Talep 2
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (2, 11, 'Kadıköy', 'Müşteri toplantısı', '2026-11-04 10:00', '2026-11-04 14:00', 2, '2026-11-03 10:05');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (2, 2, 5, 'ONAYLANDI', NULL, '2026-11-03 13:20');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (2, 2, 1, 1, '2026-11-03 16:30');
UPDATE tahsis SET teslim_zamani = '2026-11-04 10:00', cikis_km = 48210 WHERE tahsis_id = 2;
UPDATE tahsis SET iade_zamani = '2026-11-04 13:45', donus_km = 48248, iade_notu = NULL WHERE tahsis_id = 2;

-- Talep 3
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (3, 9, 'Çatalca', 'Arazi etüdü', '2026-11-05 08:00', '2026-11-05 18:00', 4, '2026-11-03 14:30');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (3, 3, 4, 'ONAYLANDI', NULL, '2026-11-04 09:10');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (3, 3, 5, 1, '2026-11-04 16:30');
UPDATE tahsis SET teslim_zamani = '2026-11-05 08:00', cikis_km = 64447 WHERE tahsis_id = 3;
UPDATE tahsis SET iade_zamani = '2026-11-05 18:40', donus_km = 64615, iade_notu = 'Araç çamurlu, yıkamaya gönderildi' WHERE tahsis_id = 3;

-- Talep 4
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (4, 8, 'Tuzla', 'Bakım ekibi sevki', '2026-11-09 08:00', '2026-11-09 17:00', 7, '2026-11-06 11:00');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (4, 4, 3, 'ONAYLANDI', NULL, '2026-11-06 15:25');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (4, 4, 4, 1, '2026-11-06 16:30');
UPDATE tahsis SET teslim_zamani = '2026-11-09 08:00', cikis_km = 88120 WHERE tahsis_id = 4;
UPDATE tahsis SET iade_zamani = '2026-11-09 16:50', donus_km = 88244, iade_notu = NULL WHERE tahsis_id = 4;

-- Talep 5
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (5, 13, 'Beşiktaş', 'Üniversite kariyer günü', '2026-11-11 09:00', '2026-11-11 16:00', 3, '2026-11-09 10:20');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (5, 5, 6, 'ONAYLANDI', NULL, '2026-11-09 16:45');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (5, 5, 3, 1, '2026-11-09 16:30');
UPDATE tahsis SET teslim_zamani = '2026-11-11 09:00', cikis_km = 37415 WHERE tahsis_id = 5;
UPDATE tahsis SET iade_zamani = '2026-11-11 15:30', donus_km = 37461, iade_notu = NULL WHERE tahsis_id = 5;

-- Talep 6
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (6, 12, 'Bursa', 'Bayi ziyareti', '2026-11-12 07:00', '2026-11-12 20:00', 2, '2026-11-10 09:40');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (6, 6, 5, 'ONAYLANDI', NULL, '2026-11-10 10:15');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (6, 6, 1, 1, '2026-11-10 16:30');
UPDATE tahsis SET teslim_zamani = '2026-11-12 07:00', cikis_km = 48248 WHERE tahsis_id = 6;
UPDATE tahsis SET iade_zamani = '2026-11-12 21:05', donus_km = 48560, iade_notu = NULL WHERE tahsis_id = 6;

-- Talep 7
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (7, 7, 'Sakarya', 'İki günlük şantiye denetimi', '2026-11-16 07:00', '2026-11-17 19:00', 3, '2026-11-12 13:10');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (7, 7, 3, 'ONAYLANDI', NULL, '2026-11-13 09:30');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (7, 7, 5, 1, '2026-11-13 16:30');
UPDATE tahsis SET teslim_zamani = '2026-11-16 07:00', cikis_km = 64615 WHERE tahsis_id = 7;
UPDATE tahsis SET iade_zamani = '2026-11-17 18:25', donus_km = 65011, iade_notu = NULL WHERE tahsis_id = 7;

-- Talep 8
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (8, 14, 'Fatih', 'Noter ve vergi dairesi işlemleri', '2026-11-18 09:30', '2026-11-18 12:30', 1, '2026-11-17 15:00');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (8, 8, 2, 'ONAYLANDI', NULL, '2026-11-17 16:10');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (8, 8, 2, 1, '2026-11-17 16:30');
UPDATE tahsis SET teslim_zamani = '2026-11-18 09:30', cikis_km = 51940 WHERE tahsis_id = 8;
UPDATE tahsis SET iade_zamani = '2026-11-18 12:15', donus_km = 51962, iade_notu = NULL WHERE tahsis_id = 8;

-- Talep 9
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (9, 9, 'Silivri', 'Zemin etüdü', '2026-11-19 08:00', '2026-11-19 18:00', 3, '2026-11-17 09:25');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (9, 9, 4, 'ONAYLANDI', NULL, '2026-11-17 14:00');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (9, 9, 2, 1, '2026-11-17 16:30');
UPDATE tahsis SET teslim_zamani = '2026-11-19 08:00', cikis_km = 51962 WHERE tahsis_id = 9;
UPDATE tahsis SET iade_zamani = '2026-11-19 17:35', donus_km = 52120, iade_notu = NULL WHERE tahsis_id = 9;

-- Talep 10
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (10, 8, 'Kocaeli', 'Depo sayımı ekibi', '2026-11-23 08:00', '2026-11-23 18:00', 8, '2026-11-19 10:45');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (10, 10, 3, 'ONAYLANDI', NULL, '2026-11-20 09:05');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (10, 10, 4, 1, '2026-11-20 16:30');
UPDATE tahsis SET teslim_zamani = '2026-11-23 08:00', cikis_km = 88244 WHERE tahsis_id = 10;
UPDATE tahsis SET iade_zamani = '2026-11-23 17:55', donus_km = 88480, iade_notu = 'Sağ arka lastik basıncı düşük' WHERE tahsis_id = 10;

-- Talep 11
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (11, 11, 'Tekirdağ', 'Fuar katılımı', '2026-11-25 07:00', '2026-11-25 20:00', 4, '2026-11-23 11:30');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (11, 11, 5, 'ONAYLANDI', NULL, '2026-11-23 13:50');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (11, 11, 1, 1, '2026-11-23 16:30');
UPDATE tahsis SET teslim_zamani = '2026-11-25 07:00', cikis_km = 48560 WHERE tahsis_id = 11;
UPDATE tahsis SET iade_zamani = '2026-11-25 19:40', donus_km = 48844, iade_notu = NULL WHERE tahsis_id = 11;

-- Talep 12
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (12, 13, 'Esenler', 'Aday karşılama', '2026-11-26 13:00', '2026-11-26 15:00', 1, '2026-11-25 16:20');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (12, 12, 6, 'REDDEDILDI', 'Mesafe kısa, toplu taşıma kullanılmalı', '2026-11-26 09:00');

-- Talep 13
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (13, 7, 'Gebze', 'Şantiye haftalık kontrolü', '2026-12-08 08:00', '2026-12-08 17:00', 3, '2026-12-07 09:00');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (13, 13, 3, 'ONAYLANDI', NULL, '2026-12-07 10:30');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (12, 13, 5, 1, '2026-12-07 16:30');
UPDATE tahsis SET teslim_zamani = '2026-12-08 08:00', cikis_km = 65011 WHERE tahsis_id = 12;
UPDATE tahsis SET iade_zamani = '2026-12-08 19:10', donus_km = 65161, iade_notu = NULL WHERE tahsis_id = 12;

-- Talep 14
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (14, 9, 'Arnavutköy', 'Etüt numune alımı', '2026-12-15 08:30', '2026-12-15 16:30', 2, '2026-12-14 09:50');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (14, 14, 4, 'ONAYLANDI', NULL, '2026-12-14 13:15');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (13, 14, 2, 1, '2026-12-14 16:30');
UPDATE tahsis SET teslim_zamani = '2026-12-15 08:30', cikis_km = 52120 WHERE tahsis_id = 13;
UPDATE tahsis SET iade_zamani = '2026-12-15 16:05', donus_km = 52216, iade_notu = NULL WHERE tahsis_id = 13;

-- Talep 15
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (15, 12, 'Edirne', 'İki günlük bayi eğitimi', '2026-12-22 09:00', '2026-12-23 18:00', 2, '2026-12-18 14:10');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (15, 15, 5, 'ONAYLANDI', NULL, '2026-12-18 16:00');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (14, 15, 3, 1, '2026-12-18 16:30');
UPDATE tahsis SET teslim_zamani = '2026-12-22 09:00', cikis_km = 37461 WHERE tahsis_id = 14;

-- Talep 16
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (16, 8, 'Tuzla', 'Bakım ekibi sevki', '2026-12-24 08:00', '2026-12-24 18:00', 6, '2026-12-22 10:00');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (16, 16, 3, 'ONAYLANDI', NULL, '2026-12-22 11:35');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (15, 16, 4, 1, '2026-12-22 16:30');
UPDATE tahsis SET teslim_zamani = '2026-12-24 08:00', cikis_km = 88480 WHERE tahsis_id = 15;

-- Talep 17
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (17, 7, 'Gebze', 'Şantiye yıl sonu kontrolü', '2026-12-28 08:00', '2026-12-28 17:00', 3, '2026-12-22 13:40');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (17, 17, 3, 'ONAYLANDI', NULL, '2026-12-22 15:05');
INSERT INTO tahsis (tahsis_id, talep_id, arac_id, filo_sorumlusu_id, tahsis_zamani)
    VALUES (16, 17, 5, 1, '2026-12-22 16:30');

-- Talep 18
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (18, 11, 'Ümraniye', 'Sözleşme görüşmesi', '2026-12-28 10:00', '2026-12-28 15:00', 3, '2026-12-23 09:20');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (18, 18, 5, 'ONAYLANDI', NULL, '2026-12-23 11:00');

-- Talep 19
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (19, 13, 'Maslak', 'İK semineri', '2026-12-29 09:00', '2026-12-29 12:00', 2, '2026-12-23 15:45');

-- Talep 20
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (20, 8, 'Kocaeli', 'Depo yıl sonu sayımı', '2026-12-29 07:00', '2026-12-29 19:00', 8, '2026-12-23 10:10');
INSERT INTO onay (onay_id, talep_id, onaylayan_id, karar, gerekce, karar_zamani)
    VALUES (19, 20, 3, 'ONAYLANDI', NULL, '2026-12-23 14:20');

-- Talep 21
INSERT INTO talep (talep_id, kullanici_id, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani)
    VALUES (21, 9, 'Çatalca', 'Arazi ölçümü', '2026-12-30 08:00', '2026-12-30 17:00', 3, '2026-12-24 09:30');

COMMIT;
