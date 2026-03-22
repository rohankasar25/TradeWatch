import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/watch_list_bloc.dart';
import '../bloc/watch_list_event.dart';
import '../model/stock.dart';

class EditWatchlistScreen extends StatefulWidget {
  const EditWatchlistScreen({super.key});

  @override
  State<EditWatchlistScreen> createState() => _EditWatchlistScreenState();
}

class _EditWatchlistScreenState extends State<EditWatchlistScreen> {
  late List<Stock> _tempStocks;

  @override
  void initState() {
    super.initState();
    final state = context.read<WatchlistBloc>().state;
    _tempStocks = List.from(state.stocks);
  }

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;

      final item = _tempStocks.removeAt(oldIndex);
      _tempStocks.insert(newIndex, item);
    });
  }

  void _onDelete(int index) {
    setState(() {
      _tempStocks.removeAt(index);
    });
  }

  void _onSave() {
    context.read<WatchlistBloc>().add(
          SaveWatchlist(_tempStocks),
        );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Watchlist"),
      ),
      body: Column(
        children: [
          // 🔹 List
          Expanded(
            child: ReorderableListView.builder(
              itemCount: _tempStocks.length,
              onReorder: _onReorder,
              itemBuilder: (context, index) {
                final stock = _tempStocks[index];

                return Column(
                  key: ValueKey(stock.name),
                  children: [
                    ListTile(
                      leading: const Icon(Icons.drag_handle),
                      title: Text(
                        stock.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _onDelete(index),
                      ),
                    ),
                    const Divider(height: 1),
                  ],
                );
              },
            ),
          ),

          // 🔹 Bottom Buttons
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: _onSave,
                  child: const Text(
                    "Save Watchlist",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
