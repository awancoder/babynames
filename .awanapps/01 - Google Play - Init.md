# Google Play - Nama Bayi Ku Publishing Guide

> ⚠️ Sebelum submit ke Play Console, masih ada 2 hal yang WAJIB diselesaikan:
> 1. **Release keystore** — `android/key.properties` belum ada, jadi build rilis masih ditandatangani debug key. Salin `android/key.properties.example` → `android/key.properties`, buat keystore upload (`C:/Keystores/awandigitals/com.awandigitals.babynames/upload-keystore.jks`), lalu build ulang AAB. AAB bertanda debug akan ditolak Play Console.
> 2. **Privacy Policy URL** — konten sudah ada di `.awanapps/privacy.js`, tapi halaman publiknya baru aktif setelah di-merge ke repo awanapps & di-deploy (skill `awan-apps`).
>
> ✅ Sudah beres: package name `com.awandigitals.babynames`, label launcher "Nama Bayi Ku", R8/shrink aktif + `proguard-rules.pro`, native debug symbols disematkan ke AAB.

---

## 1. Create App

### App name
**Nama Bayi Ku: Nama & Arti** (25/30)

### Package name
**com.awandigitals.babynames** *(sudah diterapkan di `android/app/build.gradle.kts` & `MainActivity.kt`; tidak bisa diubah lagi setelah publish pertama)*

### Default language
**Indonesian (Indonesia) - id-ID**
*(App ini ID-first — nama Nusantara/Islami jadi konten utama, UI default berbahasa Indonesia. English ditambahkan sebagai bahasa tambahan.)*

### App or game
**App**

### Free or paid
**Free** (Aplikasi Gratis — tidak ada mekanisme pembelian/IAP di kode)

### Declarations
- ☑ Developer Program Policies - centang
- ☑ US export laws - centang (accept)

---

## 2. Privacy Policy URL
**https://apps.awandigitals.com/nama-bayi-ku/privacy-policy**
*(Konten sudah ditulis di `.awanapps/privacy.js` (`privacyPolicyUrl: "local"` di `apps.js`): data disimpan lokal, tanpa akun, tanpa unggah ke server. Pastikan URL ini sudah live sebelum submit.)*

---

## 3. App Access (Sign in details)

**No** - tidak ada login, akun, pembayaran, OTP, atau konten terkunci. Semua fitur (cari nama, swipe, favorit, ganti tema/bahasa) dapat langsung diuji reviewer tanpa kondisi khusus.

---

## 4. Ads

**No, my app does not contain ads**
(Tidak ada dependency AdMob atau SDK iklan lain di `pubspec.yaml`.)

---

## 5. Content Rating

### Step 1 - Category
- **Email address:** support@awandigitals.com
- **Category:** Reference, News, or Educational *(atau Utility jika opsi di atas tidak muncul)*
- ☑ I agree to the Terms of Use (IARC) - centang

### Step 2 - Questionnaire (Reference/Utility - All Other App Types)

**Downloaded App**
Does the app contain any ratings-relevant content (sex, violence, language) downloaded as part of the app package?
-> **No**

**User Content Sharing**
Does the app natively allow users to interact or exchange content with other users through voice, text, or sharing images/audio?
-> **No**

**Online Content**
Does the app feature or promote content that isn't part of the initial download, but can be accessed from the app?
-> **No** *(semua data nama sudah di-seed lokal ke SQLite saat instalasi, tidak fetch dari server)*

**Promotion or Sale of Age-Restricted Products or Activities**
Does the app focus on promoting or selling items or activities that are typically age-restricted such as cigarettes, alcohol, firearms, or gambling?
-> **No**

**Miscellaneous**

Does the app share the user's current and precise physical location with other users?
-> **No**

Does the app allow users to purchase digital goods?
-> **No**

Does the app include cash rewards, gift cards, play-to-earn, cryptocurrency rewards, or NFTs?
-> **No**

Is the app a web browser or search engine?
-> **No**

Is the app primarily a news or educational product?
-> **No** *(app referensi/utilitas pencarian nama, bukan produk kurikulum/berita)*

### Step 3 - Summary
**Hasil rating: Everyone / Semua Umur (ESRB E / PEGI 3)**

---

## 6. Target Audience

**What are the target age groups of your app?**
-> ☑ **18 and over**
(Aplikasi ditujukan untuk orang tua/calon orang tua yang mencari nama bayi — bukan aplikasi yang ditargetkan atau didesain untuk digunakan langsung oleh anak-anak.)

**Restrict users that Google has determined to be minors from my app (optional)**
-> **Tidak perlu dicentang**

---

## 7. News App

