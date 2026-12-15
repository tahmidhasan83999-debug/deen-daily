import 'package:flutter/material.dart';

void main() => runApp(const DeenDailyApp());

const forest = Color(0xFF073D32);
const green = Color(0xFF0B5B49);
const gold = Color(0xFFD9B66D);
const cream = Color(0xFFF7F5EF);

class DeenDailyApp extends StatelessWidget {
  const DeenDailyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Deen Daily',
    theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: cream,
      colorScheme: ColorScheme.fromSeed(seedColor: green), fontFamily: 'Roboto'),
    home: const HomePage(),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  final pages = const ['হোম', 'কুরআন', 'দোয়া', 'আমল'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: tab, children: [
        _home(), _placeholder('আল-কুরআন', 'কুরআন পড়া ও বাংলা অনুবাদ'),
        _placeholder('দোয়া ও জিকির', 'প্রতিদিনের প্রয়োজনীয় দোয়া'),
        _placeholder('আমার আমল', 'নিজের দৈনিক আমল ট্র্যাক করুন'),
      ])),
      bottomNavigationBar: NavigationBar(selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'হোম'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'কুরআন'),
          NavigationDestination(icon: Icon(Icons.volunteer_activism_outlined), label: 'দোয়া'),
          NavigationDestination(icon: Icon(Icons.check_circle_outline), label: 'আমল'),
        ]),
    );
  }
  Widget _home() => ListView(padding: const EdgeInsets.all(18), children: [
    Row(children: [
      Container(width: 44, height: 44, decoration: BoxDecoration(color: forest, borderRadius: BorderRadius.circular(14)),
        child: const Icon(Icons.nightlight_round, color: gold)),
      const SizedBox(width: 12),
      const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('DEEN DAILY', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: forest, letterSpacing: 1.4)),
        Text('আপনার প্রতিদিনের ইসলামিক সঙ্গী', style: TextStyle(fontSize: 11, color: Colors.black54)),
      ]),
      const Spacer(), IconButton(onPressed: () => _notice('সেটিংস শিগগিরই আসছে'), icon: const Icon(Icons.settings_outlined))
    ]),
    const SizedBox(height: 22),
    Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [forest, green], begin: Alignment.topLeft, end: Alignment.bottomRight),
      borderRadius: BorderRadius.circular(24)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('السلام عليكم', style: TextStyle(color: gold, fontSize: 23, fontWeight: FontWeight.bold)),
        SizedBox(height: 8), Text('আসসালামু আলাইকুম', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600)),
        SizedBox(height: 4), Text('আজকের দিনটি হোক ইবাদত ও কল্যাণে ভরা।', style: TextStyle(color: Colors.white70, fontSize: 12)),
        SizedBox(height: 18), Text('নামাজের সময়', style: TextStyle(color: gold, fontWeight: FontWeight.w600)),
        SizedBox(height: 5), Text('সময় জানতে আপনার অবস্থান ও নির্ভরযোগ্য সময়সূচি সেট করুন।', style: TextStyle(color: Colors.white70, fontSize: 12)),
      ])),
    const SizedBox(height: 20),
    const Text('দ্রুত ব্যবহার', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: forest)),
    const SizedBox(height: 12),
    GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.45,
      children: [
        _tile(Icons.menu_book, 'আল-কুরআন', 'পড়ুন ও শিখুন', () => setState(() => tab = 1)),
        _tile(Icons.favorite_outline, 'দোয়া ও জিকির', 'প্রতিদিনের আমল', () => setState(() => tab = 2)),
        _tile(Icons.explore_outlined, 'কিবলা', 'কিবলার দিক', () => _notice('কিবলা কম্পাস পরবর্তী ধাপে যোগ হবে')),
        _tile(Icons.calendar_month_outlined, 'হিজরি ক্যালেন্ডার', 'ইসলামিক তারিখ', () => _notice('হিজরি ক্যালেন্ডার পরবর্তী ধাপে যোগ হবে')),
        _tile(Icons.fingerprint, 'ডিজিটাল তাসবিহ', 'জিকির গণনা', () => _notice('ডিজিটাল তাসবিহ পরবর্তী ধাপে যোগ হবে')),
        _tile(Icons.checklist, 'দৈনিক আমল', 'অগ্রগতি রাখুন', () => setState(() => tab = 3)),
      ]),
    const SizedBox(height: 18),
    Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFFECE5D5), borderRadius: BorderRadius.circular(18)),
      child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('আজকের স্মরণ', style: TextStyle(color: forest, fontWeight: FontWeight.bold)),
        SizedBox(height: 7), Text('নিশ্চয়ই আল্লাহর স্মরণেই অন্তর প্রশান্ত হয়।', style: TextStyle(fontSize: 15, color: forest)),
        SizedBox(height: 5), Text('সূরা আর-রাদ, ১৩:২৮ (অর্থের ভাবানুবাদ)', style: TextStyle(fontSize: 11, color: Colors.black54)),
      ])),
  ]);
  Widget _tile(IconData icon, String title, String sub, VoidCallback onTap) => InkWell(onTap: onTap, borderRadius: BorderRadius.circular(18), child: Container(
    padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE9E4D9))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, color: green, size: 25), const SizedBox(height: 8), Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: forest)),
      Text(sub, style: const TextStyle(fontSize: 11, color: Colors.black54)),
    ])));
  Widget _placeholder(String title, String subtitle) => Center(child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisSize: MainAxisSize.min, children: [
    const Icon(Icons.auto_awesome, color: gold, size: 42), const SizedBox(height: 14), Text(title, style: const TextStyle(fontSize: 23, color: forest, fontWeight: FontWeight.bold)),
    const SizedBox(height: 6), Text(subtitle, style: const TextStyle(color: Colors.black54)), const SizedBox(height: 14),
    const Text('এই অংশটি পরবর্তী ডেভেলপমেন্ট ধাপে যুক্ত করা হবে।', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.black45)),
  ])));
  void _notice(String message) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
