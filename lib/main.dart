import 'package:bloc_pattern/blocs/color_bloc/color_bloc.dart';
import 'package:bloc_pattern/blocs/color_bloc/color_state.dart';
import 'package:bloc_pattern/blocs/counter_bloc/counter_bloc.dart';
import 'package:bloc_pattern/blocs/counter_bloc/counter_event.dart';
import 'package:bloc_pattern/blocs/counter_bloc/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: MultiBlocProvider(
          providers: [
            BlocProvider<CounterBloc>(
              create: (context) => CounterBloc(),
            ),
            BlocProvider<ColorBloc>(
              create: (context) => ColorBloc(),
            ),
          ],
          child: const MyHomePage(
            title: "Bloc App",
          ),
        ));
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              BlocConsumer<CounterBloc, CounterState>(
                listenWhen: (previous, current) => true,
                builder: (context, state) {
                  return Text(
                    state.counter.toString(),
                    style: Theme.of(context).textTheme.headlineMedium,
                  );
                },
                listener: (context, state) {
                  if (state.counter >= 5) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Bloc Listner')),
                    );
                  }
                },
              ),

              // BlocListener<CounterBloc, CounterState>(
              //   listenWhen: (previous, current) => true,
              //   listener: (context, state) {
              //     if (state.counter >= 5) {
              //       ScaffoldMessenger.of(context).showSnackBar(
              //         const SnackBar(content: Text('Bloc Listner')),
              //       );
              //     }
              //   },
              //   child: const Text('Bloc Listner'),
              // ),
              const Text(
                'You have pushed the button this many times:',
              ),
              // BlocBuilder<CounterBloc, CounterState>(
              //   builder: (context, state) {
              //     return Text(
              //       state.counter.toString(),
              //       style: Theme.of(context).textTheme.headlineMedium,
              //     );
              //   },
              // ),
              BlocBuilder<ColorBloc, ColorState>(
                builder: (context, state) {
                  return Container(color: state.color,width: 200,height: 200,);
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                      onPressed: () {
                        context
                            .read<CounterBloc>()
                            .add(CounterIncrementEvent());
                        context
                            .read<ColorBloc>()
                            .add(CounterIncrementEvent());
                      },
                      child: const Text('+')),
                  ElevatedButton(
                      onPressed: () {
                        context
                            .read<ColorBloc>()
                            .add(CounterDecrementEvent());
                      },
                      child: const Text('-'))
                ],
              )
            ],
          ),
        ));
  }
}
