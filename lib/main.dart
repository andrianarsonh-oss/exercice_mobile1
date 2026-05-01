import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Devoir Mobile',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const ExercicePage(),
    );
  }
}

class ExercicePage extends StatefulWidget {
  const ExercicePage({super.key});

  @override
  State<ExercicePage> createState() => _ExercicePageState();
}

class _ExercicePageState extends State<ExercicePage> {
  String resultat1 = "";
  String resultat2 = "";
  String resultat3 = "";

  final List<int> liste1 = [1, 3, 2, 3, 4, 3, 5, 2, 3];
  final String texte2 = "aBcD1234!@#";
  final List<int> liste3 = [10, 5, 20, 25, 15, 30];

  // Exercice 1: Nombre le plus fréquent
  void exercice1() {
    Map<int, int> frequency = {};
    for (int number in liste1) {
      frequency[number] = (frequency[number] ?? 0) + 1;
    }
    int mostFrequent = liste1[0];
    int maxCount = 0;
    frequency.forEach((number, count) {
      if (count > maxCount) {
        maxCount = count;
        mostFrequent = number;
      }
    });
    setState(() {
      resultat1 = "Plus fréquent: $mostFrequent (apparaît $maxCount fois)";
    });
  }

  // Exercice 2: Inverser casse et ordre des chiffres
  void exercice2() {
    List<String> chars = texte2.split('');
    
    // Inverser la casse
    for (int i = 0; i < chars.length; i++) {
      if (RegExp(r'[A-Z]').hasMatch(chars[i])) {
        chars[i] = chars[i].toLowerCase();
      } else if (RegExp(r'[a-z]').hasMatch(chars[i])) {
        chars[i] = chars[i].toUpperCase();
      }
    }
    
    // Extraire et inverser les chiffres
    List<int> digitPositions = [];
    List<String> digits = [];
    for (int i = 0; i < chars.length; i++) {
      if (RegExp(r'[0-9]').hasMatch(chars[i])) {
        digitPositions.add(i);
        digits.add(chars[i]);
      }
    }
    
    List<String> reversedDigits = digits.reversed.toList();
    for (int i = 0; i < digitPositions.length; i++) {
      chars[digitPositions[i]] = reversedDigits[i];
    }
    
    setState(() {
      resultat2 = "Résultat: ${chars.join('')}";
    });
  }

  // Exercice 3: Plus grande différence consécutive
  void exercice3() {
    int maxDiff = 0;
    for (int i = 0; i < liste3.length - 1; i++) {
      int diff = (liste3[i + 1] - liste3[i]).abs();
      if (diff > maxDiff) maxDiff = diff;
    }
    setState(() {
      resultat3 = "Différence maximale: $maxDiff";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Devoir Mobile - Exercices Dart'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Exercice 1
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '📌 Exercice 1: Nombre le plus fréquent',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text('Liste: $liste1'),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: exercice1,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Trouver le plus fréquent'),
                    ),
                    const SizedBox(height: 10),
                    if (resultat1.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          resultat1,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Exercice 2
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '📌 Exercice 2: Inverser casse + inverser chiffres',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text('Entrée: "$texte2"'),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: exercice2,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Transformer'),
                    ),
                    const SizedBox(height: 10),
                    if (resultat2.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          resultat2,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Exercice 3
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '📌 Exercice 3: Plus grande différence consécutive',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text('Liste: $liste3'),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: exercice3,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Calculer différence max'),
                    ),
                    const SizedBox(height: 10),
                    if (resultat3.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          resultat3,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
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