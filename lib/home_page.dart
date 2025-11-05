import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final secondaryTextColor = Colors.grey.shade800;
    final primaryTextColor = Colors.white;

    return Scaffold(
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Stack(
            children: [
              //Título
              Align(
                alignment: const Alignment(0, -1),
                child: Padding(
                  padding: const EdgeInsets.only(top: 100),
                  child: Text(
                    'CuidaDor',
                    style: GoogleFonts.oswald(
                      color: primaryTextColor,
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              //Campo Usuário
              Align(
                alignment: const Alignment(-0.72, -0.12),
                child: const Text(
                  'Usuário',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
              Align(
                alignment: const Alignment(0, -0.04),
                child: SizedBox(
                  width: 300,
                  child: TextFormField(
                    controller: _userController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: secondaryTextColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),

              //Campo Senha
              Align(
                alignment: const Alignment(-0.72, 0.09),
                child: const Text(
                  'Senha',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
              Align(
                alignment: const Alignment(0, 0.18),
                child: SizedBox(
                  width: 300,
                  child: TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: secondaryTextColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),

              //Botões
              Align(
                alignment: const Alignment(-0.67, 0.36),
                child: ElevatedButton(
                  onPressed: () {
                    print('Botão CADASTRAR pressionado');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: secondaryTextColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    fixedSize: const Size(120, 40),
                  ),
                  child: Text(
                    'CADASTRAR',
                    style: GoogleFonts.interTight(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: const Alignment(0.64, 0.36),
                child: ElevatedButton(
                  onPressed: () {
                    print('Botão ENTRAR pressionado');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: secondaryTextColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    fixedSize: const Size(120, 40),
                  ),
                  child: Text(
                    'ENTRAR',
                    style: GoogleFonts.interTight(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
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