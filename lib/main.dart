import 'package:flutter/material.dart';

void main() {
  runApp(const Kalkulator());
}

class Kalkulator extends StatelessWidget {
  const Kalkulator({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: TampilanKalkulator(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TampilanKalkulator extends StatefulWidget {
  const TampilanKalkulator({super.key});

  @override
  State<TampilanKalkulator> createState() => _TampilanKalkulatorState();
}

class _TampilanKalkulatorState extends State<TampilanKalkulator> {
  final _bbController = TextEditingController();
  final _tbController = TextEditingController();

  double? scoreBMI;
  String kategori = "Masukkan datanya dulu";
  String? _gender = "Pria"; // default

  void HitungBMI() {
    double berat = double.tryParse(_bbController.text) ?? 0;
    double tinggi = double.tryParse(_tbController.text) ?? 0;

    setState(() {
      if (berat > 0 && tinggi > 0) {
        double bmi = berat / ((tinggi / 100) * (tinggi / 100));
        scoreBMI = bmi;

        // Kategori berbeda antara pria dan wanita
        if (_gender == "Pria") {
          if (bmi < 18.5) {
            kategori = "Kurus (Pria)";
          } else if (bmi < 25) {
            kategori = "Normal (Pria)";
          } else if (bmi < 30) {
            kategori = "Gemuk (Pria)";
          } else {
            kategori = "Obesitas (Pria)";
          }
        } else {
          if (bmi < 18) {
            kategori = "Kurus (Wanita)";
          } else if (bmi < 24) {
            kategori = "Normal (Wanita)";
          } else if (bmi < 29) {
            kategori = "Gemuk (Wanita)";
          } else {
            kategori = "Obesitas (Wanita)";
          }
        }
      } else {
        scoreBMI = null;
        kategori = "Data yang diinputkan salah";
      }
    });
  }

  void ResetData() {
    setState(() {
      _bbController.clear();
      _tbController.clear();
      scoreBMI = null;
      kategori = "Masukkan datanya dulu";
      _gender = "Pria";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text("Kalkulator BMI"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Masukkan Data Anda",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Input Berat Badan
            TextField(
              controller: _bbController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Berat Badan (kg)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // Input Tinggi Badan
            TextField(
              controller: _tbController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Tinggi Badan (cm)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // Pilihan Gender
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Jenis Kelamin: "),
                Radio<String>(
                  value: "Pria",
                  groupValue: _gender,
                  onChanged: (value) {
                    setState(() => _gender = value);
                  },
                ),
                const Text("Pria"),
                Radio<String>(
                  value: "Wanita",
                  groupValue: _gender,
                  onChanged: (value) {
                    setState(() => _gender = value);
                  },
                ),
                const Text("Wanita"),
              ],
            ),
            const SizedBox(height: 15),

            // Tombol Aksi
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: HitungBMI,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                  child: const Text("Hitung BMI"),
                ),
                const SizedBox(width: 15),
                ElevatedButton(
                  onPressed: ResetData,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                  child: const Text("Reset"),
                ),
              ],
            ),
            const SizedBox(height: 25),

            // Hasil
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              color: Colors.white,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      "Hasil BMI Anda",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.blueAccent.shade700,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      scoreBMI?.toStringAsFixed(1) ?? "-",
                      style: const TextStyle(
                          fontSize: 40, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      kategori,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
