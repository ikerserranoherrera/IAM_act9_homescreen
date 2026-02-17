import 'package:flutter/material.dart';

void main() => runApp(const MiHomeApp());

class MiHomeApp extends StatelessWidget {
  const MiHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaInicio(),
    );
  }
}

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Imagen de Fondo
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://picsum.photos/id/10/800/1200'), 
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(color: Colors.black.withOpacity(0.3)),

          // 2. Contenido de los Widgets
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Column(
                children: [
                  // FILA 1: Calendario y Clima
                  Expanded(
                    child: Row(
                      children: [
                        _widgetContenedor(
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('FEB 2026', style: TextStyle(color: Colors.white70, fontSize: 12)),
                              Text('17', style: TextStyle(color: Colors.white, fontSize: 45, fontWeight: FontWeight.bold)),
                              Text('MAR', style: TextStyle(color: Colors.white70, fontSize: 12)),
                            ],
                          ),
                        ),
                        _widgetContenedor(
                          color: Colors.transparent, 
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text('17°', style: TextStyle(color: Colors.white, fontSize: 40)),
                                  Icon(Icons.wb_sunny, color: Colors.yellow, size: 30),
                                ],
                              ),
                              Text('Ciudad Juárez', style: TextStyle(color: Colors.white, fontSize: 14)),
                              SizedBox(height: 10),
                              Text('8:25', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w300)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // FILA 2: Batería e Imagen (Chiapaneco)
                  Expanded(
                    child: Row(
                      children: [
                        _widgetContenedor(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _progresoCircular('89', Icons.battery_std),
                              _progresoCircular('90', Icons.headphones),
                            ],
                          ),
                        ),
                        _widgetContenedor(
                          padding: 0,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(25),
                            child: Image.network(
                              'https://raw.githubusercontent.com/ikerserranoherrera/imagebes-para-flutter-6I-11-02-26/refs/heads/main/chiapaneco.jpg', 
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // FILA 3: Almacenamiento y Aplicaciones
                  Expanded(
                    child: Row(
                      children: [
                        _widgetContenedor(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const CircleAvatar(
                                backgroundColor: Colors.blueAccent,
                                child: Icon(Icons.cleaning_services, color: Colors.white),
                              ),
                              const SizedBox(height: 15),
                              _barraProgreso('79,1 GB', Colors.cyan),
                              const SizedBox(height: 8),
                              _barraProgreso('5,4 GB', Colors.indigoAccent),
                            ],
                          ),
                        ),
                        // BLOQUE DE LAS 4 APLICACIONES (Sustituye al SizedBox anterior)
                        Expanded(
                          child: GridView.count(
                            crossAxisCount: 2,
                            padding: const EdgeInsets.all(10),
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            physics: const NeverScrollableScrollPhysics(),
                            children: [
                              _iconoAppSimple(Icons.music_note, Colors.black), 
                              _iconoAppSimple(Icons.camera_alt, Colors.white70),
                              _iconoAppSimple(Icons.star, Colors.yellow),
                              _iconoAppSimple(Icons.phone, Colors.blue),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGETS REUTILIZABLES ---

  Widget _widgetContenedor({required Widget child, Color? color, double padding = 15}) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(10),
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          color: color ?? Colors.black.withOpacity(0.7),
          borderRadius: BorderRadius.circular(30),
        ),
        child: child,
      ),
    );
  }

  Widget _iconoAppSimple(IconData icono, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Icon(icono, color: color, size: 30),
    );
  }

  Widget _progresoCircular(String valor, IconData icono) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 50, height: 50,
              child: CircularProgressIndicator(value: double.parse(valor)/100, color: Colors.greenAccent, strokeWidth: 6, backgroundColor: Colors.white10),
            ),
            Icon(icono, color: Colors.white, size: 18),
          ],
        ),
        const SizedBox(height: 5),
        Text(valor, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }

  Widget _barraProgreso(String texto, Color color) {
    return Container(
      height: 25,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Icon(Icons.pie_chart, size: 12, color: Colors.white),
          Text(texto, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}