# Stitch istemleri ve ekran tanım kartları

Sekiz ekran tasarım dili aynı kalsın diye tek projede, iki istemle üretildi. Birinci istem ekranları oluşturdu, ikinci istem çıktıyı veritabanındaki örnek kayıtlarla eşitledi. Görüntüler üzerinde elle düzenleme yapılmadı.

## Birinci istem (tam metin)

> Kurum Aracı Tahsis Sistemi için 8 ayrı masaüstü web ekranı (1280 px) tasarla. Tüm metinler Türkçe. TASARIM DİLİ (hepsinde aynı): sade ve kurumsal, açık gri zemin, beyaz kartlar, lacivert #1D3F63 sol menü, mavi #24609C birincil düğme, okunaklı sans-serif yazı, tarih biçimi GG.AA.YYYY SS:DD. KURAL: yalnızca yazdığım alanları ve düğmeleri göster; istatistik kartı, arama, bildirim, fotoğraf, ek menü veya ek sütun ekleme. MENÜLER: Personel: Taleplerim, Talep Oluştur, Çıkış. Birim Amiri: Talep Onayı, Raporlar, Çıkış. Filo Sorumlusu: Tahsis ve Teslim, İade Al, Raporlar, Tanımlar, Çıkış. EKRANLAR: (E-01 Giriş) menüsüz, ortada kart: E-posta, Şifre, Giriş Yap düğmesi. (E-02 Taleplerim, Personel Emre Aksoy) Yeni Talep düğmesi; tablo: Talep no, Gidilecek yer, Başlangıç, Bitiş, Durum, Karar zamanı, Plaka; satırlar: 17, Gebze, 28.12.2026 08:00, 28.12.2026 17:00, Tahsisli, 22.12.2026 15:05, 34 KYA 105 / 13, Gebze, 08.12.2026 08:00, 08.12.2026 17:00, Tamamlandı, 07.12.2026 10:30, 34 KYA 105; altta seçili talep 17 ayrıntısı: Görev açıklaması Şantiye yıl sonu kontrolü, Yolcu sayısı 3, Onaylayan Selin Kaya, Gerekçe Yok. (E-03 Talep Oluştur, Personel Emre Aksoy) form: Gidilecek yer, Görev açıklaması, Başlangıç zamanı, Bitiş zamanı, Yolcu sayısı (sürücü dahil); salt okunur: Ehliyet bitiş 14.05.2031, Gecikmiş iade Yok; düğmeler Talebi Gönder, Vazgeç. (E-04 Talep Onayı, Birim Amiri Cem Uçar) bekleyen talep: Talep no 19, Personel Kerem Polat, Gidilecek yer Maslak, Görev açıklaması İK semineri, Başlangıç 29.12.2026 09:00, Bitiş 29.12.2026 12:00, Yolcu 2, Oluşturma 23.12.2026 15:45; Gerekçe metin alanı (ret için zorunlu); düğmeler Onayla, Reddet; geçmiş kararlar tablosu: Karar no, Talep no, Personel, Karar, Gerekçe, Karar zamanı; satır 12, 12, Kerem Polat, Reddedildi, Mesafe kısa, toplu taşıma kullanılmalı, 26.11.2026 09:00. (E-05 Tahsis ve Teslim, Filo Sorumlusu Hatice Demirel) 1. tablo onaylı talepler: Talep no, Personel, Birim, Gidilecek yer, Başlangıç, Bitiş, Yolcu; satır 18, Tolga Er, Satış ve İş Geliştirme, Ümraniye, 28.12.2026 10:00, 28.12.2026 15:00, 3; 2. tablo uygun araçlar: Plaka, Araç, Koltuk, Güncel km, Muayene bitiş ve Tahsis Et düğmesi; satırlar 34 KYA 108, Volkswagen Caddy, 5, 29.875, 09.03.2028 / 34 KYA 101, Fiat Egea, 5, 48.844, 14.08.2027 / 34 KYA 104, Ford Transit Custom, 9, 88.480, 19.02.2027; 3. bölüm anahtar teslimi: Tahsis no 16, Plaka 34 KYA 105, Tahsis zamanı 22.12.2026 16:30, Teslim zamanı ve Çıkış km giriş alanları, Teslim Et düğmesi. (E-06 İade Al, Filo Sorumlusu) tablo dışarıdaki araçlar: Tahsis no, Plaka, Personel, Teslim zamanı, Planlanan iade, Çıkış km, Gecikme; satırlar 14, 34 KYA 103, Nazlı Güneş, 22.12.2026 09:00, 23.12.2026 18:00, 37.461, 23 saat gecikti / 15, 34 KYA 104, Zeynep Koç, 24.12.2026 08:00, 24.12.2026 18:00, 88.480, Yok; form: İade zamanı, Dönüş km, İade notu; düğmeler İadeyi Kaydet, Vazgeç. (E-07 Raporlar, Filo Sorumlusu) sekmeler Araç Kullanım, Birim Kota, Geciken İadeler; Dönem seçimi Kasım 2026, düğmeler Getir, Yazdır; tablo: Plaka, Araç, Görev, Toplam km, Ort. km, Geç iade; satırlar 34 KYA 105, Dacia Duster, 3, 706, 235,3, 1 / 34 KYA 101, Fiat Egea, 3, 634, 211,3, 1 / 34 KYA 104, Ford Transit Custom, 2, 360, 180,0, 0 / 34 KYA 102, Fiat Egea, 2, 180, 90,0, 0 / 34 KYA 103, Renault Clio, 1, 46, 46,0, 0; altında aynı km değerlerinin yatay çubuk grafiği. (E-08 Tanımlar, Filo Sorumlusu) sekmeler Araçlar, Kullanıcılar, Birimler; araç tablosu: Araç no, Plaka, Araç, Koltuk, Güncel km, Muayene bitiş, Durum; satırlar 1, 34 KYA 101, Fiat Egea, 5, 48.844, 14.08.2027, Aktif / 6, 34 KYA 106, Renault Megane, 5, 72.880, 11.04.2027, Bakımda; altta aynı alanlarla düzenleme formu ve Kaydet düğmesi.