**No** - Nama Bayi Ku bukan aplikasi berita.

---

## 8. Data Safety

**Does your app collect or share any of the required user data types?**
-> **No**

Penjelasan:
- Seluruh database nama (~2.000+ kurasi + ribuan hasil generate kombinatorial) disimpan lokal di SQLite (Floor) di perangkat pengguna sejak instalasi pertama.
- Favorit disimpan di kolom `is_favorite` pada database SQLite lokal yang sama (tetap ada setelah app di-restart) dan tidak pernah dikirim ke server mana pun.
- Pilihan tema dan bahasa hanya disimpan selama aplikasi berjalan.
- Tidak ada login/akun, tidak ada SDK iklan atau analytics pihak ketiga.
- Satu-satunya akses jaringan adalah `url_launcher` untuk membuka website perusahaan (`https://company.awandigitals.com`, tombol "Company" di halaman Tentang Aplikasi) di browser eksternal — tidak mengirim data pengguna. Aplikasi sendiri tidak memanggil API/internet apa pun.

**Is all of the user data collected by your app encrypted in transit?**
-> **Not applicable**

**Which of the following methods of account creation does your app support?**
-> **My app does not allow users to create an account**

**Can users login to your app with accounts created outside of the app?**
-> **No**

**Do you provide a way for users to request that their data is deleted? (Optional)**
-> **No**
(Semua data, termasuk daftar favorit, tersimpan lokal di perangkat. Pengguna dapat menghapus aplikasinya untuk menghapus seluruh data lokal.)

---

## 9. Government App

**No** - bukan aplikasi pemerintah.

---

## 10. Financial Features

**My app doesn't provide any financial features**
(Aplikasi referensi nama bayi, tidak ada transaksi finansial.)

---

## 11. Advertising ID (Android 13+)

**Does your app use advertising ID?** -> **No**

---

## 12. Sensitive Permissions Declaration

**Tidak ada.** Manifest hasil build release (`merged_manifests/release`) hanya memuat permission internal `com.awandigitals.babynames.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION` (otomatis dari AndroidX, bukan permission sensitif). Tidak ada `INTERNET`, `READ_MEDIA_IMAGES/VIDEO`, `READ_EXTERNAL_STORAGE`, `MANAGE_EXTERNAL_STORAGE`, `AD_ID`, camera, location, dll — sehingga **tidak perlu** mengisi Photo and Video Permissions Declaration maupun form permission lain. Source `<queries>` hanya untuk:
- `PROCESS_TEXT` (bawaan Flutter engine)
- `ACTION_VIEW` dengan scheme `https` (dibutuhkan `url_launcher` untuk membuka link di browser)

Tidak perlu mengisi form Sensitive Permissions / Restricted Permissions.

---

## 13. Health Features

**App features:**
(Nama Bayi Ku adalah aplikasi referensi/parenting untuk mencari nama bayi, BUKAN aplikasi kesehatan. Jangan centang fitur kesehatan apa pun.)

---

## 14. Store Listing - Category

**Parenting** (jika tersedia di kategori Play Console) — alternatif: **Lifestyle**

---

## 15. Store Listing - Tags (max 5)

| Tag | Alasan |
|---|---|
| **Parenting** | Fitur utama: mencari & memilih nama bayi untuk orang tua/calon orang tua. |
| **Family** | Konten dan use-case berpusat pada keluarga. |
| **Reference** | Berfungsi sebagai kamus/referensi arti nama. |

---

## 16. Store Listing - Short & Full Description

Default language **Indonesian (Indonesia)**. Tambahkan **English (US)** sebagai bahasa tambahan.

### Short description (max 80 chars) - Indonesian
```
Cari nama bayi Islami & Nusantara lengkap dengan arti. Offline, tanpa iklan!
```

