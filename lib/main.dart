import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const KalkulatorBangunRuangApp());
}

class KalkulatorBangunRuangApp extends StatelessWidget {
  const KalkulatorBangunRuangApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator Volume Bangun Ruang',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellow),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Volume Bangun Ruang'),
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Kubus'),
              Tab(text: 'Tabung'),
              Tab(text: 'Kerucut'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            KubusCalculator(),
            TabungCalculator(),
            KerucutCalculator(),
          ],
        ),
      ),
    );
  }
}

// 1. KALKULATOR VOLUME KUBUS
class KubusCalculator extends StatefulWidget {
  const KubusCalculator({Key? key}) : super(key: key);

  @override
  State<KubusCalculator> createState() => _KubusCalculatorState();
}

class _KubusCalculatorState extends State<KubusCalculator> {
  final TextEditingController _sisiController = TextEditingController();
  String _hasil = '';

  void _hitungVolume() {
    double? sisi = double.tryParse(_sisiController.text);
    if (sisi != null) {
      double volume = sisi * sisi * sisi;
      setState(() {
        _hasil = 'Volume: ${volume.toStringAsFixed(2)} cm³';
      });
    } else {
      setState(() {
        _hasil = 'Masukkan angka yang valid';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Image.asset(
          'assets/kubus.png',
          height: 150,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 20),

        TextField(
          controller: _sisiController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Panjang Sisi (s)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _hitungVolume,
          child: const Text('Hitung Volume'),
        ),
        const SizedBox(height: 20),
        Text(_hasil,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center),
      ],
    );
  }
}

// 2. KALKULATOR VOLUME TABUNG
class TabungCalculator extends StatefulWidget {
  const TabungCalculator({Key? key}) : super(key: key);

  @override
  State<TabungCalculator> createState() => _TabungCalculatorState();
}

class _TabungCalculatorState extends State<TabungCalculator> {
  final TextEditingController _jariController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  String _hasil = '';

  void _hitungVolume() {
    double? r = double.tryParse(_jariController.text);
    double? t = double.tryParse(_tinggiController.text);

    if (r != null && t != null) {
      double volume = (22 / 7) * (r * r) * t;
      setState(() {
        _hasil = 'Volume: ${volume.toStringAsFixed(2)} cm³';
      });
    } else {
      setState(() {
        _hasil = 'Masukkan angka yang valid';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Image.asset(
          'assets/tabung.png',
          height: 150,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 20),
        // -----------------------
        TextField(
          controller: _jariController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Jari-jari (r)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _tinggiController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Tinggi (t)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _hitungVolume,
          child: const Text('Hitung Volume'),
        ),
        const SizedBox(height: 20),
        Text(_hasil,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center),
      ],
    );
  }
}

// 3. KALKULATOR VOLUME KERUCUT
class KerucutCalculator extends StatefulWidget {
  const KerucutCalculator({Key? key}) : super(key: key);

  @override
  State<KerucutCalculator> createState() => _KerucutCalculatorState();
}

class _KerucutCalculatorState extends State<KerucutCalculator> {
  final TextEditingController _jariController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  String _hasil = '';

  void _hitungVolume() {
    double? r = double.tryParse(_jariController.text);
    double? t = double.tryParse(_tinggiController.text);

    if (r != null && t != null) {
      double volume = (1.0 / 3.0) * (22 / 7) * (r * r) * t;
      setState(() {
        _hasil = 'Volume: ${volume.toStringAsFixed(2)} cm³';
      });
    } else {
      setState(() {
        _hasil = 'Masukkan angka yang valid';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Image.asset(
          'assets/kerucut.png',
          height: 150,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 20),
        // -----------------------
        TextField(
          controller: _jariController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Jari-jari (r)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _tinggiController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Tinggi (t)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _hitungVolume,
          child: const Text('Hitung Volume'),
        ),
        const SizedBox(height: 20),
        Text(_hasil,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center),
      ],
    );
  }
}