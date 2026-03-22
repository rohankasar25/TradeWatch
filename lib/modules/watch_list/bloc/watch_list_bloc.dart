import 'dart:async';
import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/market_index.dart';
import '../model/stock.dart';
import 'watch_list_event.dart';
import 'watch_list_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  Timer? _timer;
  final _random = Random();

  WatchlistBloc()
      : super(
          const WatchlistState(
            stocks: [],
            allStocks: [],
            indices: [
              MarketIndex(
                name: "SENSEX",
                value: 1225.55,
                change: 144.5,
                percentChange: 13.3,
              ),
              MarketIndex(
                name: "NIFTY BANK",
                value: 54168.50,
                change: -18.40,
                percentChange: -0.03,
              ),
            ],
          ),
        ) {
    on<LoadWatchlist>(_onLoad);
    on<UpdateIndices>(_onUpdateIndices);
    on<ReorderWatchlist>(_onReorder);
    on<DeleteStock>(_onDelete);
    on<SearchStock>(_onSearch);
    on<SortWatchlist>(_onSort);
    on<SaveWatchlist>((event, emit) {
      emit(state.copyWith(
        stocks: event.stocks,
        allStocks: event.stocks, // keep search consistent
      ));
    });
    _startLiveUpdates();
  }

  // 🔹 Load initial stocks
  void _onLoad(LoadWatchlist event, Emitter<WatchlistState> emit) {
    final stocks = _dummyStocks();
    emit(state.copyWith(
      stocks: stocks,
      allStocks: stocks, // 👈 store original
    ));
  }

  // 🔹 Simulate live market updates
  void _onUpdateIndices(
    UpdateIndices event,
    Emitter<WatchlistState> emit,
  ) {
    final updated = state.indices.map((index) {
      final change = (_random.nextDouble() - 0.5) * 20;

      final newValue = index.value + change;

      // Correct percentage calculation
      final percentChange = (change / index.value) * 100;

      return index.copyWith(
        value: newValue,
        change: change,
        percentChange: percentChange,
      );
    }).toList();

    emit(state.copyWith(indices: updated));
  }

  // 🔹 Reorder watchlist items
  void _onReorder(
    ReorderWatchlist event,
    Emitter<WatchlistState> emit,
  ) {
    final current = state.stocks;

    // Defensive checks (production safety)
    if (event.oldIndex < 0 || event.oldIndex >= current.length) return;
    if (event.newIndex < 0 || event.newIndex > current.length) return;

    final updated = List<Stock>.from(current);

    int oldIndex = event.oldIndex;
    int newIndex = event.newIndex;

    if (newIndex > oldIndex) newIndex--;

    final item = updated.removeAt(oldIndex);
    updated.insert(newIndex, item);

    emit(state.copyWith(stocks: updated));
  }

  // 🔹 Delete stock
  void _onDelete(
    DeleteStock event,
    Emitter<WatchlistState> emit,
  ) {
    final current = state.stocks;

    if (event.index < 0 || event.index >= current.length) return;

    final updated = List<Stock>.from(current);
    updated.removeAt(event.index);

    emit(state.copyWith(stocks: updated));
  }

  void _onSearch(
    SearchStock event,
    Emitter<WatchlistState> emit,
  ) {
    final query = event.query.toLowerCase();

    if (query.isEmpty) {
      emit(state.copyWith(
        stocks: state.allStocks,
        searchQuery: "",
      ));
      return;
    }

    final filtered = state.allStocks.where((stock) {
      return stock.name.toLowerCase().contains(query) ||
          stock.exchange.toLowerCase().contains(query);
    }).toList();

    emit(state.copyWith(
      stocks: filtered,
      searchQuery: query,
    ));
  }

  void _onSort(
    SortWatchlist event,
    Emitter<WatchlistState> emit,
  ) {
    final sorted = List<Stock>.from(state.stocks);

    switch (event.sortType) {
      case SortType.nameAsc:
        sorted.sort((a, b) => a.name.compareTo(b.name));
        break;

      case SortType.priceHighToLow:
        sorted.sort((a, b) => b.price.compareTo(a.price));
        break;

      case SortType.priceLowToHigh:
        sorted.sort((a, b) => a.price.compareTo(b.price));
        break;

      case SortType.changeHighToLow:
        sorted.sort((a, b) => b.change.compareTo(a.change));
        break;

      case SortType.changeLowToHigh:
        sorted.sort((a, b) => a.change.compareTo(b.change));
        break;
    }

    emit(state.copyWith(
      stocks: sorted,
      sortType: event.sortType,
    ));
  }

  // 🔹 Start live updates
  void _startLiveUpdates() {
    _timer = Timer.periodic(const Duration(milliseconds: 800), (_) {
      add(UpdateIndices());
    });
  }

  // 🔹 Cleanup
  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }

  // 🔹 Dummy data
  List<Stock> _dummyStocks() {
    return const [
      Stock(
        name: "RELIANCE SEP 1370 PE",
        exchange: "NSE | Monthly",
        price: 19.20,
        change: 5.49,
      ),
      Stock(
        name: "HDFCBANK",
        exchange: "NSE | EQ",
        price: 966.85,
        change: 0.09,
      ),
      Stock(
        name: "ASIANPAINT",
        exchange: "NSE | EQ",
        price: 2537.40,
        change: 0.26,
      ),
      Stock(
        name: "RELIANCE SEP 1880 CE",
        exchange: "NSE | Monthly",
        price: 0.00,
        change: 0.00,
      ),
      Stock(
        name: "RELIANCE",
        exchange: "NSE | EQ",
        price: 1374.00,
        change: -0.33,
      ),
      Stock(
        name: "NIFTY IT",
        exchange: "IDX",
        price: 35181.95,
        change: 2.54,
      ),
      Stock(
        name: "MRF",
        exchange: "NSE | EQ",
        price: 147625.00,
        change: 0.37,
      ),
    ];
  }
}
