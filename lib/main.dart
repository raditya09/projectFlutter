// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title: const Text('Hello World'),
//         ),
//         body: const Center(
//           child: Text(
//             'Hello, World',
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFEDE7D1), // warna cream atas
              Color(0xFFFFD600), // kuning tengah
              Color(0xFFB8860B), // coklat bawah
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              /// CONTEN TENGAH
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  /// LOGO (Ganti dengan Image.asset jika punya gambar)
                  const Icon(
                    Icons.coffee,
                    size: 90,
                    color: Colors.brown,
                  ),

                  const SizedBox(height: 20),

                  /// NAMA BRAND
                  const Text(
                    "Netty Zen",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'cursive',
                      color: Colors.brown,
                    ),
                  ),

                  const Text(
                    "Cafe",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w600,
                      color: Colors.brown,
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// WELCOME TEXT
                  const Text(
                    "Welcome",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "NettyZen Coffee nongkrong dan\nngopi santuy",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),

              /// TOMBOL PANAH BAWAH
              Positioned(
                bottom: 30,
                right: 20,
                child: IconButton(
                  onPressed: () {
                    // Aksi pindah halaman
                  },
                  icon: const Icon(
                    Icons.arrow_forward_ios,
                    size: 18,
                    color: Colors.black54,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
