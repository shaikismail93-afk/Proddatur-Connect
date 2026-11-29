import 'package:flutter/material.dart';

void main() => runApp(const ProddaturConnectApp());

class ProddaturConnectApp extends StatelessWidget {
  const ProddaturConnectApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Proddatur Connect',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF167B58)), useMaterial3: true),
    home: const MainScreen(),
  );
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedTab = 0;
  final items = const [
    _Category('Ask & Help', Icons.forum_outlined, 'Ask for help or offer assistance'),
    _Category('Marketplace', Icons.shopping_bag_outlined, 'Buy, sell, rent and exchange'),
    _Category('Jobs', Icons.work_outline, 'Find local job opportunities'),
    _Category('Businesses', Icons.storefront_outlined, 'Discover shops and businesses'),
    _Category('Services', Icons.handyman_outlined, 'Find local service providers'),
    _Category('Community', Icons.people_alt_outlined, 'Events and community updates'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF167B58), foregroundColor: Colors.white,
        title: const Row(children: [Icon(Icons.location_city), SizedBox(width: 9), Text('Proddatur Connect', style: TextStyle(fontWeight: FontWeight.bold))]),
        actions: [IconButton(onPressed: () => _show('Notifications', 'Notifications will appear here.'), icon: const Icon(Icons.notifications_none))],
      ),
      body: selectedTab == 0 ? _home() : _simplePage(selectedTab),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (i) => setState(() => selectedTab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Explore'),
          NavigationDestination(icon: Icon(Icons.add_circle_outline), label: 'Post'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Messages'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _home() => ListView(padding: const EdgeInsets.all(16), children: [
    Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: const Color(0xFF167B58), borderRadius: BorderRadius.circular(20)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Your town. Your people.', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
      SizedBox(height: 6), Text('Connect with your Proddatur community.', style: TextStyle(color: Color(0xFFDDF5E9))),
    ])),
    const SizedBox(height: 16),
    TextField(decoration: InputDecoration(hintText: 'Search Proddatur...', prefixIcon: const Icon(Icons.search), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none))),
    const SizedBox(height: 20), const Text('Explore', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12), GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: items.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.25), itemBuilder: (context, i) => _tile(items[i])),
    const SizedBox(height: 20),
    Card(color: Colors.white, child: ListTile(leading: const Icon(Icons.campaign_outlined, color: Color(0xFF167B58)), title: const Text('Community updates'), subtitle: const Text('Local announcements and notices'), trailing: const Icon(Icons.chevron_right), onTap: () => _show('Community updates', 'Community announcements will be shown here.'))),
    Card(color: Colors.white, child: ListTile(leading: const Icon(Icons.emergency_outlined, color: Colors.red), title: const Text('Emergency contacts'), subtitle: const Text('Find important local contact information'), trailing: const Icon(Icons.chevron_right), onTap: () => _show('Emergency contacts', 'Verified emergency contacts will be added here.'))),
  ]);

  Widget _tile(_Category c) => InkWell(onTap: () => _show(c.title, c.description), borderRadius: BorderRadius.circular(18), child: Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE4EAE6))), padding: const EdgeInsets.all(16), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(c.icon, size: 34, color: const Color(0xFF167B58)), const SizedBox(height: 10), Text(c.title, style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text(c.description, maxLines: 2, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Colors.black54))])));

  Widget _simplePage(int tab) {
    final titles = ['Home', 'Explore', 'Post', 'Messages', 'Profile'];
    if (tab == 2) return Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.add_circle, size: 60, color: Color(0xFF167B58)), const SizedBox(height: 16), const Text('Create a post', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const SizedBox(height: 12), const Text('Choose what you want to post in the community.'), const SizedBox(height: 16), ...['Ask for help', 'Sell or rent something', 'Post a job', 'Promote a business'].map((s) => Padding(padding: const EdgeInsets.only(bottom: 8), child: SizedBox(width: double.infinity, child: OutlinedButton(onPressed: () => _show(s, 'Posting will be enabled in the next development step.'), child: Text(s))))])));
    return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Icon([Icons.home, Icons.search, Icons.add_circle, Icons.chat_bubble, Icons.person][tab], size: 52, color: const Color(0xFF167B58)), const SizedBox(height: 12), Text(titles[tab], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const SizedBox(height: 8), const Text('This section is planned for the next version.') ]));
  }

  void _show(String title, String message) => showDialog(context: context, builder: (ctx) => AlertDialog(title: Text(title), content: Text(message), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK'))]));
}

class _Category {
  final String title, description;
  final IconData icon;
  const _Category(this.title, this.icon, this.description);
}
