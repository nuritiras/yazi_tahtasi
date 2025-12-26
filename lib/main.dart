import 'package:flutter/material.dart';

void main() {
  runApp(const OsmanliKlavyeApp());
}

class OsmanliKlavyeApp extends StatelessWidget {
  const OsmanliKlavyeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pardus Osmanlıca Klavye',
      theme: ThemeData(
        // Pardus ETAP temasına uygun renkler
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const YaziTahtasi(),
    );
  }
}

class YaziTahtasi extends StatefulWidget {
  const YaziTahtasi({super.key});

  @override
  State<YaziTahtasi> createState() => _YaziTahtasiState();
}

class _YaziTahtasiState extends State<YaziTahtasi> {
  // Ekranda görünecek metin
  String _metin = "";

  // Osmanlıca Harf Listesi (Örnek olarak bazıları)
  final List<String> _harfler = [
    'ا', 'ب', 'پ', 'ت', 'ث', 'ج', 'چ', 'ح', 'خ',
    'د', 'ذ', 'ر', 'ز', 'ژ', 'س', 'ش', 'ص', 'ض',
    'ط', 'ظ', 'ع', 'غ', 'ف', 'ق', 'ك', 'گ', 'ل',
    'م', 'ن', 'و', 'ه', 'لا', 'ي', ' '
  ];

  // Harf ekleme fonksiyonu
  void _harfEkle(String harf) {
    setState(() {
      _metin += harf;
    });
  }

  // Silme fonksiyonu
  void _sil() {
    if (_metin.isNotEmpty) {
      setState(() {
        _metin = _metin.substring(0, _metin.length - 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pardus ETAP - Osmanlıca Atölyesi"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: () => setState(() => _metin = ""),
            tooltip: "Temizle",
          )
        ],
      ),
      body: Column(
        children: [
          // 1. GÖSTERGE ALANI (Tahta)
          Expanded(
            flex: 2, // Ekranın üst %40'ı
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade300),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  _metin.isEmpty ? "Yazmak için harflere dokunun..." : _metin,
                  // ÖNEMLİ: Sağdan Sola Yazım Ayarı
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontSize: 60, // Tahtada rahat okunması için büyük font
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Arial', // Buraya indirdiğiniz fontun adını yazın
                  ),
                ),
              ),
            ),
          ),

          // 2. KLAVYE ALANI
          Expanded(
            flex: 3, // Ekranın alt %60'ı
            child: Container(
              padding: const EdgeInsets.all(10),
              color: Colors.grey[200],
              child: Column(
                children: [
                  // Harfler
                  Expanded(
                    child: SingleChildScrollView(
                      child: Wrap(
                        spacing: 10, // Yatay boşluk
                        runSpacing: 10, // Dikey boşluk
                        alignment: WrapAlignment.center,
                        children: _harfler.map((harf) {
                          return _klavyeTusu(harf);
                        }).toList(),
                      ),
                    ),
                  ),
                  // Alt Kontrol Paneli (Boşluk ve Silme)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _ozelTus(Icons.space_bar, "Boşluk", () => _harfEkle(" ")),
                        const SizedBox(width: 20),
                        _ozelTus(Icons.backspace, "Sil", _sil),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Standart Harf Tuşu Tasarımı
  Widget _klavyeTusu(String harf) {
    return ElevatedButton(
      onPressed: () => _harfEkle(harf),
      style: ElevatedButton.styleFrom(
        fixedSize: const Size(80, 80), // Tahta için büyük butonlar
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 3,
      ),
      child: Text(
        harf,
        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      ),
    );
  }

  // Özel Tuş Tasarımı (Silme, Boşluk vb.)
  Widget _ozelTus(IconData icon, String label, VoidCallback islem) {
    return ElevatedButton.icon(
      onPressed: islem,
      icon: Icon(icon, size: 30),
      label: Text(label, style: const TextStyle(fontSize: 20)),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
    );
  }
}
