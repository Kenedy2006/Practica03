import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const NetflixLandingApp());
}

class NetflixLandingApp extends StatelessWidget {
  const NetflixLandingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Netflix 2025',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE50914),
          secondary: Color(0xFFE50914),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.white70,
            padding: EdgeInsets.zero,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.black.withOpacity(.6),
          hintStyle: const TextStyle(color: Colors.white70),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white24),
            borderRadius: BorderRadius.circular(4),
          ),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white30),
            borderRadius: BorderRadius.all(Radius.circular(4)),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white70, width: 1.2),
            borderRadius: BorderRadius.all(Radius.circular(4)),
          ),
        ),
        cardTheme: const CardThemeData(
  color: Color(0xFF0F0F0F),
  elevation: 0,
  margin: EdgeInsets.zero,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(14)),
  ),
  surfaceTintColor: Colors.transparent, // evita brillo M3 en oscuro
),
      ),
      // RUTAS (Routes) ✔
      initialRoute: '/',
      routes: {
        '/': (_) => const NetflixLandingPage(),
        '/detalles': (_) => const _DetallesScreen(),
      },
    );
  }
}

class NetflixLandingPage extends StatefulWidget {
  const NetflixLandingPage({super.key});
  @override
  State<NetflixLandingPage> createState() => _NetflixLandingPageState();
}

class _NetflixLandingPageState extends State<NetflixLandingPage> {
  final TextEditingController _emailCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width < 700;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // HERO (cabecera)
            SizedBox(
              height: size.height * (isMobile ? 0.90 : 0.92),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        image: const DecorationImage(
                          image: AssetImage('assets/images/Fondo_netflix.jpg'),
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                          colorFilter: ColorFilter.mode(
                            Colors.black54, // oscurece el fondo
                            BlendMode.darken,
                          ),
                        ),
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x66000000),
                            Color(0x99000000),
                            Color(0xCC000000),
                            Color(0xFF000000),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Vignette
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: Alignment.topCenter,
                          radius: 1.2,
                          colors: [
                            Colors.black.withOpacity(0.2),
                            Colors.black.withOpacity(0.55),
                          ],
                          stops: const [0.6, 1.0],
                        ),
                      ),
                    ),
                  ),
                  // Contenido centrado
                  Align(
                    alignment: Alignment.center,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1100),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 32),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment:
                              isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: size.height * (isMobile ? 0.10 : 0.16)),
                            Text(
                              'Películas y series\nilimitadas y mucho\nmás',
                              textAlign: isMobile ? TextAlign.center : TextAlign.left,
                              style: TextStyle(
                                fontSize: isMobile ? 36 : 56,
                                fontWeight: FontWeight.w800,
                                height: 1.05,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.6),
                                    blurRadius: 10,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              'A partir de S/ 28.90. Cancela cuando quieras.',
                              textAlign: isMobile ? TextAlign.center : TextAlign.left,
                              style: TextStyle(
                                fontSize: isMobile ? 16 : 18,
                                color: Colors.white.withOpacity(0.95),
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              '¿Quieres ver Netflix ya? Ingresa tu email para crear una cuenta o reiniciar tu\n'
                              'membresía de Netflix.',
                              textAlign: isMobile ? TextAlign.center : TextAlign.left,
                              style: TextStyle(
                                fontSize: isMobile ? 14 : 16,
                                color: Colors.white70,
                                height: 1.3,
                              ),
                            ),
                            const SizedBox(height: 24),
                            isMobile
                                ? Column(
                                    children: [
                                      _EmailField(controller: _emailCtrl),
                                      const SizedBox(height: 12),
                                      _StartButton(onPressed: _onStartTap),
                                    ],
                                  )
                                : Row(
                                    children: [
                                      Expanded(child: _EmailField(controller: _emailCtrl)),
                                      const SizedBox(width: 12),
                                      _StartButton(onPressed: _onStartTap),
                                    ],
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const _TopBar(),
                ],
              ),
            ),

            // SECCIONES
            _SectionShell(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  _TrendingSection(),     // ListView ✔
                  SizedBox(height: 28),
                  _ReasonsSection(),      // Cards ✔
                  SizedBox(height: 28),
                  _QuickLinksSection(),   // ListTile + Map + Rutas ✔
                  SizedBox(height: 40),
                  _FaqSection(),
                  SizedBox(height: 36),
                  _FooterSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onStartTap() {
    final email = _emailCtrl.text.trim();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(email.isEmpty ? 'Ingresa tu email' : 'Comenzando con: $email'),
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xFFE50914),
    ));
  }
}

