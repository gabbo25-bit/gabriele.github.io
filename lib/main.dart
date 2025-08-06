import 'package:flutter/material.dart';

void main() {
  runApp(FighissimoSite());
}

class FighissimoSite extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sito Fighissimo Flutter',
      theme: ThemeData(
        fontFamily: 'Montserrat',
        brightness: Brightness.dark,
        primaryColor: Color(0xFF3A86FF),
        hintColor: Color(0xFFFF006E),
        scaffoldBackgroundColor: Color(0xFF22223B),
      ),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  final sections = ["Home", "Chi siamo", "Servizi", "Contatti"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: AnimatedNavBar(sections: sections),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeroSection(),
            AboutSection(),
            ServicesSection(),
            ContactSection(),
            FooterSection(),
          ],
        ),
      ),
    );
  }
}

class AnimatedNavBar extends StatelessWidget {
  final List<String> sections;

  AnimatedNavBar({required this.sections});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).primaryColor.withOpacity(0.9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            'FighissimoSite',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
          ...sections.map(
            (section) => MouseRegion(
              cursor: SystemMouseCursors.click,
              child: AnimatedContainer(
                duration: Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                margin: EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  section,
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF3A86FF), Color(0xFFFF006E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Benvenuto su FighissimoSite!',
              style: TextStyle(
                fontSize: 44,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    color: Colors.black45,
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Il sito Flutter più bello e moderno.',
              style: TextStyle(fontSize: 22, color: Colors.white70),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFFBE0B),
                padding: EdgeInsets.symmetric(horizontal: 36, vertical: 18),
                shape: StadiumBorder(),
              ),
              onPressed: () {},
              child: Text(
                'Scopri di più',
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AboutSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 50, horizontal: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Chi siamo',
            style: TextStyle(
              fontSize: 32,
              color: Theme.of(context).colorScheme.secondary,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 18),
          Text(
            'Siamo un team appassionato di Flutter che crea siti web moderni e accattivanti. Il nostro obiettivo è portare il design e la funzionalità al massimo livello!',
            style: TextStyle(fontSize: 18, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

class ServicesSection extends StatelessWidget {
  final services = [
    {'title': 'Web Design', 'icon': Icons.web},
    {'title': 'Flutter App', 'icon': Icons.phone_android},
    {'title': 'UI/UX', 'icon': Icons.design_services},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 50, horizontal: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Servizi',
            style: TextStyle(
              fontSize: 32,
              color: Theme.of(context).colorScheme.secondary,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children:
                services.map((service) {
                  return Card(
                    color: Color(0xFF22223B),
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Container(
                      width: 180,
                      height: 180,
                      padding: EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            service['icon'] as IconData,
                            size: 48,
                            color: Theme.of(context).primaryColor,
                          ),
                          SizedBox(height: 16),
                          Text(
                            service['title']?.toString() ?? '',
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
          ),
        ],
      ),
    );
  }
}

class ContactSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 50, horizontal: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Contatti',
            style: TextStyle(
              fontSize: 32,
              color: Theme.of(context).colorScheme.secondary,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 18),
          Text(
            'Scrivici per collaborare o richiedere informazioni!',
            style: TextStyle(fontSize: 18, color: Colors.white70),
          ),
          SizedBox(height: 18),
          Row(
            children: [
              Icon(Icons.email, color: Theme.of(context).primaryColor),
              SizedBox(width: 10),
              Text(
                'info@fighissimosite.it',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class FooterSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFF3A86FF),
      padding: EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Text(
          '© 2025 FighissimoSite. Tutti i diritti riservati.',
          style: TextStyle(color: Colors.white70, fontSize: 14),
        ),
      ),
    );
  }
}
