# 🛡️ GoodbyeDPI Turkey - Safe Edition

[![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-blue?style=for-the-badge&logo=windows)](https://github.com/)
[![License](https://img.shields.io/badge/License-Apache%202.0-green?style=for-the-badge)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Working%20%26%20Tested-brightgreen?style=for-the-badge)](https://github.com/)

**GoodbyeDPI Turkey Safe**, Türkiye'de uygulanan internet erişim engellerini aşarken; oyunlarda (MSP, Valorant, CS2 vb.), bankacılık uygulamalarında ve günlük internet sitelerinde yaşanan **bağlantı kopmalarını, ping artışını ve oturum açma hatalarını tamamen çözen** özel yapılandırılmış bir çözümdür.

---

## ❓ Klasik "GoodbyeDPI Turkey" Paketlerindeki Sorun Neydi?

Türkiye'de yaygın olarak paylaşılan standart GoodbyeDPI scriptleri (`turkey_dnsredir.cmd` vb.) genellikle şu iki büyük hatayı barındırır:

1. **Bütün İnternet Trafiğini Manipüle Etmek (Blacklist Olmaması):**  
   GoodbyeDPI genel modda çalıştığında bilgisayardan çıkan **tüm** HTTP/HTTPS paketlerini parçalar (`-5`, `-e 2`). Oyun sunucularının güvenlik duvarları (CloudFront, Akamai, Cloudflare WAF), hile korumaları (Vanguard, EAC) veya bankacılık sistemleri bu parçalanmış paketleri anomali olarak görür ve **bağlantıyı derhal keser**.
2. **Yandex DNS (Rusya - 77.88.8.8) Dayatması:**  
   Standart scriptler DNS sorgularını Rusya Yandex sunucularına zorlar. Bu durum:
   - Tüm oyun ve CDN trafiğinin Türkiye yerine Rusya/Doğu Avrupa sunucularına yönlenmesine ve pingin fırlamasına,
   - Mobil veri / iPhone Hotspot üzerinden bağlanan kullanıcılarda **çalışmayan IPv6 adresleri dönmesine** ve sitelerin/oyunların sonsuz yükleme ekranında kalmasına yol açar.

---

## ⚡ Safe Edition Nasıl Çözüyor?

* 🎯 **Özel Blacklist Modu:** GoodbyeDPI **yalnızca** `blacklist.txt` içerisindeki yasaklı platformların paketlerini parçalar. Oyunlarınız, Steam, bankalarınız ve diğer tüm internetiniz **%100 orijinal, gecikmesiz ve el değmemiş** kalır.
* 🌐 **Quad9 Güvenli DNS (Port 9953):** Türk Telekom / Superonline / Vodafone tarafından uygulanan standart Port 53 DNS engeli, **Quad9'un özel 9953 portu** ile aşılır. Yandex gibi trafiği Rusya'ya yönlendirmez; Türkiye/Avrupa sunucuları üzerinden en düşük gecikmeyle çalışır.
* 📱 **Hotspot / Mobil Veri IPv6 Düzeltmesi:** Telefon internetiyle bağlanan bilgisayarlarda yaşanan IPv6 zaman aşımı kilitlenmeleri kurulum esnasında otomatik olarak engellenir.
* 🔄 **Discord & Roblox Otomatik Önbellek Temizliği:** Eski bozuk DNS veya GPU verilerinden kalan kilitlenmeleri ve siyah ekran hatalarını önlemek için Discord ve Roblox önbellekleri kurulumda otomatik olarak temizlenir.
* 🛑 **Çakışan Servis / WARP Kapatma:** Arka planda çalışan ve paket filtrelerini bozan Cloudflare WARP (`warp-svc`) gibi çakışan servisler otomatik durdurulur.
* 🚀 **Tek Tıkla Arka Plan Hizmeti:** Bilgisayar her açıldığında arka planda sessizce başlar. Konsol penceresi açık kalmaz.

---

## 📋 Blacklist Kapsamındaki Platformlar

Aşağıdaki platformlar `blacklist.txt` içerisinde tanımlanmış olup sorunsuz açılır:

* 🎮 **Oyun & İletişim:** Discord (Masaüstü ve Web), Roblox
* 📖 **Haber & Edebiyat:** Wattpad, Deutsche Welle (DW Türkçe)
* 🔒 **Sosyal & Abonelik:** OnlyFans, Fansly
* 💻 **Dosya & Bilgi:** Pastebin, WikiLeaks, 4shared
* 🧲 **Torrent Dizinleri:** The Pirate Bay, 1337x, RARBG (yansımaları), Limetorrents
* 🔞 **Yetişkin İçerik:** Pornhub, Xvideos, Xnxx, RedTube, YouPorn, Brazzers, Bangbros, Reality Kings, Anabolic Video, Shane's World

*(İsteğe bağlı olarak `blacklist.txt` dosyasını Not Defteri ile açıp dilediğiniz ek alan adını ekleyebilirsiniz.)*

---

## 🚫 Standart GoodbyeDPI'ın Bozduğu (Bu Sürümün Çözdüğü) Servisler

Standart GoodbyeDPI açıkken aşağıdaki servislerde hata alıyorsanız, **GameSafe** sürümü bu hataların tamamını çözer:

### 🎮 Oyunlar ve Başlatıcılar
* **MovieStarPlanet 1 & 2, BlockStarPlanet:** *"Ups! Oyuna bağlanırken bir hata oluştu. Bizim hatamız, senin değil!"* login hatası.
* **Riot Games (Valorant, LoL):** Vanguard çakışması kaynaklı **VAN 1067, VAN 84, VAN 6** bağlantı hataları.
* **FiveM (GTA V):** *"Failed to handshake with server"* ve sunucu listesi çekememe hatası.
* **Epic Games Launcher:** Mağaza açılmama ve **AS-3** ağ hatası.
* **Steam / CS2:** Topluluk pencerelerinin siyah kalması, *"VAC oturumunuzu doğrulayamadı"* uyarısı.
* **EA App (FC 25, Apex Legends):** Çevrimdışı moda düşme ve lobiye girememe.
* **Genshin Impact & Honkai Star Rail:** HoYoverse **Error 4201 / 4206** ağ hatası.
* **Transformice & Growtopia:** Sunucu bağlantı zaman aşımı.
* **Minecraft Türk Sunucuları (SonOyuncu, Craftrise):** Cloudflare doğrulama hatası.

### 🏦 Bankacılık ve e-Devlet
* **Akbank, Garanti BBVA, İş Bankası, Enpara, Papara:** Bot koruması kaynaklı **403 Forbidden** veya açılmama sorunları.
* **e-Devlet, ÖSYM, EBA:** Güvenlik duvarı nedeniyle oturumun kilitlenmesi.

### 📺 Yayın ve Medya
* **Netflix, Disney+, Prime Video:** Yandex DNS kaynaklı *"VPN/Proxy Tespit Edildi"* uyarısı.
* **Twitch:** Canlı yayınların **Hata Kodu 2000** vermesi veya sürekli donması.
* **Discord Masaüstü Uygulaması:** DNS zehirlenmesi kaynaklı **Siyah Ekran** sorunu.

---

## 📥 Kurulum (1 Adım)

1. Bu depoyu indirin (veya [Releases](https://github.com/) sayfasından son ZIP dosyasını indirin ve bir klasöre çıkartın).
2. Klasör içindeki **`otomatik_servis_kur.cmd`** dosyasına çift tıklayın (Yönetici izni gelirse *Evet* deyin).
3. Ekranda **`KURULUM BAŞARIYLA TAMAMLANDI!`** yazısını gördüğünüzde işlem tamamdır!

> 💡 Dosyalar kalıcı olarak `C:\GoodbyeDPI` konumuna yerleştirilir; böylece indirdiğiniz klasörü daha sonra silseniz bile arka plan hizmeti çalışmaya devam eder.

---

## 🗑️ Kaldırma

GoodbyeDPI servisini tamamen kaldırmak ve tüm ağ ayarlarınızı orijinal fabrika varsayılanına döndürmek için:
* Klasördeki **`servis_kaldir.cmd`** dosyasına çift tıklamanız yeterlidir.

---

## 📜 Teşekkür & Lisans

* [ValdikSS](https://github.com/ValdikSS/GoodbyeDPI) - GoodbyeDPI projesinin geliştiricisi.
* [cagritaskn](https://github.com/cagritaskn/GoodbyeDPI-Turkey) - GoodbyeDPI Turkey projesinin geliştiricisi.
* [Quad9](https://www.quad9.net/) - Bağımsız ve gizlilik odaklı DNS altyapısı.
