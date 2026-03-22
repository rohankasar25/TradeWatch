import '../model/stock.dart';

abstract class WatchlistEvent {}

class LoadWatchlist extends WatchlistEvent {}

class ReorderWatchlist extends WatchlistEvent {
  final int oldIndex;
  final int newIndex;

  ReorderWatchlist(this.oldIndex, this.newIndex);
}

class DeleteStock extends WatchlistEvent {
  final int index;
  DeleteStock(this.index);
}

class UpdateIndices extends WatchlistEvent {}

class SearchStock extends WatchlistEvent {
  final String query;
  SearchStock(this.query);
}

class SortWatchlist extends WatchlistEvent {
  final SortType sortType;
  SortWatchlist(this.sortType);
}

class SaveWatchlist extends WatchlistEvent {
  final List<Stock> stocks;
  SaveWatchlist(this.stocks);
}
