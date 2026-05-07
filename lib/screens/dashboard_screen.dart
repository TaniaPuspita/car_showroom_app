// import package material flutter
import 'package:flutter/material.dart';

// import model mobil
import '../models/car_model.dart';

// halaman dashboard
class DashboardScreen extends StatelessWidget {

  // constructor
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // mengambil data username dari halaman login
    final args =
        ModalRoute.of(context)!.settings.arguments
            as Map<String, dynamic>?;

    // jika tidak ada data maka default = Admin
    final userName =
        args?['name'] ?? 'Admin';

    // list data mobil showroom
    final List<CarModel> cars = [

// Data daftar mobil showroom
      // data mobil 1
      CarModel(
        name: 'Toyota Supra',
        price: 'Rp850.000.000',
        image: 'assets/images/Toyota_Supra.jpg',
      ),

      // data mobil 2
      CarModel(
        name: 'BMW M4',
        price: 'Rp1.500.000.000',
        image: 'assets/images/BMW.jpeg',
      ),

      // data mobil 3
      CarModel(
        name: 'Honda Civic',
        price: 'Rp500.000.000',
        image: 'assets/images/Civic.jpeg',
      ),

      // data mobil 4
      CarModel(
        name: 'Pajero Sport',
        price: 'Rp700.000.000',
        image: 'assets/images/pajero.jpeg',
      ),

      // data mobil 5
      CarModel(
        name: 'Fortuner',
        price: 'Rp650.000.000',
        image: 'assets/images/Fortuner.jpeg',
      ),

      // data mobil 6
      CarModel(
        name: 'Tesla Model S',
        price: 'Rp2.000.000.000',
        image: 'assets/images/tesla.jpeg',
      ),

      // data mobil 7
      CarModel(
        name: 'Lamborghini',
        price: 'Rp8.000.000.000',
        image: 'assets/images/lambhorgini.jpeg',
      ),

      // data mobil 8
      CarModel(
        name: 'Ferrari',
        price: 'Rp10.000.000.000',
        image: 'assets/images/ferari.jpeg',
      ),

      // data mobil 9
      CarModel(
        name: 'Mazda CX5',
        price: 'Rp600.000.000',
        image: 'assets/images/mazda.jpeg',
      ),

      // data mobil 10
      CarModel(
        name: 'Hyundai Ioniq',
        price: 'Rp900.000.000',
        image: 'assets/images/Hyundai_Ioniq.jpeg',
      ),
    ];

    // tampilan utama dashboard
    return Scaffold(

      // appbar atas
      appBar: AppBar(

        // judul halaman
        title: const Text(
          'Dashboard Showroom',
        ),

        // action button di appbar
        actions: [

          // tombol logout
          IconButton(

            onPressed: () {

              // kembali ke halaman login
              // dan menghapus halaman sebelumnya
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/',
                (route) => false,
              );
            },

            // icon logout
            icon: const Icon(Icons.logout),
          )
        ],
      ),

      // body halaman
      body: SafeArea(

        child: Padding(

          padding: const EdgeInsets.all(15),

          child: Column(

            children: [

              // card welcome user
              Card(

                // efek bayangan
                elevation: 5,

                // membuat sudut card melengkung
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(15),
                ),

                child: Padding(

                  padding:
                      const EdgeInsets.all(20),

                  child: Row(

                    children: [

                      // icon profile user
                      const CircleAvatar(
                        radius: 40,
                        child: Icon(Icons.person),
                      ),

                      const SizedBox(width: 20),

                      // agar text memenuhi ruang kosong
                      Expanded(

                        child: Column(

                          // posisi text ke kiri
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            // text welcome
                            const Text(
                              'Selamat Datang',
                            ),

                            // menampilkan username
                            Text(

                              userName,

                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // list data mobil
              Expanded(

                child: ListView.builder(

                  // jumlah item mobil
                  itemCount: cars.length,

                  // builder item
                  itemBuilder:
                      (context, index) {

                    // mengambil data mobil sesuai index
                    final car = cars[index];

                    // card mobil
                    return Card(

                      elevation: 4,

                      margin:
                          const EdgeInsets.only(
                        bottom: 15,
                      ),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                                15),
                      ),

                      child: Padding(

                        padding:
                            const EdgeInsets.all(
                                10),

                        child: Row(

                          children: [

                            // membuat gambar sudut melengkung
                            ClipRRect(

                              borderRadius:
                                  BorderRadius
                                      .circular(10),

                              // gambar mobil dari folder assets
                              child: Image.asset(

                                // path gambar
                                car.image,

                                // ukuran gambar
                                width: 120,
                                height: 90,

                                // agar gambar tampil full
                                fit: BoxFit.contain,
                              ),
                            ),

                            const SizedBox(
                                width: 15),

                            // agar text memenuhi ruang kosong
                            Expanded(

                              child: Column(

                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,

                                children: [

                                  // nama mobil
                                  Text(

                                    car.name,

                                    style:
                                        const TextStyle(

                                      fontSize: 18,

                                      fontWeight:
                                          FontWeight
                                              .bold,
                                    ),
                                  ),

                                  const SizedBox(
                                      height: 5),

                                  // harga mobil
                                  Text(

                                    car.price,

                                    style:
                                        const TextStyle(

                                      color: Colors.green,

                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // icon panah
                            const Icon(
                              Icons.arrow_forward_ios,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // bottom navigation bawah
      bottomNavigationBar:
          BottomNavigationBar(

        items: const [

          // menu home
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),

          // menu mobil
          BottomNavigationBarItem(
            icon: Icon(Icons.car_rental),
            label: 'Cars',
          ),
        ],
      ),
    );
  }
}