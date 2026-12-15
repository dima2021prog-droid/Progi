import 'package:flutter/material.dart';
import 'package:sing_box/sing_box.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SingBox.instance.initialize(
    const SingBoxOptions(
      android: SingBoxAndroidOptions(notificationTitle: 'TENGRI VPN'),
    ),
  );
  runApp(const TengriVpnApp());
}

class TengriVpnApp extends StatelessWidget {
  const TengriVpnApp({super.key});

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF9B72FF);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TENGRI VPN',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B0912),
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
          surface: const Color(0xFF171321),
        ),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF171321),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFF332A46)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFF332A46)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: purple, width: 1.5),
          ),
        ),
      ),
      home: const VpnHomePage(),
    );
  }
}

class VpnHomePage extends StatefulWidget {
  const VpnHomePage({super.key});

  @override
  State<VpnHomePage> createState() => _VpnHomePageState();
}

class _VpnHomePageState extends State<VpnHomePage> {
  final _linkController = TextEditingController();
  bool _busy = false;
  bool _connected = false;
  String? _message;

  @override
  void dispose() {
    _linkController.dispose();
    super.dispose();
  }

  Future<void> _toggleConnection() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      if (_connected || SingBox.instance.status.isActive) {
        await SingBox.instance.disconnect();
        if (mounted) setState(() => _connected = false);
      } else {
        final link = _linkController.text.trim();
        if (!(link.startsWith('vless://') ||
            link.startsWith('vmess://') ||
            link.startsWith('trojan://') ||
            link.startsWith('ss://') ||
            link.startsWith('hysteria2://') ||
            link.startsWith('tuic://') ||
            link.startsWith('wireguard://'))) {
          throw const FormatException(
            'Вставь действующую ссылку сервера (например, vless://…).',
          );
        }
        await SingBox.instance.connect(link);
        if (mounted) setState(() => _connected = true);
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _connected = false;
          _message = error.toString();
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final active = _connected || SingBox.instance.status.isActive;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 30),
          children: [
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFB18AFF), Color(0xFF7042D8)],
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(Icons.shield_rounded,
                      color: Colors.white, size: 27),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('TENGRI VPN',
                        style: TextStyle(
                            fontSize: 19, fontWeight: FontWeight.w800,
                            letterSpacing: 1.1)),
                    Text('PRIVATE CONNECTION',
                        style: TextStyle(
                            color: Color(0xFF9C91AD),
                            fontSize: 10,
                            letterSpacing: 2)),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz, color: Color(0xFF9C91AD)),
              ],
            ),
            const SizedBox(height: 42),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF171321),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: const Color(0xFF332A46)),
              ),
              child: Column(
                children: [
                  Text(active ? 'ЗАЩИЩЁННОЕ СОЕДИНЕНИЕ' : 'ВАШЕ СОЕДИНЕНИЕ',
                      style: const TextStyle(
                          color: Color(0xFFAAA0B9),
                          fontSize: 11,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 25),
                  GestureDetector(
                    onTap: _busy ? null : _toggleConnection,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 172,
                      height: 172,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: active
                              ? [const Color(0xFF35C98A), const Color(0xFF16845B)]
                              : [const Color(0xFF9B72FF), const Color(0xFF6036C6)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: (active
                                    ? const Color(0xFF35C98A)
                                    : const Color(0xFF8955F0))
                                .withValues(alpha: 0.28),
                            blurRadius: 35,
                            spreadRadius: 4,
                          )
                        ],
                      ),
                      child: Center(
                        child: _busy
                            ? const CircularProgressIndicator(color: Colors.white)
                            : Icon(active ? Icons.lock_rounded : Icons.power_settings_new_rounded,
                                color: Colors.white, size: 58),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  Text(active ? 'Подключено' : 'Отключено',
                      style: const TextStyle(
                          fontSize: 25, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 7),
                  Text(
                    active
                        ? 'Трафик проходит через VPN'
                        : 'Нажми кнопку для подключения',
                    style: const TextStyle(color: Color(0xFF9C91AD)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text('КОНФИГУРАЦИЯ СЕРВЕРА',
                style: TextStyle(
                    color: Color(0xFFAAA0B9),
                    fontSize: 11,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 11),
            TextField(
              controller: _linkController,
              minLines: 3,
              maxLines: 5,
              autocorrect: false,
              enableSuggestions: false,
              decoration: const InputDecoration(
                hintText: 'Вставь VLESS / VMess / Trojan ссылку или другую поддерживаемую конфигурацию',
                hintStyle: TextStyle(color: Color(0xFF746A83), fontSize: 13),
                prefixIcon: Padding(
                  padding: EdgeInsets.only(bottom: 48),
                  child: Icon(Icons.link_rounded, color: Color(0xFFB18AFF)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (_message != null)
              Container(
                padding: const EdgeInsets.all(13),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF3A1D2A),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(_message!,
                    style: const TextStyle(color: Color(0xFFFFB8C5), fontSize: 12)),
              ),
            SizedBox(
              height: 54,
              child: FilledButton(
                onPressed: _busy ? null : _toggleConnection,
                style: FilledButton.styleFrom(
                  backgroundColor: active
                      ? const Color(0xFF3A304A)
                      : const Color(0xFF8955E8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                child: Text(
                  _busy ? 'ПОДОЖДИ…' : active ? 'ОТКЛЮЧИТЬ VPN' : 'ПОДКЛЮЧИТЬ VPN',
                  style: const TextStyle(
                      fontWeight: FontWeight.w800, letterSpacing: 1),
                ),
              ),
            ),
            const SizedBox(height: 22),
            const Row(
              children: [
                Icon(Icons.info_outline, size: 16, color: Color(0xFF9B72FF)),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Нужна действующая ссылка от твоего VPN-сервера. Тестовые адреса не обеспечивают реальное подключение.',
                    style: TextStyle(
                        color: Color(0xFF8F859E), fontSize: 11, height: 1.5),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 26),
            const Center(
              child: Text('Powered by sing-box',
                  style: TextStyle(color: Color(0xFF62596F), fontSize: 11)),
            ),
          ],
        ),
      ),
    );
  }
}
