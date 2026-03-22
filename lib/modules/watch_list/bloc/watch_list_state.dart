import 'package:equatable/equatable.dart';
import 'package:trading_watchlist/modules/watch_list/model/stock.dart';

import '../model/market_index.dart';

class WatchlistState extends Equatable {
  final List<Stock> stocks;
  final List<Stock> allStocks; // 👈 original list
  final List<MarketIndex> indices;
  final String searchQuery;
  final SortType sortType;

  const WatchlistState({
    required this.stocks,
    required this.allStocks,
    required this.indices,
    this.searchQuery = "",
    this.sortType = SortType.nameAsc,
  });

  WatchlistState copyWith({
    List<Stock>? stocks,
    List<Stock>? allStocks,
    List<MarketIndex>? indices,
    String? searchQuery,
    SortType? sortType,
  }) {
    return WatchlistState(
      stocks: stocks ?? this.stocks,
      allStocks: allStocks ?? this.allStocks,
      indices: indices ?? this.indices,
      searchQuery: searchQuery ?? this.searchQuery,
      sortType: sortType ?? this.sortType,
    );
  }

  @override
  List<Object> get props => [stocks, allStocks, indices, searchQuery, sortType];
}