// ------------------------- WIDGETS REUTILIZABLES -----------------------------

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isMobile = size.width < 700;

    return SafeArea(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 32, vertical: 8),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black87, Colors.transparent],
          ),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Row(
            children: [
              Text(
                'NETFLIX',
                style: TextStyle(
                  color: const Color(0xFFE50914),
                  fontSize: isMobile ? 22 : 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
              const Spacer(),
              Container(
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  border: Border.all(color: Colors.white30),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.language, size: 18, color: Colors.white),
                    SizedBox(width: 6),
                    Text('Español', style: TextStyle(color: Colors.white)),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_drop_down, color: Colors.white),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                height: 36,
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFFE50914),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text('Iniciar sesión'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmailField extends StatelessWidget {
  final TextEditingController controller;
  const _EmailField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      style: const TextStyle(color: Colors.white, fontSize: 16),
      decoration: const InputDecoration(hintText: 'Email'),
    );
  }
}

class _StartButton extends StatelessWidget {
  final VoidCallback onPressed;
  const _StartButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.arrow_forward),
        label: const Text(
          'Comenzar',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE50914),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
    );
  }
}

class _SectionShell extends StatelessWidget {
  final Widget child;
  const _SectionShell({required this.child});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Stack(
      children: [
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width < 700 ? 16 : 32,
              vertical: 18,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: child,
            ),
          ),
        ),
        Positioned(
          top: 0, left: 0, right: 0,
          child: Container(
            height: 4,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              gradient: LinearGradient(
                colors: [Color(0xFFFF1E61), Color(0xFFE50914), Color(0xFFB21E35)],
                begin: Alignment.centerLeft, end: Alignment.centerRight,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ----------------------------- TENDENCIAS ------------------------------------

class _TrendingSection extends StatelessWidget {
  const _TrendingSection();

  static final List<_Poster> posters = [
    _Poster(title: 'Naruto Shippuden', asset: 'assets/images/naruto.jpg'),
    _Poster(title: 'Huntrix', asset: 'assets/images/huntrix.jpg'),
    _Poster(title: 'One Punch Man', asset: 'assets/images/one punch man.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 700;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        const Text('Tendencias',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
        const SizedBox(height: 16),
        SizedBox(
          height: isMobile ? 240 : 300,
          child: ListView.separated( // ListView ✔
            scrollDirection: Axis.horizontal,
            itemCount: posters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 18),
            itemBuilder: (context, index) {
              final p = posters[index];
              return InkWell(
                onTap: () => Navigator.pushNamed(context, '/detalles'), // navega
                child: _TrendingCard(
                  poster: p,
                  rank: index + 1,
                  width: isMobile ? 200 : 230,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Poster {
  final String title;
  final String asset;
  const _Poster({required this.title, required this.asset});
}

class _TrendingCard extends StatelessWidget {
  final _Poster poster;
  final int rank;
  final double width;

  const _TrendingCard({
    required this.poster,
    required this.rank,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
            width: width,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.5),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: Image.asset(poster.asset, fit: BoxFit.cover),
            ),
          ),
        ),
        Positioned(
          left: 10,
          top: 10,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFFE50914),
              borderRadius: BorderRadius.circular(3),
            ),
            child: const Text('N', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
          ),
        ),
        Positioned(
          left: -10,
          bottom: -8,
          child: _StrokeNumber(number: '$rank', size: width * 0.6),
        ),
      ],
    );
  }
}

class _StrokeNumber extends StatelessWidget {
  final String number;
  final double size;
  const _StrokeNumber({required this.number, required this.size});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Text(
          number,
          style: TextStyle(
            fontSize: size,
            fontWeight: FontWeight.w900,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 8
              ..color = Colors.black,
          ),
        ),
        Text(
          number,
          style: TextStyle(
            fontSize: size,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

// ---------------------- MÁS MOTIVOS PARA UNIRTE (Cards) ----------------------

class _ReasonsSection extends StatelessWidget {
  const _ReasonsSection();

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cross = w < 900 ? 2 : 4;

    final cards = const [
      _ReasonCard(
        icon: Icons.tv_rounded,
        title: 'Disfruta en tu TV',
        desc: 'Smart TV, PlayStation, Xbox, Chromecast y más.',
      ),
      _ReasonCard(
        icon: Icons.download_rounded,
        title: 'Descargas',
        desc: 'Guarda tus series para ver sin conexión.',
      ),
      _ReasonCard(
        icon: Icons.child_care_rounded,
        title: 'Perfiles para niños',
        desc: 'Un espacio hecho para que exploren con seguridad.',
      ),
      _ReasonCard(
        icon: Icons.devices_rounded,
        title: 'Múltiples dispositivos',
        desc: 'Ve en teléfono, tablet, laptop o TV.',
      ),
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: cross,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1.7,
      children: cards,
    );
  }
}

class _ReasonCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;

  const _ReasonCard({required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    // Card ✔
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 28),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(desc, style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------- ENLACES RÁPIDOS (ListTile + Map + Rutas) ----------------

class _QuickLinksSection extends StatelessWidget {
  const _QuickLinksSection({super.key});

  // MAPA: título -> icono (Map ✔)
  static const Map<String, IconData> quick = {
    'Populares hoy': Icons.whatshot_rounded,
    'Seguir viendo': Icons.play_arrow_rounded,
    'Mi lista': Icons.bookmark_border_rounded,
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Enlaces rápidos',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),

        // LISTVIEW con LISTTILE (ListView + ListTile ✔)
        ListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: quick.entries.map((e) {
            return ListTile(
              leading: Icon(e.value, color: Colors.white),
              title: Text(e.key),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, '/detalles'), // Rutas ✔
            );
          }).toList(),
        ),
      ],
    );
  }
}

// --------------------------------- FAQ ---------------------------------------

class _FaqSection extends StatefulWidget {
  const _FaqSection();

  @override
  State<_FaqSection> createState() => _FaqSectionState();
}

class _FaqSectionState extends State<_FaqSection> {
  final items = [
    _FaqItem(
      q: '¿Qué es Netflix?',
      a:
          'Netflix es un servicio de streaming que ofrece una gran variedad de películas, series y documentales premiados en casi cualquier pantalla conectada a internet.\n\n'
          'Todo lo que quieras ver, sin límites ni comerciales, a un costo muy accesible. Siempre hay algo nuevo por descubrir, ¡y todas las semanas se agregan más películas y series!',
    ),
    _FaqItem(
      q: '¿Cuánto cuesta Netflix?',
      a:
          'El precio depende del plan que elijas y puede cambiar por región. En Perú, desde S/ 28.90 al mes. Cancela cuando quieras.',
    ),
    _FaqItem(
      q: '¿Dónde puedo ver Netflix?',
      a:
          'Ve cuando quieras, en cualquier dispositivo con la app de Netflix: teléfono, tablet, Smart TV, laptop o consola.',
    ),
    _FaqItem(
      q: '¿Puedo cancelar?',
      a: 'Sí. Cancela online cuando quieras, sin cargos por cancelación.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 700;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Preguntas frecuentes',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, i) {
            final item = items[i];
            return Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF2D2D2D),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.white24, width: 1),
                ),
                child: ExpansionTile(
                  tilePadding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 12 : 18, vertical: isMobile ? 6 : 8),
                  childrenPadding:
                      EdgeInsets.symmetric(horizontal: isMobile ? 12 : 18, vertical: 12),
                  title: Text(item.q,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  trailing: const Icon(Icons.add, color: Colors.white),
                  collapsedShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(item.a, style: const TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 22),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: LayoutBuilder(builder: (context, c) {
              final isNarrow = c.maxWidth < 560;
              return isNarrow
                  ? Column(
                      children: const [
                        _EmailBelowFaq(),
                        SizedBox(height: 12),
                        _ComenzarBelowFaq(),
                      ],
                    )
                  : Row(
                      children: const [
                        Expanded(child: _EmailBelowFaq()),
                        SizedBox(width: 12),
                        _ComenzarBelowFaq(),
                      ],
                    );
            }),
          ),
        ),
      ],
    );
  }
}