## İkinci istem: düzeltme (tam metin)

> Mevcut ekranları yerinde düzenle, yeni ekran oluşturma, tasarım dilini ve diğer her şeyi aynen koru. E-01: e-posta örneği ad.soyad@kuzeyyaka.example olsun. E-02: tabloya iki satır ekle: 7, Sakarya, 16.11.2026 07:00, 17.11.2026 19:00, Tamamlandı, 13.11.2026 09:30, 34 KYA 105 / 1, Gebze, 03.11.2026 08:30, 03.11.2026 17:30, Tamamlandı, 02.11.2026 11:40, 34 KYA 105. E-04: geçmiş kararlara satır ekle: 5, 5, Kerem Polat, Onaylandı, Yok, 09.11.2026 16:45. E-05: onaylı taleplere satır ekle: 20, Zeynep Koç, Saha Operasyon, Kocaeli, 29.12.2026 07:00, 29.12.2026 19:00, 8; 18 numaralı satır seçili görünsün; ikinci başlık Uygun Araçlar (Talep no: 18) olsun; araç satırları sırasıyla 34 KYA 108, Volkswagen Caddy, 5, 29.875, 09.03.2028 / 34 KYA 103, Renault Clio, 5, 37.461, 03.05.2027 / 34 KYA 101, Fiat Egea, 5, 48.844, 14.08.2027 / 34 KYA 102, Fiat Egea, 5, 52.216, 14.08.2027 / 34 KYA 104, Ford Transit Custom, 9, 88.480, 19.02.2027; Çıkış km örneği 65.161 olsun. E-06: 14 numaralı satır seçili görünsün, form başlığı İade Kaydı (Tahsis no: 14) olsun. E-07: tabloya ve grafiğe 0 km ile üç araç ekle: 34 KYA 106, Renault Megane, 0, 0, 0,0, 0 / 34 KYA 107, Fiat Doblo, 0, 0, 0,0, 0 / 34 KYA 108, Volkswagen Caddy, 0, 0, 0,0, 0. E-08: tabloyu 8 araca tamamla, araç no sırasıyla: 2, 34 KYA 102, Fiat Egea, 5, 52.216, 14.08.2027, Aktif / 3, 34 KYA 103, Renault Clio, 5, 37.461, 03.05.2027, Aktif / 4, 34 KYA 104, Ford Transit Custom, 9, 88.480, 19.02.2027, Aktif / 5, 34 KYA 105, Dacia Duster, 5, 65.161, 22.10.2027, Aktif / 7, 34 KYA 107, Fiat Doblo, 5, 95.460, 20.12.2026, Aktif / 8, 34 KYA 108, Volkswagen Caddy, 5, 29.875, 09.03.2028, Aktif. E-03 değişmesin.

