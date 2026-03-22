class MarketIndex {
  final String name;
  final double value;
  final double change;
  final double percentChange;

  const MarketIndex({
    required this.name,
    required this.value,
    required this.change,
    required this.percentChange,
  });

  MarketIndex copyWith({
    double? value,
    double? change,
    double? percentChange,
  }) {
    return MarketIndex(
      name: name,
      value: value ?? this.value,
      change: change ?? this.change,
      percentChange: percentChange ?? this.percentChange,
    );
  }
}
