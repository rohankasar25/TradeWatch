import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/watch_list_bloc.dart';
import '../bloc/watch_list_event.dart';
import '../bloc/watch_list_state.dart';
import '../model/market_index.dart';
import '../model/stock.dart';
import 'edit_watch_list_screen.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopIndices(context),
            _buildSearchBar(context),
            _buildTabs(context),
            _buildSortButton(context),
            Expanded(child: _buildStockList(context)),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        child: const Icon(
          Icons.edit,
          color: Colors.white,
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const EditWatchlistScreen(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopIndices(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        final sensex = state.indices[0];
        final nifty = state.indices[1];

        return Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(child: _indexItem(sensex)),
              Container(width: 1, height: 40, color: Colors.grey.shade300),
              const SizedBox(width: 16),
              Expanded(child: _indexItem(nifty)),
            ],
          ),
        );
      },
    );
  }

  Widget _indexItem(MarketIndex index) {
    final isPositive = index.change >= 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(index.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              index.value.toStringAsFixed(2),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(
              width: 5,
            ),
            Text(
              "${index.change.toStringAsFixed(2)} "
              "(${index.percentChange.toStringAsFixed(2)}%)",
              style: TextStyle(
                color: isPositive ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        onChanged: (value) {
          context.read<WatchlistBloc>().add(SearchStock(value));
        },
        decoration: InputDecoration(
          hintText: "Search for instruments",
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildTabs(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          "Watchlist",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildSortButton(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () => _showSortBottomSheet(context),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.tune, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      _getSortText(state.sortType),
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String _getSortText(SortType type) {
    switch (type) {
      case SortType.nameAsc:
        return "Sort by: Name";
      case SortType.priceHighToLow:
        return "Sort by: Price ↓";
      case SortType.priceLowToHigh:
        return "Sort by: Price ↑";
      case SortType.changeHighToLow:
        return "Sort by: Change ↓";
      case SortType.changeLowToHigh:
        return "Sort by: Change ↑";
    }
  }

  void _showSortBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _sortTile(context, "Name (A-Z)", SortType.nameAsc),
              _sortTile(context, "Price High → Low", SortType.priceHighToLow),
              _sortTile(context, "Price Low → High", SortType.priceLowToHigh),
              _sortTile(context, "Change High → Low", SortType.changeHighToLow),
              _sortTile(context, "Change Low → High", SortType.changeLowToHigh),
            ],
          ),
        );
      },
    );
  }

  Widget _sortTile(BuildContext context, String title, SortType type) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16),
      ),
      onTap: () {
        context.read<WatchlistBloc>().add(SortWatchlist(type));
        Navigator.pop(context);
      },
    );
  }

  Widget _buildStockList(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        return ListView.separated(
          itemCount: state.stocks.length,
          separatorBuilder: (_, __) =>
              Divider(height: 1, color: Colors.grey.shade300),
          itemBuilder: (context, index) {
            final stock = state.stocks[index];

            final isPositive = stock.change >= 0;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Left side
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        stock.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        stock.exchange,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),

                  // Right side
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "₹${stock.price}",
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${stock.change}%",
                        style: TextStyle(
                          color: isPositive ? Colors.green : Colors.red,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: 0,
      items: const [
        BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border), label: "Watchlist"),
        BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined), label: "Orders"),
        BottomNavigationBarItem(
            icon: Icon(Icons.flash_on_outlined), label: "GTT+"),
        BottomNavigationBarItem(
            icon: Icon(Icons.work_outline), label: "Portfolio"),
        BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined), label: "Profile"),
      ],
    );
  }
}