## Ekran tanım kartları

### E-01 Giriş

- Rol: Tüm roller
- Amaç: Kullanıcıyı tanıyıp rolünün ilk ekranını açmak
- Alanlar: eposta, şifre (sifre_ozeti ile karşılaştırılır)
- Düğmeler ve geçişler: Giriş Yap → E-02, E-04 veya E-05

### E-02 Taleplerim

- Rol: Personel
- Amaç: Taleplerin durumunu ve sonucunu izlemek
- Alanlar: talep_id, gidilecek_yer, baslangic_zamani, bitis_zamani, durum, karar_zamani, plaka; seçilen talep için gorev_aciklamasi, yolcu_sayisi, onaylayan ad_soyad, gerekce
- Düğmeler ve geçişler: Yeni Talep → E-03

### E-03 Talep Oluştur

- Rol: Personel
- Amaç: Araç talebi açmak
- Alanlar: gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi; salt okunur ehliyet_bitis ve gecikmiş iade bilgisi
- Düğmeler ve geçişler: Talebi Gönder → E-02, Vazgeç → E-02

### E-04 Talep Onayı

- Rol: Birim amiri
- Amaç: Birimin bekleyen taleplerini karara bağlamak
- Alanlar: talep_id, ad_soyad, gidilecek_yer, gorev_aciklamasi, baslangic_zamani, bitis_zamani, yolcu_sayisi, olusturma_zamani, gerekce; geçmiş kararlar için onay_id, karar, karar_zamani
- Düğmeler ve geçişler: Onayla, Reddet; menüden E-07

### E-05 Tahsis ve Teslim

- Rol: Filo sorumlusu
- Amaç: Onaylı talebe uygun aracı ayırmak ve anahtarı teslim etmek
- Alanlar: talep_id, ad_soyad, birim_adi, gidilecek_yer, baslangic_zamani, bitis_zamani, yolcu_sayisi; uygun araçlar için plaka, marka_model, koltuk_sayisi, guncel_km, muayene_bitis; teslim için tahsis_id, tahsis_zamani, teslim_zamani, cikis_km
- Düğmeler ve geçişler: Tahsis Et, Teslim Et; menüden E-06, E-07, E-08

### E-06 İade Al

- Rol: Filo sorumlusu
- Amaç: Dönen aracı kaydetmek, gecikeni görmek
- Alanlar: tahsis_id, plaka, ad_soyad, teslim_zamani, bitis_zamani (planlanan iade), cikis_km, iade_zamani, donus_km, iade_notu
- Düğmeler ve geçişler: İadeyi Kaydet, Vazgeç

### E-07 Raporlar

- Rol: Filo sorumlusu, birim amiri
- Amaç: R-01, R-02 ve R-03 raporlarını göstermek; amir yalnızca kendi biriminin R-02 satırını görür
- Alanlar: Dönem seçimi; R-01: plaka, marka_model, görev sayısı, toplam km, ortalama km, geç iade
- Düğmeler ve geçişler: Getir, Yazdır

### E-08 Tanımlar

- Rol: Filo sorumlusu
- Amaç: Araç, kullanıcı ve birim kayıtlarını yönetmek
- Alanlar: Araçlar: arac_id, plaka, marka_model, koltuk_sayisi, guncel_km, muayene_bitis, durum. Kullanıcılar: kullanici_id, birim_id, ad_soyad, eposta, şifre, rol, ehliyet_bitis. Birimler: birim_id, birim_adi, aylik_km_kotasi
- Düğmeler ve geçişler: Kaydet; sekmeler: Araçlar, Kullanıcılar, Birimler
