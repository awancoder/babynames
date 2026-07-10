import 'dart:convert';
import 'package:flutter/services.dart';
import 'baby_name_entity.dart';

/// Seeder nama bayi.
///
/// Sumber data: assets/data/baby_names.json
///   - Setiap nama didefinisikan SATU KALI dengan arti + daftar origins.
///   - Origins bisa berupa array negara, atau referensi grup "@namaGrup".
///   - Duplikat otomatis dilewati berdasarkan (name|gender|origin).
///
/// Setelah data JSON, seeder menambah nama kombinatorial Nusantara
/// (akar + sufiks) yang terlalu banyak untuk disimpan di JSON.
class BabyNamesSeeder {
  static Future<List<BabyNameEntity>> getSeedData() async {
    final result = <BabyNameEntity>[];
    int id = 1;
    final seen = <String>{};

    void addOne(String name, String gender, String mi, String me, String origin) {
      final key = '$name|$gender|$origin';
      if (seen.contains(key)) return;
      seen.add(key);
      result.add(BabyNameEntity(
        id: '${id++}',
        name: name,
        meaning: mi,
        meaning_en: me,
        origin: origin,
        origin_en: origin,
        gender: gender,
      ));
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
      final name     = entry['name']       as String;
      final gender   = entry['gender']     as String;
      final mi       = entry['meaning']    as String;
      final me       = entry['meaning_en'] as String;
      final origins  = resolveOrigins(entry['origins']);
      for (final origin in origins) {
        addOne(name, gender, mi, me, origin);
      }
    }

    // ── 2. Nama kombinatorial Nusantara ───────────────────────────────────
    // Menghasilkan ribuan variasi nama Indonesia dari akar + sufiks.
    // Arti dibentuk otomatis dari komponen penyusunnya.

    const rootMeaningM = {
      'Adi':    'utama, pertama',   'Agung':  'besar, agung',    'Ahmad':  'terpuji',
      'Akbar':  'terbesar',         'Alif':   'pertama, pemimpin','Amir':   'pemimpin',
      'Andri':  'pemberani',        'Anto':   'tak ternilai',     'Aris':   'terbaik',
      'Bayu':   'angin, semilir',   'Bima':   'gagah, perkasa',   'Budi':   'berbudi luhur',
      'Cahyo':  'cahaya',           'Catur':  'empat',            'Danang': 'pemuda tampan',
      'Dian':   'cahaya lilin',     'Dimas':  'pemuda',           'Eko':    'pertama',
      'Fajar':  'cahaya pagi',      'Fauzan': 'beruntung',        'Galih':  'inti hati',
      'Hadi':   'petunjuk',         'Hafiz':  'penjaga',          'Hari':   'singa',
      'Iqbal':  'kemakmuran',       'Irfan':  'pengetahuan',      'Joko':   'pemuda',
      'Kurnia': 'karunia',          'Lukman': 'bijaksana',        'Mahmud': 'terpuji',
      'Mukti':  'kemerdekaan',      'Nanda':  'kebahagiaan',      'Nugraha':'anugerah',
      'Pandu':  'pemimpin',         'Putra':  'anak laki-laki',   'Qamar':  'bulan',
      'Reza':   'ridha',            'Rian':   'raja muda',        'Rizal':  'cerdas',
      'Rizky':  'rezeki',           'Sandi':  'tanda',            'Satria': 'ksatria',
      'Taufik': 'petunjuk',         'Teguh':  'kuat teguh',       'Tio':    'karunia Tuhan',
      'Wahyu':  'wahyu ilahi',      'Wibowo': 'berwibawa',        'Yoga':   'penyatuan jiwa',
      'Yudha':  'pejuang',          'Yusuf':  'bertambah mulia',  'Zaki':   'cerdas suci',
      // Tambahan root
      'Arif':   'bijaksana',        'Aziz':   'mulia',            'Bagas':  'sehat kuat',
      'Chandra':'bulan',            'Darma':  'kebaikan',         'Endra':  'raja',
      'Fajri':  'fajar',            'Guntur': 'petir',            'Hendra': 'raja kaya',
      'Indra':  'raja dewa',        'Jaya':   'kemenangan',       'Krisna': 'hitam pesona',
      'Lingga': 'simbol kuat',      'Mahesa': 'kerbau kuat',      'Nusantara':'kepulauan',
      'Panji':  'bendera',          'Raksa':  'pelindung',        'Surya':  'matahari',
      'Tirta':  'air suci',         'Udara':  'udara bebas',      'Vino':   'pemuda',
      'Wisnu':  'pemelihara',       'Yuga':   'zaman',            'Zafar':  'menang',
    };
    const rootMeaningF = {
      'Anggi':  'cantik, elok',     'Anita':  'kasih sayang',     'Ayu':    'cantik',
      'Citra':  'gambaran indah',   'Dewi':   'dewi cantik',      'Dian':   'cahaya',
      'Dinda':  'adik, sayang',     'Eka':    'satu, tunggal',    'Fitri':  'suci',
      'Gita':   'lagu merdu',       'Hani':   'bahagia',          'Ika':    'tunggal',
      'Indri':  'bunga',            'Jihan':  'dunia',            'Kartika':'bintang',
      'Lina':   'lembut',           'Maya':   'ilusi indah',      'Nadia':  'harapan',
      'Nina':   'bersih suci',      'Putri':  'putri bangsawan',  'Rini':   'gembira',
      'Sari':   'intisari bunga',   'Sinta':  'cinta kasih',      'Tika':   'muda belia',
      'Vera':   'kebenaran',        'Widya':  'pengetahuan',      'Yanti':  'kecantikan',
      'Zahra':  'bunga mekar',      'Bunga':  'bunga indah',
      // Tambahan root
      'Andini': 'gadis muda',       'Bella':  'cantik',           'Chika':  'cinta kasih',
      'Dira':   'terang',           'Elsa':   'mulia',            'Fara':   'gembira',
      'Gilang': 'bersinar',         'Hana':   'bahagia',          'Isna':   'cantik',
      'Juwita': 'jelita',           'Kania':  'cantik mulia',     'Layla':  'malam indah',
      'Mira':   'pemimpin',         'Nova':   'baru',             'Orlin':  'emas',
      'Prima':  'pertama',          'Qori':   'pembaca quran',    'Ratna':  'permata',
      'Shinta': 'cinta',            'Tiara':  'mahkota',
    };
    const suffMeaningM = {
      'nto': 'manusia',  'wan': 'berbudi',   'ono': 'yang ada',
      'man': 'bijaksana','adi': 'utama',     'aji': 'mulia',
      'udi': 'ilmu',     'iko': 'kecil',     'uno': 'satu',
      'ato': 'datang',   'dra': 'kuat',      'ana': 'hidup',
      'ari': 'matahari', 'ika': 'bersinar',  'aya': 'cahaya',
      'endra':'raja',    'anto':'manusia',   'anda':'yang ada',
      'arta':'kekayaan', 'arsa':'kebahagiaan','arno':'bercahaya',
    };
    const suffMeaningF = {
      'wati':    'wanita berbudi',  'sari':    'intisari',
      'dewi':    'dewi cantik',     'ningsih': 'kebahagiaan',
      'astuti':  'setia tulus',     'ningrum': 'kemuliaan',
      'lestari': 'abadi lestari',   'rahayu':  'selamat',
      'indah':   'indah cantik',    'suci':    'murni suci',
      'ayu':     'cantik',          'tika':    'muda belia',
    };
    // prefix → arti prefix (kosong = tanpa prefix)
    const prefixes = <String, String>{
      '':      '',
      'Sri ':  'Sri (kemuliaan)',
      'Tri ':  'Tri (tiga)',
      'Dwi ':  'Dwi (dua)',
      'Eka ':  'Eka (satu)',
      'Catur ':'Catur (empat)',
      'Panca ':'Panca (lima)',
      'Sapta ':'Sapta (tujuh)',
      'Asta ': 'Asta (delapan)',
    };

    for (final pe in prefixes.entries) {
      final prefix = pe.key;
      final pm     = pe.value;
      for (final re in rootMeaningM.entries) {
        for (final se in suffMeaningM.entries) {
          final name = '$prefix${re.key}${se.key}';
          final mi   = pm.isEmpty
              ? 'Yang ${re.value} dan ${se.value}'
              : '$pm, yang ${re.value} dan ${se.value}';
          final me   = pm.isEmpty
              ? 'One who is ${re.value} and ${se.value}'
              : '$pm, one who is ${re.value} and ${se.value}';
          addOne(name, 'boy', mi, me, 'Indonesia');
        }
      }
      for (final re in rootMeaningF.entries) {
        for (final se in suffMeaningF.entries) {
          final name = '$prefix${re.key}${se.key}';
          final mi   = pm.isEmpty
              ? 'Yang ${re.value}, ${se.value}'
              : '$pm, yang ${re.value}, ${se.value}';
          final me   = pm.isEmpty
              ? 'One who is ${re.value}, ${se.value}'
              : '$pm, one who is ${re.value}, ${se.value}';
          addOne(name, 'girl', mi, me, 'Indonesia');
        }
      }
    }

    return result;
  }
}
