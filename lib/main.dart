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
      home: TMBPage(),
    );
  }
}

class TMBPage extends StatefulWidget {
  const TMBPage({super.key});

  @override
  State<TMBPage> createState() => _TMBPageState();
}

class _TMBPageState extends State<TMBPage> {
  final idadeController = TextEditingController();
  final pesoController = TextEditingController();
  final alturaController = TextEditingController();

  String genero = "Masculino";
  double fatorAtividade = 1.2;
  double resultado = 0;

  void calcular() {
    double idade = double.tryParse(idadeController.text) ?? 0;
    double peso = double.tryParse(pesoController.text) ?? 0;
    double altura = double.tryParse(alturaController.text) ?? 0;

    double tmb;

    if (genero == "Masculino") {
      tmb =
          fatorAtividade * (66 + (13.7 * peso) + (5 * altura) - (6.8 * idade));
    } else {
      tmb =
          fatorAtividade *
          (655 + (9.6 * peso) + (1.8 * altura) - (4.7 * idade));
    }

    setState(() {
      resultado = tmb;
    });
  }

  Widget campo(String label, String hint, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(110, 156, 161, 241),
      appBar: AppBar(
        title: const Text("Calculadora TMB"),
        actions: const [Icon(Icons.settings)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    campo("Idade", "Ex: 20", idadeController),
                    campo("Peso em kg", "Ex: 60", pesoController),
                    campo("Altura em cm", "Ex: 185", alturaController),

                    const SizedBox(height: 10),

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Selecione o gênero:",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                    Row(
                      children: [
                        Radio(
                          value: "Masculino",
                          groupValue: genero,
                          onChanged: (value) {
                            setState(() => genero = value!);
                          },
                        ),
                        const Text("Masculino"),
                        Radio(
                          value: "Feminino",
                          groupValue: genero,
                          onChanged: (value) {
                            setState(() => genero = value!);
                          },
                        ),
                        const Text("Feminino"),
                      ],
                    ),

                    const SizedBox(height: 10),

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Nível de atividade física:",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                    DropdownButtonFormField<double>(
                      value: fatorAtividade,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 1.2,
                          child: Text(
                            "Sedentários (pouco ou nenhum exercício)",
                          ),
                        ),
                        DropdownMenuItem(
                          value: 1.375,
                          child: Text(
                            "Levemente ativo (exercício leve 1 a 3 dias por semana)",
                          ),
                        ),
                        DropdownMenuItem(
                          value: 1.55,
                          child: Text(
                            "Moderadamente ativo (exercício moderado fez esportes 3 a 5 dias por semana)",
                          ),
                        ),
                        DropdownMenuItem(
                          value: 1.725,
                          child: Text(
                            "Altamente ativo (exercício pesado de 5 a 6 dias por semana)",
                          ),
                        ),
                        DropdownMenuItem(
                          value: 1.9,
                          child: Text(
                            "Extremamente ativo (exercício pesado diariamente e até 2 vezes por dia)",
                          ),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() => fatorAtividade = value!);
                      },
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: calcular,
                        child: const Text("CALCULAR"),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      "Resultado TMB:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "${resultado.toStringAsFixed(0)} kcal/dia",
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text("Clique para calcular"),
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
