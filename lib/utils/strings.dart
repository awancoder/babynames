import '../providers/language_provider.dart';

class Strings {
  static String getAppTitle(AppLanguage language) {
    return language == AppLanguage.id ? 'Nama Bayi Ku' : 'My Baby Names';
  }

  static String getSubtitle(AppLanguage language) {
    return language == AppLanguage.id
        ? 'Cari nama pilihan untuk buah hati'
        : 'Find the perfect name for your baby';
  }

  static String getSearchHint(AppLanguage language) {
    return language == AppLanguage.id
        ? 'Cari nama atau arti...'
        : 'Search name or meaning...';
  }

  static String getFilterAll(AppLanguage language) {
    return language == AppLanguage.id ? 'Semua' : 'All';
  }

  static String getFilterMale(AppLanguage language) {
    return language == AppLanguage.id ? '♂ Laki-laki' : '♂ Boy';
  }

  static String getFilterFemale(AppLanguage language) {
    return language == AppLanguage.id ? '♀ Perempuan' : '♀ Girl';
  }

  static String getNotFound(AppLanguage language) {
    return language == AppLanguage.id
        ? 'Nama tidak ditemukan'
        : 'Name not found';
  }

  static String getTryOtherKeyword(AppLanguage language) {
    return language == AppLanguage.id
        ? 'Coba kata kunci lain'
        : 'Try other keyword';
  }

  static String getHomeTab(AppLanguage language) {
    return language == AppLanguage.id ? 'Beranda' : 'Home';
  }

  static String getFavoriteTab(AppLanguage language) {
    return language == AppLanguage.id ? 'Favorit' : 'Favorite';
  }

  static String getFavoritesTitle(AppLanguage language) {
    return language == AppLanguage.id ? 'Nama Favorit' : 'Favorite Names';
  }

  static String getSettingsTab(AppLanguage language) {
    return language == AppLanguage.id ? 'Setelan' : 'Settings';
  }

  static String getDetailTitle(AppLanguage language) {
    return language == AppLanguage.id ? 'Detail Nama' : 'Name Details';
  }

  static String getAddToFavorite(AppLanguage language) {
    return language == AppLanguage.id ? 'Tambah ke Favorit' : 'Add to Favorite';
  }

  static String getRemoveFromFavorite(AppLanguage language) {
    return language == AppLanguage.id
        ? 'Hapus dari Favorit'
        : 'Remove from Favorite';
  }

  static String getMeaningTitle(AppLanguage language) {
    return language == AppLanguage.id ? '📖 Arti Nama' : '📖 Name Meaning';
  }

  static String getMeaningText(AppLanguage language) {
    return language == AppLanguage.id ? 'Arti Nama' : 'Name Meaning';
  }

  static String getOriginTitle(AppLanguage language) {
    return language == AppLanguage.id ? '🌍 Asal Nama' : '🌍 Name Origin';
  }

  static String getOriginText(AppLanguage language) {
    return language == AppLanguage.id ? 'Asal Nama' : 'Name Origin';
  }

  static String getOriginLabel(AppLanguage language) {
    return language == AppLanguage.id ? 'Asal: ' : 'Origin: ';
  }

  static String getNoFavorites(AppLanguage language) {
    return language == AppLanguage.id
        ? 'Belum ada nama favorit'
        : 'No favorite names yet';
  }

  static String getAddFavoriteHint(AppLanguage language) {
    return language == AppLanguage.id
        ? 'Tambahkan nama yang Anda sukai\ndari halaman Beranda'
        : 'Add your favorite names\nfrom the Home page';
  }

  static String getClickHeartHint(AppLanguage language) {
    return language == AppLanguage.id
        ? '❤️ Klik hati untuk menyimpan'
        : '❤️ Click heart to save';
  }

  // Swipe strings
  static String getSwipeTitle(AppLanguage language) {
    return language == AppLanguage.id ? 'Swipe Nama' : 'Swipe Names';
  }

  static String getSwipeAllDoneTitle(AppLanguage language) {
    return language == AppLanguage.id ? 'Selesai!' : 'All Done!';
  }

  static String getSwipeAllDoneSubtitle(AppLanguage language) {
    return language == AppLanguage.id
        ? 'Anda sudah melihat semua nama'
        : 'You have seen all names';
  }

  static String getSwipeSkipLabel(AppLanguage language) {
    return language == AppLanguage.id ? 'Lewati' : 'Skip';
  }

  static String getSwipeLoveLabel(AppLanguage language) {
    return language == AppLanguage.id ? 'Suka' : 'Love';
  }

  static String getUndoLabel(AppLanguage language) {
    return language == AppLanguage.id ? 'Batalkan' : 'Undo';
  }

  static String getViewDetailButton(AppLanguage language) {
    return language == AppLanguage.id ? 'Lihat Detail' : 'View Details';
  }

  // Settings strings
  static String getSettingsTitle(AppLanguage language) {
    return language == AppLanguage.id ? 'Pengaturan' : 'Settings';
  }

  static String getLanguageLabel(AppLanguage language) {
    return language == AppLanguage.id ? 'Bahasa' : 'Language';
  }

  static String getThemeLabel(AppLanguage language) {
    return language == AppLanguage.id ? 'Tema' : 'Theme';
  }

  static String getBlueTheme(AppLanguage language) {
    return language == AppLanguage.id ? 'Biru (Blue)' : 'Blue';
  }

  static String getPinkTheme(AppLanguage language) {
    return language == AppLanguage.id ? 'Pink' : 'Pink';
  }

  static String getYellowTheme(AppLanguage language) {
    return language == AppLanguage.id ? 'Kuning (Yellow)' : 'Yellow';
  }

  static String getIndonesian(AppLanguage language) {
    return 'Indonesia 🇮🇩';
  }

  static String getEnglish(AppLanguage language) {
    return 'English 🇬🇧';
  }

  static String getAboutApp(AppLanguage language) {
    return language == AppLanguage.id ? 'Tentang Aplikasi' : 'About App';
  }

  static String getAppVersion(AppLanguage language) {
    return language == AppLanguage.id ? 'Versi: 1.0.0' : 'Version: 1.0.0';
  }

  static String getAppDescription(AppLanguage language) {
    return language == AppLanguage.id
        ? 'Aplikasi untuk membantu calon orang tua menemukan nama bayi yang sempurna dengan makna dan asal yang bermakna.'
        : 'An app to help prospective parents find the perfect baby name with meaningful meanings and origins.';
  }
}
