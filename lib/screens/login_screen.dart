import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  // Key validasi form
  final _formKey = GlobalKey<FormState>();

  // Controller input
  final emailController = TextEditingController();
  final passwordController =
      TextEditingController();

  // State
  bool isLoading = false;
  bool isPasswordVisible = false;

  // Membersihkan memory
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // Function login
  Future<void> login() async {

    // Validasi form
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => isLoading = true);

    // Simulasi loading
    await Future.delayed(
      const Duration(seconds: 2),
    );

    // Login dummy
    if (emailController.text ==
            'admin@test.com' &&
        passwordController.text ==
            'Admin123') {

      if (!mounted) return;

      Navigator.pushReplacementNamed(
        context,
        '/dashboard',
        arguments: {
          'name': 'Admin Showroom',
        },
      );

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content:
              Text('Email atau Password Salah'),
          backgroundColor: Colors.red,
        ),
      );
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFF5F5F5),

      body: Center(

        child: SingleChildScrollView(

          child: Container(

            margin:
                const EdgeInsets.all(20),

            width: 1000,
            height: 550,

            decoration: BoxDecoration(

              color: Colors.white,

              borderRadius:
                  BorderRadius.circular(25),

              boxShadow: const [
                BoxShadow(
                  blurRadius: 10,
                  color: Colors.black12,
                ),
              ],
            ),

            child: Row(
              children: [

                // ========================
                // BAGIAN GAMBAR
                // ========================
                Expanded(

                  child: ClipRRect(

                    borderRadius:
                        const BorderRadius.only(
                      topLeft:
                          Radius.circular(25),
                      bottomLeft:
                          Radius.circular(25),
                    ),

                    child: Stack(
                      fit: StackFit.expand,

                      children: [

                        // Background gambar
                        Image.asset(
                          'assets/images/car.jpg',
                          fit: BoxFit.cover,
                        ),

                        // Overlay gelap
                        Container(
                          color: Colors.black38,
                        ),

                        // Text di atas gambar
                        const Padding(
                          padding:
                              EdgeInsets.all(25),

                          child: Column(
                            mainAxisAlignment:
                                MainAxisAlignment.end,

                            crossAxisAlignment:
                                CrossAxisAlignment.start,

                            children: [

                              Text(
                                'WELCOME TO CAR SHOWROOM',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),

                              SizedBox(height: 5),

                              Text(
                                'Car Showroom Application',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 10),

                              Text(
                                'Temukan mobil impian Anda.',
                                style: TextStyle(
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ========================
                // BAGIAN FORM LOGIN
                // ========================
                Expanded(

                  child: Padding(
                    padding:
                        const EdgeInsets.all(40),

                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,

                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        const SizedBox(height: 20),

                        const Text(
                          'Welcome Back',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          'Login untuk masuk ke dashboard showroom.',
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 35),

                        // FORM
                        Form(
                          key: _formKey,

                          child: Column(
                            children: [

                              // Email
                              CustomTextField(
                                controller:
                                    emailController,
                                label: 'Email',
                                validator:
                                    Validators
                                        .validateEmail,
                              ),

                              const SizedBox(height: 20),

                              // Password
                              CustomTextField(

                                controller:
                                    passwordController,

                                label: 'Password',

                                obscureText:
                                    !isPasswordVisible,

                                validator:
                                    Validators
                                        .validatePassword,

                                suffixIcon:
                                    IconButton(

                                  icon: Icon(

                                    isPasswordVisible
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                  ),

                                  onPressed: () {

                                    setState(() {

                                      isPasswordVisible =
                                          !isPasswordVisible;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 15),

                        Align(
                          alignment:
                              Alignment.centerRight,

                          child: TextButton(

                            onPressed: () {

                              Navigator.pushNamed(
                                context,
                                '/forgot-password',
                              );
                            },

                            child: const Text(
                              'Lupa Password?',
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Tombol Login
                        SizedBox(

                          width: double.infinity,
                          height: 55,

                          child: ElevatedButton(

                            onPressed:
                                isLoading
                                    ? null
                                    : login,

                            style:
                                ElevatedButton.styleFrom(

                              backgroundColor:
                                  Colors.black,

                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                        15),
                              ),
                            ),

                            child: isLoading

                                ? const CircularProgressIndicator(
                                    color:
                                        Colors.white,
                                  )

                                : const Text(
                                    'Login',
                                    style: TextStyle(
                                      color:
                                          Colors.white,
                                      fontSize: 18,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}