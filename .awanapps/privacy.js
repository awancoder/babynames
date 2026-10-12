/**
 * ============================================================================
 * .awanapps / privacy.js — Template Kebijakan Privasi (Privacy Policy)
 * ============================================================================
 *
 * Diisi HANYA jika pada `apps.js` field `privacyPolicyUrl` disetel ke `"local"`.
 * Berisi teks Kebijakan Privasi multibahasa (ID & EN).
 *
 * Saat di-merge ke repo awanapps:
 * 1. Simpan isi file ini sebagai `src/lib/privacy/{slug}.js`
 * 2. GANTI blok komentar panduan ini dengan header pendek, contoh:
 *      "{Nama Aplikasi} - Privacy Policy Content / src/lib/privacy/{slug}.js"
 *    Jangan biarkan blok panduan template ini ikut ter-commit ke repo awanapps.
 * 3. Daftarkan di registry `src/lib/privacy/index.js`
 *
 * ----------------------------------------------------------------------------
 * STRUKTUR SECTION & FIELD:
 * ----------------------------------------------------------------------------
 * Setiap bahasa (`en` dan `id`) memiliki:
 * - `lastUpdated` (string) : Tanggal pembaruan kebijakan, ditulis natural sesuai
 *                            bahasanya ("September 9, 2026" / "9 September 2026").
 * - `sections` (array of objects) : Daftar pasal kebijakan dengan properti:
 *     - `title`   (string, WAJIB)   : Judul section (misal: "1. Overview", "1. Gambaran Umum").
 *     - `content` (string, Opsional): Paragraf penjelasan utama.
 *     - `points`  (array, Opsional) : Poin daftar berbutir (bullet list). Cocok untuk daftar permission/data.
 *     - `note`    (string, Opsional): Catatan kaki atau paragraf tambahan setelah bullet points.
 *     - `email`   (string, Opsional): Email dukungan resmi (dirender sebagai link mailto).
 *
 * CATATAN: field `youtube` TIDAK dirender di halaman privacy policy —
 * field itu khusus untuk `how-to-use.js`.
 *
 * Jumlah dan urutan section pada `en` dan `id` harus SAMA (isi saling terjemahan),
 * karena kedua bahasa dikirim bersamaan dan pengguna bisa bertukar bahasa tanpa reload.
 *
 * ----------------------------------------------------------------------------
 * PANDUAN PENTING UNTUK AI & DEVELOPER:
 * ----------------------------------------------------------------------------
 * - AKURASI LEGAL: Sesuaikan section dengan apa yang BENAR-BENAR dilakukan aplikasi saat ini.
 *   Jangan menyalin klaim "100% offline" kalau kode ternyata melakukan request jaringan.
 * - JIKA APLIKASI 100% OFFLINE: Jelaskan bahwa data tidak dikirim ke server mana pun dan hanya
 *   tersimpan di perangkat lokal (SharedPreferences, Room/SQLite, localStorage, IndexedDB, file lokal).
 * - JIKA BROWSER EXTENSION: Cantumkan izin dari `manifest.json` (`storage`, `tabs`, `activeTab`,
 *   `cookies`, `host_permissions`) beserta tujuan masing-masing.
 * - JIKA MOBILE: Cantumkan izin dari `AndroidManifest.xml` / iOS `Info.plist`
 *   (`POST_NOTIFICATIONS`, `FOREGROUND_SERVICE`, `CAMERA`, `ACCESS_FINE_LOCATION`, dll) + alasannya.
 * - JIKA ADA AKUN/LOGIN, BACKEND, ATAU SINKRONISASI: Jelaskan data apa yang dikirim, ke mana,
 *   dan bagaimana pengguna bisa menghapus akun/datanya. Pastikan `is_access_login: true` di `apps.js`.
 * - JIKA ADA ANALYTICS / ADS: Sebutkan pihak ketiganya (Google Analytics, Firebase, AdMob) dan
 *   selaraskan dengan `pricing: "ads"` di `apps.js`. Jika TIDAK ADA, nyatakan secara tegas.
 * - Struktur section di bawah hanya kerangka umum — tambah/kurangi sesuai kebutuhan aplikasi.
 * ============================================================================
 */

