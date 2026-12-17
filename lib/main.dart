import 'package:flutter/material.dart';

void main() {
  runApp(const PumpkinLauncherApp());
}

class PumpkinLauncherApp extends StatelessWidget {
  const PumpkinLauncherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pumpkin Launcher',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF18191C),
      ),
      home: const LauncherHomeScreen(),
    );
  }
}

class LauncherHomeScreen extends StatefulWidget {
  const LauncherHomeScreen({super.key});

  @override
  State<LauncherHomeScreen> createState() => _LauncherHomeScreenState();
}

class _LauncherHomeScreenState extends State<LauncherHomeScreen> {
  String lang = 'ru';
  int selectedTab = 0;
  String selectedVersion = 'Java 1.21.4 (OptiFine)';
  bool isLaunching = false;

  final List<String> versions = [
    'Java 1.21.4 (OptiFine)',
    'Java 1.21.4 (Fabric)',
    'Java 1.20.1 (Forge)',
    'Java 1.16.5 (Vanilla)',
  ];

  String t(String key) {
    const dict = {
      'play': {'ru': 'ИГРАТЬ', 'uk': 'ГРАТИ'},
      'mods': {'ru': 'МОДЫ', 'uk': 'МОДИ'},
      'skins': {'ru': 'СКИНЫ', 'uk': 'СКІНИ'},
      'settings': {'ru': 'НАСТРОЙКИ', 'uk': 'НАЛАШТУВАННЯ'},
      'logs': {'ru': 'ЛОГИ', 'uk': 'ЛОГИ'},
      'banner_title': {'ru': 'ОСЕННЕЕ ОБНОВЛЕНИЕ', 'uk': 'ОСІННЄ ОНОВЛЕННЯ'},
      'banner_sub': {
        'ru': 'Исследуйте сезон тыкв с новыми модами сообщества',
        'uk': 'Досліджуйте сезон гарбузів із новими модами спільноти'
      },
      'news': {'ru': 'НОВОСТИ И ОБНОВЛЕНИЯ', 'uk': 'НОВИНИ ТА ОНОВЛЕННЯ'},
      'news_desc': {'ru': 'Вышла версия 1.21.4 • список изменений', 'uk': 'Вийшла версія 1.21.4 • список змін'},
      'modpacks': {'ru': 'СБОРКИ МОДОВ', 'uk': 'ЗБІРКИ МОДІВ'},
      'server': {'ru': 'СТАТУС СЕРВЕРА', 'uk': 'СТАТУС СЕРВЕРА'},
      'online': {'ru': 'Онлайн • 428/1000 игроков', 'uk': 'Онлайн • 428/1000 гравців'},
      'ready': {'ru': 'Готово к запуску • Файлы проверены', 'uk': 'Готово до запуску • Файли перевірено'},
      'launching': {'ru': 'ЗАПУСК JAVA...', 'uk': 'ЗАПУСК JAVA...'},
    };
    return dict[key]?[lang] ?? key;
  }

  void _startGame() {
    setState(() => isLaunching = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFFFF6B00),
        content: Text(
          'Запуск $selectedVersion...',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => isLaunching = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            Container(
              width: 84,
              color: const Color(0xFF1E2024),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  Image.asset('ic_pumpkin_logo.png', width: 42, height: 42),
                  const SizedBox(height: 24),
                  _buildNavItem(0, Icons.videogame_asset_rounded, t('play')),
                  _buildNavItem(1, Icons.extension_rounded, t('mods')),
                  _buildNavItem(2, Icons.checkroom_rounded, t('skins')),
                  _buildNavItem(3, Icons.settings_rounded, t('settings')),
                  _buildNavItem(4, Icons.terminal_rounded, t('logs')),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Container(
                    height: 60,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: const BoxDecoration(

border: Border(bottom: BorderSide(color: Color(0xFF282A30))),
                    ),
                    child: Row(
                      children: [
                        const Text(
                          'PUMPKIN LAUNCHER',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 1),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF6B00).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text('v1.4.2', style: TextStyle(color: Color(0xFFFF6B00), fontSize: 11)),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () => setState(() => lang = lang == 'ru' ? 'uk' : 'ru'),
                          style: TextButton.styleFrom(
                            backgroundColor: const Color(0xFF25272D),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                          ),
                          child: Text(
                            lang == 'ru' ? '🌐 RU' : '🌐 UA',
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF25272D),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.person, size: 16, color: Color(0xFFFF6B00)),
                              SizedBox(width: 6),
                              Text('PumpkinCraft_01', style: TextStyle(fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Stack(
                              alignment: Alignment.bottomLeft,
                              children: [
                                Image.asset(
                                  'bg_autumn_banner.png',
                                  width: double.infinity,
                                  height: 210,
                                  fit: BoxFit.cover,
                                ),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                      colors: [Colors.black.withOpacity(0.85), Colors.transparent],
                                    ),
                                  ),

child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        t('banner_title'),
                                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        t('banner_sub'),
                                        style: const TextStyle(color: Colors.white70, fontSize: 13),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(child: _buildInfoCard(t('news'), t('news_desc'), Icons.newspaper)),
                              const SizedBox(width: 12),
                              Expanded(child: _buildInfoCard(t('modpacks'), 'Spooky Craft v2.1', Icons.download_rounded)),
                              const SizedBox(width: 12),
                              Expanded(child: _buildInfoCard(t('server'), t('online'), Icons.circle, isOnline: true)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1E2024),
                      border: Border(top: BorderSide(color: Color(0xFF282A30))),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF25272D),
                            borderRadius: BorderRadius.circular(8),),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: selectedVersion,
                            dropdownColor: const Color(0xFF25272D),
                            style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                            items: versions.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
                            onChanged: (val) => setState(() => selectedVersion = val!),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          t('ready'),
                          style: const TextStyle(color: Colors.white54, fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton.icon(
                        onPressed: isLaunching ? null : _startGame,
                        icon: const Icon(Icons.play_arrow_rounded, color: Colors.white),
                        label: Text(
                          isLaunching ? t('launching') : t('play'),
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF6B00),
                          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildNavItem(int index, IconData icon, String label) {
  final isSelected = selectedTab == index;
  return GestureDetector(
    onTap: () => setState(() => selectedTab = index),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: isSelected ? const Color(0xFFFF6B00) : Colors.transparent,
            width: 3,
          ),
        ),
        color: isSelected ? const Color(0xFFFF6B00).withOpacity(0.1) : Colors.transparent,
      ),
      child: Column(
        children: [
          Icon(icon, color: isSelected ? const Color(0xFFFF6B00) : Colors.white54, size: 22),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: isSelected ? const Color(0xFFFF6B00) : Colors.white54,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildInfoCard(String title, String subtitle, IconData icon, {bool isOnline = false}) {
  return Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: const Color(0xFF1E2024),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0xFF282A30)),
    ),
    child: Row(
      children: [
        Icon(icon, color: isOnline ? Colors.greenAccent : const Color(0xFFFF6B00), size: isOnline ? 14 : 24),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white70)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.white), maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
      ],
    ),
  );
}
}
