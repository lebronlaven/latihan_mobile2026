import 'package:flutter/material.dart';
import 'package:latihan_mobile2026/bloc/bangun_datar_bloc.dart';
import 'package:latihan_mobile2026/event/bangun_datar_event.dart';


class BangunDatarPage extends StatelessWidget {
  final BangunDatarBloc bloc = BangunDatarBloc();

  BangunDatarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hitung Persegi Panjang"),
        backgroundColor: Colors.blue,
      ),
      body: AnimatedBuilder(
        animation: bloc,
        builder: (context, _) {
          return Container(
            margin: EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.only(bottom: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(right: 8),
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 2),
                          ),
                          child: TextField(
                            onChanged: (value) {
                              bloc.dispatch(UpdatePanjangEvent(value));
                            },
                            decoration: InputDecoration(
                              labelText: "panjang",
                              border: InputBorder.none,
                            ),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(left: 8),
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 2),
                          ),
                          child: TextField(
                            onChanged: (value) {
                              bloc.dispatch(UpdateLebarEvent(value));
                            },
                            decoration: InputDecoration(
                              labelText: "lebar",
                              border: InputBorder.none,
                            ),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.only(bottom: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(right: 8),
                          child: ElevatedButton(
                            onPressed: () {
                              bloc.dispatch(HitungLuasEvent());
                            },
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              side: BorderSide(color: Colors.black, width: 2),
                            ),
                            child: Text("luas", style: TextStyle(fontSize: 16)),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(left: 8),
                          child: ElevatedButton(
                            onPressed: () {
                              bloc.dispatch(HitungKelilingEvent());
                            },
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              side: BorderSide(color: Colors.black, width: 2),
                            ),
                            child: Text("keliling", style: TextStyle(fontSize: 16)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(bottom: 20),
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 2),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "HASIL",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (bloc.state.luas.isNotEmpty)
                          Text(
                            "Luas: ${bloc.state.luas}",
                            style: TextStyle(fontSize: 18),
                          ),
                        if (bloc.state.keliling.isNotEmpty)
                          Text(
                            "Keliling: ${bloc.state.keliling}",
                            style: TextStyle(fontSize: 18),
                          ),
                      ],
                    ),
                  ),
                ),

                Container(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      bloc.dispatch(ResetEvent());
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      side: BorderSide(color: Colors.black, width: 2),
                    ),
                    child: Text("RESET", style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}