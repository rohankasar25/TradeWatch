import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'modules/watch_list/bloc/watch_list_bloc.dart';
import 'modules/watch_list/bloc/watch_list_event.dart';
import 'modules/watch_list/screens/watch_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WatchlistBloc()..add(LoadWatchlist()),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'TradeWatch',
        home: WatchlistScreen(),
      ),
    );
  }
}