export default {
  en: {
    lastUpdated: "October 12, 2026",
    sections: [
      {
        title: "1. Overview",
        content: "My Baby Names (Nama Bayi Ku) is developed by Awan Digitals as a privacy-focused application. We believe your personal data belongs to you. This Privacy Policy explains how your data is handled when you use the app."
      },
      {
        title: "2. Information Collection and Storage",
        content: "The app works entirely offline. It has no account system and does not collect personal information. Everything it stores lives in the app's private storage on your device (a local SQLite database) and is never uploaded to any server.",
        points: [
          "BABY NAME DATABASE — the list of names, meanings, and origins is bundled with the app and saved to the local database on first launch.",
          "FAVORITES — the names you mark as favorites are saved in the same local database so they are still there the next time you open the app.",
          "APP SETTINGS — your theme and language choices are only kept while the app is running; they are not sent anywhere."
        ],
        note: "None of this data is transmitted to Awan Digitals or any third party. Uninstalling the app or clearing its storage permanently removes it."
      },
      {
        title: "3. Device Permissions & Usage",
        content: "The app does not request any device permissions. It does not access your camera, microphone, location, contacts, photos, or files.",
        points: [
          "INTERNET LINKS — the only outside connection is when you tap the link to the Awan Digitals website on the About page. It opens in your device's browser, and the app does not send any of your data when doing so."
        ],
        note: "Because no sensitive permissions are used, there is nothing to grant or revoke in your device settings."
      },
      {
        title: "4. Third-Party Services and Analytics",
        content: "We do not sell, rent, or trade your personal data. The app contains no advertising, analytics, crash-reporting, or tracking SDKs, and it makes no network requests of its own."
      },
      {
        title: "5. Children's Privacy",
        content: "The app is intended for parents and parents-to-be and is not directed at children under the age of 13. It does not collect personal information from anyone, including children."
      },
      {
        title: "6. Changes to This Privacy Policy",
        content: "We may update this Privacy Policy from time to time. Any changes will become effective immediately upon posting to this page with an updated 'Last Updated' date."
      },
      {
        title: "7. Contact Us",
        content: "If you have any questions, feedback, or concerns regarding this Privacy Policy, please contact our support team at:",
        email: "support@awandigitals.com"
      }
    ]
  },
  id: {
    lastUpdated: "12 Oktober 2026",
    sections: [
      {
        title: "1. Gambaran Umum",
        content: "Nama Bayi Ku (My Baby Names) dikembangkan oleh Awan Digitals sebagai aplikasi yang memprioritaskan privasi pengguna. Kami percaya bahwa data pribadi Anda sepenuhnya milik Anda. Kebijakan Privasi ini menjelaskan bagaimana data Anda dikelola saat menggunakan aplikasi."
      },
      {
        title: "2. Pengumpulan dan Penyimpanan Informasi",
        content: "Aplikasi ini berjalan sepenuhnya offline. Tidak ada sistem akun dan aplikasi tidak mengumpulkan informasi pribadi. Semua yang disimpan berada di penyimpanan privat aplikasi di perangkat Anda (database SQLite lokal) dan tidak pernah diunggah ke server mana pun.",
        points: [
          "DATABASE NAMA BAYI — daftar nama, arti, dan asal disertakan bersama aplikasi dan disimpan ke database lokal saat pertama kali dibuka.",
          "FAVORIT — nama yang Anda tandai sebagai favorit disimpan di database lokal yang sama sehingga tetap ada saat aplikasi dibuka kembali.",
          "PENGATURAN APLIKASI — pilihan tema dan bahasa hanya disimpan selama aplikasi berjalan; tidak dikirim ke mana pun."
        ],
        note: "Tidak ada data di atas yang dikirim ke Awan Digitals maupun pihak ketiga. Menghapus aplikasi atau membersihkan penyimpanannya akan menghapus data tersebut secara permanen."
      },
      {
        title: "3. Izin Perangkat dan Penggunaannya",
        content: "Aplikasi tidak meminta izin perangkat apa pun. Aplikasi tidak mengakses kamera, mikrofon, lokasi, kontak, foto, maupun file Anda.",
        points: [
          "TAUTAN INTERNET — satu-satunya koneksi ke luar terjadi saat Anda mengetuk tautan situs Awan Digitals di halaman Tentang Aplikasi. Tautan dibuka di browser perangkat Anda, dan aplikasi tidak mengirimkan data Anda saat itu."
        ],
        note: "Karena tidak ada izin sensitif yang dipakai, tidak ada yang perlu diberikan atau dicabut di pengaturan perangkat Anda."
      },
      {
        title: "4. Layanan Pihak Ketiga & Analitik",
        content: "Kami tidak menjual, menyewakan, atau memperdagangkan data pribadi Anda. Aplikasi tidak memuat SDK iklan, analitik, pelaporan crash, maupun pelacak, dan tidak melakukan permintaan jaringan sendiri."
      },
      {
        title: "5. Privasi Anak",
        content: "Aplikasi ditujukan untuk orang tua dan calon orang tua, bukan untuk anak-anak di bawah usia 13 tahun. Aplikasi tidak mengumpulkan informasi pribadi dari siapa pun, termasuk anak-anak."
      },
      {
        title: "6. Perubahan Kebijakan Privasi",
        content: "Kami dapat memperbarui Kebijakan Privasi ini dari waktu ke waktu. Setiap perubahan akan segera berlaku setelah dipublikasikan pada halaman ini dengan tanggal 'Terakhir Diperbarui' yang disesuaikan."
      },
      {
        title: "7. Hubungi Kami",
        content: "Jika Anda memiliki pertanyaan, masukan, atau kendala mengenai Kebijakan Privasi ini, silakan hubungi tim kami melalui:",
        email: "support@awandigitals.com"
      }
    ]
  }
};