class _EmailBelowFaq extends StatelessWidget {
  const _EmailBelowFaq();

  @override
  Widget build(BuildContext context) {
    return const TextField(decoration: InputDecoration(hintText: 'Email'));
  }
}

class _ComenzarBelowFaq extends StatelessWidget {
  const _ComenzarBelowFaq();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.arrow_forward),
        label: const Text('Comenzar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE50914),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
    );
  }
}

class _FaqItem {
  final String q;
  final String a;
  _FaqItem({required this.q, required this.a});
}

// -------------------------------- FOOTER -------------------------------------

class _FooterSection extends StatelessWidget {
  const _FooterSection();

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 700;

    final links = [
      'Preguntas frecuentes',
      'Centro de ayuda',
      'Cuenta',
      'Prensa',
      'Relaciones con inversionistas',
      'Empleo',
      'Canjear tarjetas de regalo',
      'Formas de ver',
      'Términos de uso',
      'Privacidad',
      'Información corporativa',
      'Preferencias de cookies',
      'Solo en Netflix',
      'Contáctanos',
      'Prueba de velocidad',
      'Avisos legales',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Wrap(
          spacing: 6,
          runSpacing: 10,
          children: [
            const Text('¿Preguntas? Llama al ',
                style: TextStyle(color: Colors.white70, fontSize: 14)),
            TextButton(onPressed: () {}, child: const Text('0 800 55821')),
          ],
        ),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, c) {
            final cols = c.maxWidth < 600
                ? 2
                : c.maxWidth < 900
                    ? 3
                    : 4;
            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: cols,
              childAspectRatio: 6,
              children: links
                  .map((t) => Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(onPressed: () {}, child: Text(t)),
                      ))
                  .toList(),
            );
          },
        ),
        const SizedBox(height: 8),
        Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.black,
            border: Border.all(color: Colors.white30),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.language, size: 18, color: Colors.white),
              SizedBox(width: 6),
              Text('Español', style: TextStyle(color: Colors.white)),
              SizedBox(width: 4),
              Icon(Icons.arrow_drop_down, color: Colors.white),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text('Netflix Perú', style: TextStyle(color: Colors.white70)),
        SizedBox(height: isMobile ? 24 : 32),
      ],
    );
  }
}

// ------------------------------ RUTA EJEMPLO ---------------------------------

class _DetallesScreen extends StatelessWidget {
  const _DetallesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalles')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Esta es una pantalla de ejemplo para demostrar navegación por rutas.\n'
            'Puedes llegar aquí desde un póster de Tendencias o un ListTile.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
