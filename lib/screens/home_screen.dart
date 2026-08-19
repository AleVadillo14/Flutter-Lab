import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      // =========================
      // APP BAR
      // =========================
      appBar: AppBar(
        title: const Text(
          "Inicio",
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
      // DRAWER
      // =========================
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(
                top: 55,
                bottom: 25,
                left: 20,
                right: 20,
              ),
              decoration: const BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
              child: const Column(
                children: [
                  CircleAvatar(
                    radius: 38,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.flutter_dash,
                      size: 45,
                      color: Colors.deepPurple,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Flutter Lab 🤍",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Menú principal",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // =========================
            // INICIO
            // =========================
            ListTile(
              leading: const Icon(
                Icons.home_rounded,
                color: Colors.deepPurple,
              ),
              title: const Text(
                "Inicio",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, "home");
              },
            ),

            // =========================
            // CONTADOR
            // =========================
            ListTile(
              leading: const Icon(
                Icons.add_circle_rounded,
                color: Colors.deepPurple,
              ),
              title: const Text(
                "Contador",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, "counter");
              },
            ),

            // =========================
            // LISTA
            // =========================
            ListTile(
              leading: const Icon(
                Icons.list_alt_rounded,
                color: Colors.deepPurple,
              ),
              title: const Text(
                "Lista",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, "listview");
              },
            ),

            // =========================
            // AVATAR
            // =========================
            ListTile(
              leading: const Icon(
                Icons.account_circle_rounded,
                color: Colors.deepPurple,
              ),
              title: const Text(
                "Mi Perfil",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, "avatar");
              },
            ),

            const Spacer(),

            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                "AVR",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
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
              // ICONO PRINCIPAL
              // =========================
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.flutter_dash,
                  size: 70,
                  color: Colors.deepPurple,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "¡Bienvenid@!",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Descubre, experimenta y diviértete",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 35),

              // =========================
              // BOTÓN CONTADOR
              // =========================
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, "counter");
                  },
                  icon: const Icon(
                    Icons.add_circle_outline,
                    size: 26,
                  ),
                  label: const Text(
                    "Ir al Contador",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // =========================
              // BOTÓN LISTA
              // =========================
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, "listview");
                  },
                  icon: const Icon(
                    Icons.list_alt_rounded,
                    size: 26,
                  ),
                  label: const Text(
                    "Ir a la Lista",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.deepPurple,
                    elevation: 3,
                    side: const BorderSide(
                      color: Colors.deepPurple,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // =========================
              // BOTÓN AVATAR
              // =========================
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, "avatar");
                  },
                  icon: const Icon(
                    Icons.account_circle_rounded,
                    size: 26,
                  ),
                  label: const Text(
                    "Mi Perfil",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.deepPurple,
                    elevation: 3,
                    side: const BorderSide(
                      color: Colors.deepPurple,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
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