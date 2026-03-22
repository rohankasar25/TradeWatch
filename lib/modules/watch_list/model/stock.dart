class Stock {
  final String name;
  final String exchange;
  final double price;
  final double change;

  const Stock({
    required this.name,
    required this.exchange,
    required this.price,
    required this.change,
  });

  Stock copyWith({
    String? name,
    String? exchange,
    double? price,
    double? change,
  }) {
    return Stock(
      name: name ?? this.name,
      exchange: exchange ?? this.exchange,
      price: price ?? this.price,
      change: change ?? this.change,
    );
  }
}

enum SortType {
  nameAsc,
  priceHighToLow,
  priceLowToHigh,
  changeHighToLow,
  changeLowToHigh,
}
