import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const KartuNama());
}

class KartuNama extends StatelessWidget {
  const KartuNama({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Tugas2",
      debugShowCheckedModeBanner: false,
      home: KartuNamaScreen(),
    );
  }
}

class KartuNamaScreen extends StatelessWidget {
  const KartuNamaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage('images/image.JPG'),
            ),
            const SizedBox(height: 25),
            Text(
              "Raden Muhammad Kahfi Iskandar",
              style: GoogleFonts.prata(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "ANALISIS DAN PROGRAMER",
              style: GoogleFonts.prata(
                fontSize: 15,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20, width: 200, child: Divider(thickness: 2)),
            Card(
              margin: EdgeInsets.symmetric(horizontal: 35, vertical: 5),
              child: ListTile(
                leading: Icon(Icons.phone),
                title: Text("0877-9208-1901"),
              ),
            ),
            Card(
              margin: EdgeInsets.symmetric(horizontal: 35, vertical: 5),
              child: ListTile(
                leading: Icon(Icons.email),
                title: Text("kahfiiskandar90@gmail.com"),
              ),
            ),
            Card(
              margin: EdgeInsets.symmetric(horizontal: 35, vertical: 5),
              child: InkWell(
                onTap: () async {
                  final Uri url = Uri.parse(
                    'https://www.instagram.com/rmkahfii/',
                  );
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                  } else {
                    throw 'tidak dapat membuka $url';
                  }
                },
                child: const ListTile(
                  leading: Icon(FontAwesomeIcons.instagram),
                  title: Text("rmkahfii  =>  klik"),
                ),
              ),
            ),
            Card(
              margin: EdgeInsets.symmetric(horizontal: 35, vertical: 5),
              child: ListTile(
                leading: Icon(FontAwesomeIcons.addressBook),
                title: Text("JL. Mangunsarkoro No:900"),
              ),
            ),
            Card(
              margin: EdgeInsets.symmetric(horizontal: 35, vertical: 5),
              child: InkWell(
                onTap: () async {
                  final Uri url = Uri.parse('https://github.com/rmkahfii');
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                  } else {
                    throw 'tidak dapat membuka $url';
                  }
                },
                child: const ListTile(
                  leading: Icon(FontAwesomeIcons.github),
                  title: Text("rmkahfii  => klik"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
