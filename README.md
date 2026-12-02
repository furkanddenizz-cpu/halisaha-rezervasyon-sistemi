# Bench Halısaha – Web Tabanlı Rezervasyon Sistemi

> Web-based football pitch reservation system (React + Node.js + MySQL) – Dokuz Eylül University, Management Information Systems

Telefonla yapılan rezervasyonların yarattığı düzensizliği çözmek için geliştirilmiş, kullanıcıların saha ve saat seçerek online rezervasyon yapabildiği; yöneticinin rezervasyonları ve kullanıcıları panelden yönetebildiği bir web uygulaması.

Dokuz Eylül Üniversitesi Yönetim Bilişim Sistemleri bölümünde *Bilişim Sistemleri Analizi ve Tasarımı* (ekip projesi) ve *YBS Semineri* dersleri kapsamında geliştirilmiştir (2024–2025).

## Özellikler

**Kullanıcı**
- Kayıt olma ve giriş (şifreler bcrypt ile saklanır, oturum JWT ile yönetilir)
- Takvim üzerinden saha, tarih ve saat seçerek rezervasyon oluşturma
- Kendi rezervasyonlarını listeleme ve iptal etme
- Açık / koyu tema

**Yönetici (Admin)**
- Tüm rezervasyonları ve kullanıcıları tablo halinde görme, silme
- Dashboard: rezervasyon ve kullanıcı istatistikleri (çizgi, alan ve pasta grafikleri)

## Kullanılan Teknolojiler

| Katman | Teknoloji |
|---|---|
| Frontend | React 18, Vite, React Router, Tailwind CSS, MUI (Data Grid, Charts), Recharts, Axios |
| Backend | Node.js, Express, JWT, bcryptjs, cookie-parser |
| Veritabanı | MySQL (mysql2) |

## Proje Yapısı

```
backend/   Express API (auth, reservation, admin rotaları)
client/    React + Vite arayüzü
db/        bench.sql – örnek veritabanı (demo verilerle)
```

## API Uç Noktaları

| Yöntem | Yol | Açıklama |
|---|---|---|
| POST | /api/auth/register | Kayıt |
| POST | /api/auth/login | Giriş |
| GET | /api/auth/logout | Çıkış |
| POST | /api/reservations/create | Rezervasyon oluştur |
| GET | /api/reservations/list | Kullanıcının rezervasyonları |
| DELETE | /api/reservations/delete/:id | Rezervasyon iptali |
| GET | /api/admin/dashboard | Dashboard verileri |
| GET | /api/admin/all_reservations | Tüm rezervasyonlar |
| GET | /api/admin/all_users | Tüm kullanıcılar |

## Kurulum

1. MySQL'de `bench` adında bir veritabanı oluşturup `db/bench.sql` dosyasını içe aktarın.
2. Backend:
   ```bash
   cd backend
   cp .env.example .env      # kendi veritabanı bilgilerinizi ve JWT anahtarınızı yazın
   npm install
   npm start
   ```
3. Frontend:
   ```bash
   cd client
   npm install
   npm run dev
   ```

> Not: `db/bench.sql` içindeki kullanıcılar demo verisidir. Uygulamayı denemek için "Kayıt Ol" ekranından yeni bir kullanıcı oluşturabilirsiniz.

## Geliştirici

**Furkan Deniz** – Yönetim Bilişim Sistemleri, Dokuz Eylül Üniversitesi
[LinkedIn](https://www.linkedin.com/in/furkan-deniz-57713322b)
