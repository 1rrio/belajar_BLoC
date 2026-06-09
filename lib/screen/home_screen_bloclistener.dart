import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_post_bloc_ti4ta/bloc/bloc_imports.dart';

class HomeScreenBlocListener extends StatefulWidget {
  const HomeScreenBlocListener({Key? key}) : super(key: key);

  @override
  State<HomeScreenBlocListener> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreenBlocListener> {
  int counterValue = 0;

  @override
  Widget build(BuildContext context) {
    print('Semua \'HomeScreen\' dibangun');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Latihan BLoC Dasar'),
      ), // AppBar
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocListener<CounterBloc, CounterState>(
              listener: (context, state) {
                if (state is IncrementState) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Penambahan berhasil...'), duration: Duration(milliseconds: 50),));
                } else if (state is DecrementState) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Pengurangan berhasil...'), duration: Duration(milliseconds: 50),));
                }
              },
              child: Center(
                child: BlocBuilder<CounterBloc, CounterState>(
                  builder: (context, state) {
                    return Text(
                      'Nilai Counter : ${state.counterValue}',
                      style: TextStyle(fontSize: 20),
                    ); // Text
                  },
                ), // BlocBuilder
              ), // Center
            ), // BlocListener
            const SizedBox(
              height: 20,
            ), // SizedBox
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => context
                          .read<CounterBloc>()
                          .add(CounterDecrementEvent()),
                      icon: const Icon(Icons.remove),
                      label: const Text('Kurang'), // ElevatedButton.icon
                    ), // Expanded
                  ),
                  const SizedBox(
                    width: 30,
                  ), // SizedBox
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => context
                          .read<CounterBloc>()
                          .add(CounterIncrementEvent()),
                      icon: const Icon(Icons.add),
                      label: const Text('Tambah'), // ElevatedButton.icon
                    ), // Expanded
                  )
                ],
              ), // Row
            ), // Padding
          ],
        ), // Column
      ), // SafeArea
    ); // Scaffold
  }
}