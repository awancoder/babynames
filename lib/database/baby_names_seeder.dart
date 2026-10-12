import 'dart:convert';
import 'package:flutter/services.dart';
import 'baby_name_entity.dart';

/// Seeder nama bayi.
///
/// Sumber data: assets/data/baby_names.json
///   - Setiap nama didefinisikan SATU KALI dengan arti + daftar origins.
///   - Origins bisa berupa array negara, atau referensi grup "@namaGrup".
///   - Nama yang sama (name+gender) digabung jadi satu baris; asal dan arti
///     dari berbagai negara/bahasa digabung.
///
/// Setelah data JSON, seeder menambah nama kombinatorial Nusantara
/// (akar + sufiks) yang terlalu banyak untuk disimpan di JSON.
class BabyNamesSeeder {
  static Future<List<BabyNameEntity>> getSeedData() async {
    // Satu baris per nama (+ gender). Asal & arti dari berbagai bahasa/negara
    // digabung ke baris yang sama; key = [nameKey] juga dipakai sebagai id.
    final merged = <String, _MergedName>{};

    void addOne(
      String name,
      String gender,
      String mi,
      String me,
      String origin,
    ) {
      final acc = merged.putIfAbsent(
        nameKey(name, gender),
        () => _MergedName(name.trim(), gender),
      );
      acc.origins.add(origin);
      acc.meanings.add(mi);
      acc.meaningsEn.add(me);
    }

    // ── 1. Load data curated dari JSON ────────────────────────────────────
    final jsonStr = await rootBundle.loadString('assets/data/baby_names.json');
    final data = json.decode(jsonStr) as Map<String, dynamic>;

    // Resolve grup, misal "@allMuslim" → list negara
    final groups = (data['groups'] as Map<String, dynamic>).map(
      (k, v) => MapEntry(k, List<String>.from(v as List)),
    );

    List<String> resolveOrigins(dynamic raw) {
      if (raw is String) {
        // "@groupName"
        if (raw.startsWith('@')) return groups[raw.substring(1)] ?? [];
        return [raw];
      }
      if (raw is List) {
        final out = <String>[];
        for (final item in raw) {
          if (item is String && item.startsWith('@')) {
            out.addAll(groups[item.substring(1)] ?? []);
          } else if (item is String) {
            out.add(item);
          }
        }
        return out;
      }
      return [];
    }

    for (final entry in data['names'] as List) {
      final name = entry['name'] as String;
      final gender = entry['gender'] as String;
      final mi = entry['meaning'] as String;
      final me = entry['meaning_en'] as String;
      final origins = resolveOrigins(entry['origins']);
      for (final origin in origins) {
        addOne(name, gender, mi, me, origin);
      }
    }

    // ── 2. Nama kombinatorial Nusantara ───────────────────────────────────
    // Menghasilkan ribuan variasi nama Indonesia dari akar + sufiks.
    // Arti dibentuk otomatis dari komponen penyusunnya.

    const rootMeaningM = {
      'Adi': 'utama, pertama', 'Agung': 'besar, agung', 'Ahmad': 'terpuji',
      'Akbar': 'terbesar', 'Alif': 'pertama, pemimpin', 'Amir': 'pemimpin',
      'Andri': 'pemberani', 'Anto': 'tak ternilai', 'Aris': 'terbaik',
      'Bayu': 'angin, semilir',
      'Bima': 'gagah, perkasa',
      'Budi': 'berbudi luhur',
      'Cahyo': 'cahaya', 'Catur': 'empat', 'Danang': 'pemuda tampan',
      'Dian': 'cahaya lilin', 'Dimas': 'pemuda', 'Eko': 'pertama',
      'Fajar': 'cahaya pagi', 'Fauzan': 'beruntung', 'Galih': 'inti hati',
      'Hadi': 'petunjuk', 'Hafiz': 'penjaga', 'Hari': 'singa',
      'Iqbal': 'kemakmuran', 'Irfan': 'pengetahuan', 'Joko': 'pemuda',
      'Kurnia': 'karunia', 'Lukman': 'bijaksana', 'Mahmud': 'terpuji',
      'Mukti': 'kemerdekaan', 'Nanda': 'kebahagiaan', 'Nugraha': 'anugerah',
      'Pandu': 'pemimpin', 'Putra': 'anak laki-laki', 'Qamar': 'bulan',
      'Reza': 'ridha', 'Rian': 'raja muda', 'Rizal': 'cerdas',
      'Rizky': 'rezeki', 'Sandi': 'tanda', 'Satria': 'ksatria',
      'Taufik': 'petunjuk', 'Teguh': 'kuat teguh', 'Tio': 'karunia Tuhan',
      'Wahyu': 'wahyu ilahi', 'Wibowo': 'berwibawa', 'Yoga': 'penyatuan jiwa',
      'Yudha': 'pejuang', 'Yusuf': 'bertambah mulia', 'Zaki': 'cerdas suci',
      // Tambahan root
      'Arif': 'bijaksana', 'Aziz': 'mulia', 'Bagas': 'sehat kuat',
      'Chandra': 'bulan', 'Darma': 'kebaikan', 'Endra': 'raja',
      'Fajri': 'fajar', 'Guntur': 'petir', 'Hendra': 'raja kaya',
      'Indra': 'raja dewa', 'Jaya': 'kemenangan', 'Krisna': 'hitam pesona',
      'Lingga': 'simbol kuat',
      'Mahesa': 'kerbau kuat',
      'Nusantara': 'kepulauan',
      'Panji': 'bendera', 'Raksa': 'pelindung', 'Surya': 'matahari',
      'Tirta': 'air suci', 'Udara': 'udara bebas', 'Vino': 'pemuda',
      'Wisnu': 'pemelihara', 'Yuga': 'zaman', 'Zafar': 'menang',
    };
    const rootMeaningF = {
      'Anggi': 'cantik, elok', 'Anita': 'kasih sayang', 'Ayu': 'cantik',
      'Citra': 'gambaran indah', 'Dewi': 'dewi cantik', 'Dian': 'cahaya',
      'Dinda': 'adik, sayang', 'Eka': 'satu, tunggal', 'Fitri': 'suci',
      'Gita': 'lagu merdu', 'Hani': 'bahagia', 'Ika': 'tunggal',
      'Indri': 'bunga', 'Jihan': 'dunia', 'Kartika': 'bintang',
      'Lina': 'lembut', 'Maya': 'ilusi indah', 'Nadia': 'harapan',
      'Nina': 'bersih suci', 'Putri': 'putri bangsawan', 'Rini': 'gembira',
      'Sari': 'intisari bunga', 'Sinta': 'cinta kasih', 'Tika': 'muda belia',
      'Vera': 'kebenaran', 'Widya': 'pengetahuan', 'Yanti': 'kecantikan',
      'Zahra': 'bunga mekar', 'Bunga': 'bunga indah',
      // Tambahan root
      'Andini': 'gadis muda', 'Bella': 'cantik', 'Chika': 'cinta kasih',
      'Dira': 'terang', 'Elsa': 'mulia', 'Fara': 'gembira',
      'Gilang': 'bersinar', 'Hana': 'bahagia', 'Isna': 'cantik',
      'Juwita': 'jelita', 'Kania': 'cantik mulia', 'Layla': 'malam indah',
      'Mira': 'pemimpin', 'Nova': 'baru', 'Orlin': 'emas',
      'Prima': 'pertama', 'Qori': 'pembaca quran', 'Ratna': 'permata',
      'Shinta': 'cinta', 'Tiara': 'mahkota',
    };
    const suffMeaningM = {
      'nto': 'manusia',
      'wan': 'berbudi',
      'ono': 'yang ada',
      'man': 'bijaksana',
      'adi': 'utama',
      'aji': 'mulia',
      'udi': 'ilmu',
      'iko': 'kecil',
      'uno': 'satu',
      'ato': 'datang',
      'dra': 'kuat',
      'ana': 'hidup',
      'ari': 'matahari',
      'ika': 'bersinar',
      'aya': 'cahaya',
      'endra': 'raja',
      'anto': 'manusia',
      'anda': 'yang ada',
      'arta': 'kekayaan',
      'arsa': 'kebahagiaan',
      'arno': 'bercahaya',
    };
    const suffMeaningF = {
      'wati': 'wanita berbudi',
      'sari': 'intisari',
      'dewi': 'dewi cantik',
      'ningsih': 'kebahagiaan',
      'astuti': 'setia tulus',
      'ningrum': 'kemuliaan',
      'lestari': 'abadi lestari',
      'rahayu': 'selamat',
      'indah': 'indah cantik',
      'suci': 'murni suci',
      'ayu': 'cantik',
      'tika': 'muda belia',
    };
    // prefix → arti prefix (kosong = tanpa prefix)
    const prefixes = <String, String>{
      '': '',
      'Sri ': 'Sri (kemuliaan)',
      'Tri ': 'Tri (tiga)',
      'Dwi ': 'Dwi (dua)',
      'Eka ': 'Eka (satu)',
      'Catur ': 'Catur (empat)',
      'Panca ': 'Panca (lima)',
      'Sapta ': 'Sapta (tujuh)',
      'Asta ': 'Asta (delapan)',
    };

    // Padanan bahasa Inggris untuk frasa arti di atas (kunci = frasa Indonesia).
    const enWords = <String, String>{
      'Asta (delapan)': 'Asta (eight)',
      'Catur (empat)': 'Catur (four)',
      'Dwi (dua)': 'Dwi (two)',
      'Eka (satu)': 'Eka (one)',
      'Panca (lima)': 'Panca (five)',
      'Sapta (tujuh)': 'Sapta (seven)',
      'Sri (kemuliaan)': 'Sri (glory)',
      'Tri (tiga)': 'Tri (three)',
      'abadi lestari': 'eternal and enduring',
      'adik, sayang': 'dear little one',
      'air suci': 'holy water',
      'anak laki-laki': 'son',
      'angin, semilir': 'gentle breeze',
      'anugerah': 'blessing',
      'bahagia': 'happy',
      'baru': 'new',
      'bendera': 'banner',
      'berbudi': 'virtuous',
      'berbudi luhur': 'of noble character',
      'bercahaya': 'radiant',
      'bersih suci': 'pure and clean',
      'bersinar': 'shining',
      'bertambah mulia': 'growing in honor',
      'beruntung': 'fortunate',
      'berwibawa': 'dignified',
      'besar, agung': 'great and majestic',
      'bijaksana': 'wise',
      'bintang': 'star',
      'bulan': 'moon',
      'bunga': 'flower',
      'bunga indah': 'beautiful flower',
      'bunga mekar': 'blooming flower',
      'cahaya': 'light',
      'cahaya lilin': 'candlelight',
      'cahaya pagi': 'morning light',
      'cantik': 'beautiful',
      'cantik mulia': 'beautiful and noble',
      'cantik, elok': 'beautiful and graceful',
      'cerdas': 'intelligent',
      'cerdas suci': 'pure and intelligent',
      'cinta': 'love',
      'cinta kasih': 'loving affection',
      'datang': 'arriving',
      'dewi cantik': 'beautiful goddess',
      'dunia': 'world',
      'emas': 'gold',
      'empat': 'four',
      'fajar': 'dawn',
      'gadis muda': 'young maiden',
      'gagah, perkasa': 'valiant and mighty',
      'gambaran indah': 'beautiful image',
      'gembira': 'joyful',
      'harapan': 'hope',
      'hidup': 'alive',
      'hitam pesona': 'dark and enchanting',
      'ilmu': 'knowledge',
      'ilusi indah': 'beautiful illusion',
      'indah cantik': 'lovely and beautiful',
      'inti hati': 'essence of the heart',
      'intisari': 'essence',
      'intisari bunga': 'essence of flowers',
      'jelita': 'lovely',
      'karunia': 'gift',
      'karunia Tuhan': 'gift from God',
      'kasih sayang': 'affection',
      'kebahagiaan': 'happiness',
      'kebaikan': 'goodness',
      'kebenaran': 'truth',
      'kecantikan': 'beauty',
      'kecil': 'little',
      'kekayaan': 'wealth',
      'kemakmuran': 'prosperity',
      'kemenangan': 'victory',
      'kemerdekaan': 'freedom',
      'kemuliaan': 'glory',
      'kepulauan': 'archipelago',
      'kerbau kuat': 'strong buffalo',
      'ksatria': 'knight',
      'kuat': 'strong',
      'kuat teguh': 'strong and steadfast',
      'lagu merdu': 'melodious song',
      'lembut': 'gentle',
      'mahkota': 'crown',
      'malam indah': 'beautiful night',
      'manusia': 'human',
      'matahari': 'sun',
      'menang': 'victorious',
      'muda belia': 'young and fresh',
      'mulia': 'noble',
      'murni suci': 'pure and holy',
      'pejuang': 'warrior',
      'pelindung': 'protector',
      'pembaca quran': 'reciter of the Quran',
      'pemberani': 'brave one',
      'pemelihara': 'preserver',
      'pemimpin': 'leader',
      'pemuda': 'young man',
      'pemuda tampan': 'handsome young man',
      'pengetahuan': 'knowledge',
      'penjaga': 'guardian',
      'penyatuan jiwa': 'union of the soul',
      'permata': 'gem',
      'pertama': 'first',
      'pertama, pemimpin': 'first and a leader',
      'petir': 'thunder',
      'petunjuk': 'guidance',
      'putri bangsawan': 'noble princess',
      'raja': 'king',
      'raja dewa': 'king of the gods',
      'raja kaya': 'wealthy king',
      'raja muda': 'young king',
      'rezeki': 'fortune',
      'ridha': 'contentment',
      'satu': 'one',
      'satu, tunggal': 'one and only',
      'sehat kuat': 'healthy and strong',
      'selamat': 'safe and blessed',
      'setia tulus': 'loyal and sincere',
      'simbol kuat': 'symbol of strength',
      'singa': 'lion',
      'suci': 'pure',
      'tak ternilai': 'priceless',
      'tanda': 'sign',
      'terang': 'bright',
      'terbaik': 'the best',
      'terbesar': 'the greatest',
      'terpuji': 'praiseworthy',
      'tunggal': 'unique',
      'udara bebas': 'free air',
      'utama': 'principal',
      'utama, pertama': 'principal and first',
      'wahyu ilahi': 'divine revelation',
      'wanita berbudi': 'virtuous woman',
      'yang ada': 'existing',
      'zaman': 'era',
    };
    String en(String id) => enWords[id] ?? id;

    for (final pe in prefixes.entries) {
      final prefix = pe.key;
      final pm = pe.value;
      for (final re in rootMeaningM.entries) {
        for (final se in suffMeaningM.entries) {
          final name = '$prefix${re.key}${se.key}';
          // Nama berprefiks: jelaskan tiap kata ("Panca" dan "Budianto").
          final base = '${re.key}${se.key}';
          final mi = pm.isEmpty
              ? 'Yang ${re.value} dan ${se.value}'
              : '$pm. $base: yang ${re.value} dan ${se.value}';
          final me = pm.isEmpty
              ? 'One who is ${en(re.value)} and ${en(se.value)}'
              : '${en(pm)}. $base: one who is ${en(re.value)} and ${en(se.value)}';
          addOne(name, 'boy', mi, me, 'Indonesia');
        }
      }
      for (final re in rootMeaningF.entries) {
        for (final se in suffMeaningF.entries) {
          final name = '$prefix${re.key}${se.key}';
          final base = '${re.key}${se.key}';
          final mi = pm.isEmpty
              ? 'Yang ${re.value}, ${se.value}'
              : '$pm. $base: yang ${re.value}, ${se.value}';
          final me = pm.isEmpty
              ? 'One who is ${en(re.value)}, ${en(se.value)}'
              : '${en(pm)}. $base: one who is ${en(re.value)}, ${en(se.value)}';
          addOne(name, 'girl', mi, me, 'Indonesia');
        }
      }
    }

    return [
      for (final e in merged.entries)
        BabyNameEntity(
          id: e.key,
          name: e.value.name,
          meaning: e.value.meanings.join('; '),
          meaning_en: e.value.meaningsEn.join('; '),
          origin: e.value.origins.join(', '),
          origin_en: e.value.origins.join(', '),
          gender: e.value.gender,
        ),
    ];
  }

  /// Key unik sebuah nama bayi (case-insensitive), juga dipakai sebagai id.
  static String nameKey(String name, String gender) =>
      '${name.trim().toLowerCase()}|$gender';
}

class _MergedName {
  final String name;
  final String gender;
  // Set bawaan Dart mempertahankan urutan insert & membuang duplikat.
  final origins = <String>{};
  final meanings = <String>{};
  final meaningsEn = <String>{};

  _MergedName(this.name, this.gender);
}
