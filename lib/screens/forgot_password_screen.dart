// Halaman lupa password
import 'package:flutter/material.dart';
import '../utils/validators.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<ForgotPasswordScreen> {

  // key untuk validasi form
  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();

  // controller email
  final TextEditingController emailController =
      TextEditingController();

  // loading button
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  // fungsi kirim reset password
  Future<void> sendResetLink() async {

    // validasi form
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // loading aktif
    setState(() {
      isLoading = true;
    });

    // simulasi loading
    await Future.delayed(
      const Duration(seconds: 2),
    );

    // loading selesai
    setState(() {
      isLoading = false;
    });

    // dialog berhasil
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Berhasil'),
          content: const Text(
            'Link reset password berhasil dikirim',
          ),
          actions: [

            TextButton(
              onPressed: () {

                // tutup dialog
                Navigator.pop(context);

                // kembali ke login
                Navigator.pop(context);
              },
              child: const Text('OK'),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey[200],

      body: Center(
        child: Container(

          width: 500,
          padding: const EdgeInsets.all(30),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
              ),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              // icon
              const Icon(
                Icons.lock_reset,
                size: 80,
                color: Colors.blueGrey,
              ),

              const SizedBox(height: 20),

              // title
              const Text(
                'Forgot Password',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              // subtitle
              const Text(
                'Masukkan email untuk reset password',
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),

              // form email
              Form(
                key: _formKey,
                child: TextFormField(

                  controller: emailController,

                  validator:
                      Validators.validateEmail,

                  decoration: InputDecoration(

                    labelText: 'Email',

                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                              15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // tombol kirim
              SizedBox(

                width: double.infinity,
                height: 55,

                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                              15),
                    ),
                  ),

                  onPressed: isLoading
                      ? null
                      : sendResetLink,

                  child: isLoading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text(
                          'Kirim Link Reset',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 15),

              // kembali login
              TextButton(
                onPressed: () {

                  Navigator.pop(context);
                },
                child: const Text(
                  'Kembali ke Login',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}