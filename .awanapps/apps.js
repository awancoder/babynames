/**
 * ============================================================================
 * .awanapps / apps.js — Template Metadata Aplikasi untuk Awan Digitals
 * ============================================================================
 *
 * File ini berisi metadata aplikasi yang nantinya akan ditambahkan ke array
 * `apps.json` di root repositori `awanapps` (https://apps.awandigitals.com).
 *
 * Isi dengan data ASLI dari codebase project ini — jangan mengarang.
 * Setelah selesai, jalankan: `node .awanapps/validate.js`
 *
 * ----------------------------------------------------------------------------
 * PANDUAN PENGISIAN FIELD:
 * ----------------------------------------------------------------------------
 * 1. slug (WAJIB):
 *    - ID unik aplikasi dalam huruf kecil dan tanda strip (kebab-case).
 *    - Digunakan sebagai URL halaman detail: `https://apps.awandigitals.com/{slug}`
 *    - Contoh: "gerak", "coretan", "cookies-list-manager", "awan-pdf"
 *    - Pastikan belum dipakai app lain di `apps.json` repo awanapps.
 *
 * 2. name (WAJIB):
 *    - Objek multibahasa: `{ id: "Nama ID", en: "Nama EN" }`
 *    - Jika nama sama di kedua bahasa, isi nilai yang sama pada `id` dan `en`.
 *
 * 3. category (WAJIB, string tunggal):
 *    - Kategori yang SUDAH punya styling badge warna di `src/app.css` awanapps:
 *      - "Utilities"
 *      - "Productivity"
 *      - "Developer Tool"
 *      - "Health"
 *      - "Accounting"
 *      - "Media Social"
 *      - "Marketing & Sales"
 *      - "Finance"
 *      - "Game"
 *      - "Design"
 *    - Kategori yang SUDAH DIPAKAI di katalog tapi BELUM punya badge warna
 *      (badge tetap tampil dengan warna netral — tidak error):
 *      - "Health & Fitness"
 *      - "Video Editor"
 *      - "Tools"
 *      - "Education"
 *      - "Travel & Local"
 *    - Boleh memakai kategori baru di luar daftar ini, tapi saat merge
 *      tambahkan class `.badge-cat-{kategori-kebab-case}` di `src/app.css`
 *      agar badge tidak tampil netral.
 *
 * 4. label (WAJIB, array string):
 *    - Platform aplikasi. Nilai standar (semuanya sudah punya badge warna):
 *      - "Web App"
 *      - "Desktop"
 *      - "Mobile"
 *      - "Extension"
 *      - "Game"
 *    - Boleh lebih dari 1 nilai, misal: ["Extension", "Web App"]
 *    - Label baru perlu class `.badge-val-{label-kebab-case}` di `src/app.css`.
 *
 * 5. description (WAJIB):
 *    - Paragraf lengkap yang menjelaskan fungsi, fitur utama, dan keunggulan aplikasi.
 *    - Objek multibahasa: `{ id: "...", en: "..." }`
 *    - Tulis berdasarkan fitur yang BENAR-BENAR ada di codebase.
 *
 * 6. shortDescription (WAJIB):
 *    - Ringkasan singkat (1 kalimat padat) untuk card listing di halaman utama.
 *    - Objek multibahasa: `{ id: "...", en: "..." }`
 *
 * 7. icon (WAJIB, boleh null):
 *    - Rekomendasi: path lokal di repo awanapps `/assets/logo/{slug}.png`
 *      (nama file mengikuti slug agar mudah dilacak).
 *    - Standar asset: PNG transparan, rasio 1:1 (rekomendasi 512x512 px),
 *      nantinya disalin ke `public/assets/logo/{slug}.png` di repo awanapps.
 *    - Boleh juga URL absolut `https://...` (misal favicon dari domain app sendiri).
 *    - Jika diisi `null` (atau gambar gagal dimuat), UI otomatis menampilkan
 *      kotak fallback berisi huruf inisial nama aplikasi — halaman tetap normal.
 *
 * 8. image (Opsional):
 *    - URL gambar banner / preview / screenshot (rasio 2:1 atau 16:9).
 *    - Dipakai sebagai `og:image` & `twitter:image` di halaman detail.
 *      Jika kosong, otomatis fallback ke `icon`.
 *    - Isi `null` atau hilangkan field-nya jika belum ada. JANGAN kirim
 *      URL placeholder (placehold.co) ke produksi.
 *
 * 9. Link Distribusi & Toko Aplikasi (Opsional, isi null / hilangkan jika tidak ada):
 *    - website        : URL landing page / live web app (misal: "https://nama-app.awandigitals.com")
 *    - googlePlay     : URL listing Google Play Store
 *    - appStore       : URL listing Apple App Store
 *    - download       : URL download installer langsung / GitHub Releases (desktop/APK)
 *    - chromeWebStore : URL listing Chrome Web Store (extension)
 *    - mozillaAddOn   : URL listing Firefox Add-ons (extension)
 *    - Semua URL harus diawali `https://`. Kartu "Unduh & Akses" di halaman
 *      detail hanya muncul kalau minimal salah satu dari link di atas terisi.
 *
 * 10. Link Komunitas (Opsional, isi null / hilangkan jika tidak ada):
 *     - facebookGroup   : URL grup Facebook komunitas
 *     - telegramChannel : URL channel Telegram resmi
 *     - telegramGroup   : URL grup diskusi Telegram
 *     - Section "Komunitas" hanya muncul kalau minimal salah satu terisi.
 *
 * 11. pricing (Opsional, string, default: "free"):
 *     - "free" (default) : Gratis — tidak perlu ditulis jika aplikasi gratis.
 *     - "ads"            : Berisi Iklan (tulis `"pricing": "ads"`).
 *     - "paid"           : Berbayar (tulis `"pricing": "paid"`).
 *
 * 12. is_access_login (Opsional, boolean, default: false):
 *     - Tulis `"is_access_login": true` HANYA jika aplikasi memerlukan akun/login.
 *     - Jika tanpa login, field ini tidak perlu ditulis (otomatis "Tanpa Login").
 *
 * 13. releaseDate (Opsional, boleh null):
 *     - Tanggal rilis versi publik, format "YYYY-MM-DD" (contoh: "2026-09-09").
 *     - Ambil dari tanggal rilis store / tag rilis git, bukan tanggal karangan.
 *
 * 14. privacyPolicyUrl (Opsional, default null):
 *     - "local"       : Konten dibaca dari `src/lib/privacy/{slug}.js` di repo awanapps
 *                       (isi file `.awanapps/privacy.js` ini).
 *     - "https://..." : Tombol membuka tautan kebijakan eksternal di tab baru.
 *     - null / tidak ditulis : Halaman `/{slug}/privacy-policy` tetap ada tapi
 *                       memakai teks kebijakan generik Awan Digitals.
 *
 * 15. howToUseUrl (Opsional, default null):
 *     - "local"       : Konten dibaca dari `src/lib/how-to-use/{slug}.js` di repo awanapps
 *                       (isi file `.awanapps/how-to-use.js` ini).
 *     - "https://..." : Tombol membuka tautan panduan eksternal di tab baru.
 *     - null / tidak ditulis : Kartu panduan tidak ditampilkan, halaman
 *                       `/{slug}/how-to-use` mengembalikan 404 dan tidak masuk sitemap.
 *     - Sebagian besar app di katalog TIDAK memakai field ini — isi "local"
 *       hanya kalau memang menulis panduan di `.awanapps/how-to-use.js`.
 * ============================================================================
 */

