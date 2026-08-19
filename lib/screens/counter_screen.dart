import 'package:flutter/material.dart';

// This project was created by: Alew VR

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      // =========================
      // APP BAR
      // =========================
      appBar: AppBar(
        title: const Text(
          "Contador",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      // =========================
      // BODY
      // =========================
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // =========================
              // ICONO + TÍTULO
              // =========================
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.add_circle_outline_rounded,
                      size: 38,
                      color: Colors.deepPurple,
                    ),
                  ),

                  const SizedBox(width: 15),

                  const Text(
                    "Mi contador",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // =========================
              // TARJETA DEL CONTADOR
              // =========================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 35,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Valor del contador
                    Text(
                      "$counter",
                      style: const TextStyle(
                        fontSize: 70,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),

                    const SizedBox(height: 5),

                    // Click / Clicks
                    Text(
                      counter == 1 ? "Click" : "Clicks",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              // =========================
              // BOTONES
              // =========================
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  // =========================
                  // RESTAR
                  // =========================
                  SizedBox(
                    width: 65,
                    height: 65,
                    child: FloatingActionButton(
                      heroTag: "minusButton",
                      onPressed: () {
                        setState(() {
                          if (counter > 0) {
                            counter = counter - 1;
                          }
                        });
                      },
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.deepPurple,
                      elevation: 4,
                      child: const Icon(
                        Icons.remove_rounded,
                        size: 30,
                      ),
                    ),
                  ),

                  const SizedBox(width: 25),

                  // =========================
                  // SUMAR
                  // =========================
                  SizedBox(
                    width: 75,
                    height: 75,
                    child: FloatingActionButton(
                      heroTag: "plusButton",
                      onPressed: () {
                        setState(() {
                          counter = counter + 1;
                        });
                      },
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      elevation: 6,
                      child: const Icon(
                        Icons.add_rounded,
                        size: 35,
                      ),
                    ),
                  ),

                  const SizedBox(width: 25),

                  // =========================
                  // REINICIAR
                  // =========================
                  SizedBox(
                    width: 65,
                    height: 65,
                    child: FloatingActionButton(
                      heroTag: "resetButton",
                      onPressed: () {
                        setState(() {
                          counter = 0;
                        });
                      },
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.deepPurple,
                      elevation: 4,
                      child: const Icon(
                        Icons.refresh_rounded,
                        size: 28,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}