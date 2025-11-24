import 'package:flutter/material.dart';

class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Targetas'),
      ),
      body:  Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black),
                      ),
                      child: Image.network(
                        'https://scontent.ftkd1-1.fna.fbcdn.net/v/t1.6435-9/87787193_298693694439196_2150805672059469824_n.jpg?_nc_cat=106&ccb=1-7&_nc_sid=86c6b0&_nc_eui2=AeH3OF68t5xarjl8-Tpu8qcTDdB66mL6tlAN0HrqYvq2UNSnUz6xRXBVztB3oeEWPSfo_0ru2T2-dDI83X6B0vlq&_nc_ohc=PD1uW_aSmDgQ7kNvwEOLGM-&_nc_oc=AdkCqbQZBOU6Hiqo5sThei0fPBXXx2L77qGR9BdxiSCfBowOGfa8wvbacZ5hiMzbios&_nc_zt=23&_nc_ht=scontent.ftkd1-1.fna&_nc_gid=-sWNRMieaHFgcIiPhX8afQ&oh=00_AfgGkpF3oa5-5I0vOTihe0mfIp6ZUfIz1Me-9LjdT0Xv_Q&oe=694BDC0F',
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Jesus Manuel Molero Pedroza',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Estudiante de Ing. sistemas',
                            style: TextStyle(fontSize: 16),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '3023919002',
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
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