export default [
  {
    "slug": "nama-bayi-ku",
    "name": {
      "id": "Nama Bayi Ku",
      "en": "My Baby Names"
    },
    "category": "Utilities",
    "label": [
      "Mobile"
    ],
    "description": {
      "id": "Nama Bayi Ku membantu calon orang tua menemukan nama terbaik untuk buah hati. Aplikasi ini memuat ribuan nama bayi laki-laki dan perempuan — dari nama Islami dan Arab, nama internasional, hingga nama Nusantara khas Indonesia — lengkap dengan arti dan asal nama dalam Bahasa Indonesia dan English. Telusuri dengan pencarian dan filter jenis kelamin, jelajahi cepat lewat mode Swipe ala kartu, lalu simpan nama yang disukai ke Favorit. Setiap nama ditampilkan sekali dengan gabungan asal dan arti dari berbagai bahasa, dan nama berprefiks seperti Sri, Tri, Dwi, Eka, Catur, Panca, Sapta, dan Asta dijelaskan per katanya. Tersedia tiga tema warna (Biru, Pink, Kuning). Seluruh database tersimpan di perangkat sehingga aplikasi berjalan 100% offline, tanpa akun, dan tanpa iklan.",
      "en": "My Baby Names helps parents-to-be find the perfect name for their little one. It includes thousands of boy and girl names — Islamic and Arabic names, international names, and traditional Indonesian (Nusantara) names — each with its meaning and origin in Indonesian and English. Search and filter by gender, explore quickly with the card-style Swipe mode, and save the names you like to Favorites. Each name appears once with its origins and meanings from different languages combined, and prefixed names such as Sri, Tri, Dwi, Eka, Catur, Panca, Sapta, and Asta are explained word by word. Three color themes are available (Blue, Pink, Yellow). The whole database is stored on your device, so the app works 100% offline, with no account and no ads."
    },
    "shortDescription": {
      "id": "Cari, swipe, dan simpan nama bayi Islami, internasional, dan Nusantara lengkap dengan arti — offline dan tanpa iklan.",
      "en": "Search, swipe, and save Islamic, international, and Indonesian baby names with meanings — offline and ad-free."
    },
    "icon": "/assets/logo/nama-bayi-ku.png",
    "image": null,
    "website": null,
    "googlePlay": null,
    "appStore": null,
    "download": null,
    "mozillaAddOn": null,
    "chromeWebStore": null,
    "facebookGroup": null,
    "telegramChannel": null,
    "telegramGroup": null,
    "releaseDate": "2026-10-12",
    "privacyPolicyUrl": "local",
    "howToUseUrl": null
  }
];