### Full description (max 4000 chars) - Indonesian
```
Nama Bayi Ku membantu Anda menemukan nama terbaik untuk buah hati tercinta. Ribuan nama bayi laki-laki dan perempuan — mulai dari nama Islami, Arab, hingga nama Nusantara khas Indonesia — lengkap dengan arti yang mudah dipahami, semuanya tersedia offline tanpa perlu koneksi internet.

Kenapa Pilih Nama Bayi Ku?
🔒 100% Offline & Privasi Terjamin: Seluruh database nama tersimpan langsung di HP Anda. Tidak ada akun, tidak ada login, dan tidak ada data pribadi yang dikirim ke server mana pun.
🚫 Bebas Iklan: Cari nama dengan nyaman tanpa gangguan iklan.

FITUR UTAMA
• Cari & Filter Nama - Telusuri ribuan nama bayi laki-laki maupun perempuan lengkap dengan arti, cukup ketik nama atau kata kunci arti yang Anda inginkan.
• Mode Swipe - Geser kartu nama layaknya kartu kilas untuk menjelajahi pilihan nama secara cepat dan menyenangkan, mirip mencari jodoh nama untuk si kecil.
• Simpan Favorit - Tandai nama-nama yang Anda sukai, tetap tersimpan di HP Anda meski aplikasi ditutup, agar mudah dibandingkan sebelum memutuskan.
• Nama Nusantara Kombinasi - Termasuk ribuan variasi nama khas Indonesia (Sri, Tri, Dwi, Eka, dan berbagai akhiran) beserta susunan arti otomatisnya.
• Dwi Bahasa - Gunakan aplikasi dalam Bahasa Indonesia atau English sesuai preferensi Anda.
• Tiga Tema Warna - Pilih tampilan Biru, Pink, atau Kuning sesuai selera.

Temukan nama yang paling bermakna untuk buah hati Anda bersama Nama Bayi Ku!
```

### Short description - English
```
Find Islamic & Indonesian baby names with meanings. Offline, no ads!
```

### Full description - English
```
Nama Bayi Ku (My Baby Names) helps you find the perfect name for your little one. Thousands of boy and girl names — from Islamic, Arabic, to traditional Indonesian (Nusantara) names — each with an easy-to-understand meaning, all available fully offline.

Why Choose Nama Bayi Ku?
🔒 100% Offline & Private: The entire name database is stored right on your phone. No account, no login, and no personal data is ever sent to any server.
🚫 Ad-Free: Browse names comfortably without any ad interruptions.

KEY FEATURES
• Search & Filter Names - Browse thousands of boy and girl names with their meanings, simply search by name or keyword.
• Swipe Mode - Swipe through name cards like flashcards to explore options quickly and playfully.
• Save Favorites - Bookmark the names you like; they stay saved on your phone even after you close the app, so you can compare them before deciding.
• Indonesian Combination Names - Includes thousands of unique Indonesian (Nusantara) name variations with auto-composed meanings.
• Bilingual - Use the app in Indonesian or English, whichever you prefer.
• Three Color Themes - Choose Blue, Pink, or Yellow to match your style.

Find the most meaningful name for your baby with Nama Bayi Ku!
```

---

## 17. Store Listing - Graphics

Pastikan ukuran gambar sesuai sebelum di-upload ke Google Play Console.
- **App Icon:** `512x512` px (PNG/JPEG) — sumber: `assets/icon.png` (latar krem `#FCF4DD`, sudah dipakai untuk launcher icon via `flutter_launcher_icons`). Pastikan file diekspor 512x512 px untuk upload ke Play Console.
- **Feature Graphic:** `1024x500` px (PNG/JPEG)
- **Phone Screenshots:** Minimal 2 gambar (rasio layar HP standar, mis. `1080x1920` px). Rekomendasi 4-5 gambar menampilkan: Beranda (cari & filter), Swipe, Detail nama & arti, Favorit, Setelan (tema/bahasa).
- **Tablet Screenshots:** Opsional, jika ingin mendukung tablet.

---

## 18. Release Notes (1.0.0)

<id>
Selamat datang di rilis pertama Nama Bayi Ku! 👶

Pada versi awal (1.0.0) ini, Anda dapat menikmati:
• Ribuan nama bayi Islami & Nusantara lengkap dengan arti.
• Pencarian & filter nama berdasarkan jenis kelamin.
• Mode Swipe untuk menjelajahi nama secara cepat.
• Simpan nama favorit, tetap tersimpan setelah aplikasi ditutup.
• Dwi bahasa (Indonesia/English) dan tiga pilihan tema warna.
• 100% offline, tanpa iklan.

Terima kasih telah memilih Nama Bayi Ku!
</id>

<en-US>
Welcome to the first release of Nama Bayi Ku! 👶

In this initial version (1.0.0), enjoy:
• Thousands of Islamic & Indonesian baby names with meanings.
• Search & filter names by gender.
• Swipe mode to explore names quickly.
• Save favorite names; they stay saved after you close the app.
• Bilingual support (Indonesian/English) and three color themes.
• 100% offline, ad-free.

Thank you for choosing Nama Bayi Ku!
</en-US>

---

## 19. All files access permission Declaration

**Tidak berlaku (Not applicable).** Aplikasi ini tidak meminta permission `MANAGE_EXTERNAL_STORAGE` atau akses penyimpanan luas lainnya — semua data (database nama) tersimpan di internal app storage yang dikelola otomatis oleh Floor/sqflite, tidak perlu izin file akses khusus dari pengguna. Form ini bisa dilewati saat submit.
