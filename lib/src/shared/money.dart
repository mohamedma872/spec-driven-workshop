/// An amount of money in halalas (1 SAR = 100 halalas).
///
/// Money is always a whole number of halalas. Never store money in a double:
/// 0.1 + 0.2 is not 0.3 in floating point.
class Money implements Comparable<Money> {
  const Money(this.halalas);

  /// [riyals] SAR and [halalas] halalas, for example `Money.sar(39, 50)` is SAR 39.50.
  const Money.sar(int riyals, [int halalas = 0]) : halalas = riyals * 100 + halalas;

  static const zero = Money(0);

  final int halalas;

  /// The amount in SAR as a number, for analytics only. Never calculate with it.
  double get inSar => halalas / 100;

  bool get isZero => halalas == 0;

  Money operator +(Money other) => Money(halalas + other.halalas);
  Money operator -(Money other) => Money(halalas - other.halalas);
  Money operator *(int times) => Money(halalas * times);
  bool operator <(Money other) => halalas < other.halalas;
  bool operator >=(Money other) => halalas >= other.halalas;

  /// The number only, with a thousands separator and two decimals: `1,234.50`.
  String format() {
    final sign = halalas < 0 ? '-' : '';
    final abs = halalas.abs();
    final riyals = (abs ~/ 100).toString();
    final cents = (abs % 100).toString().padLeft(2, '0');
    final grouped = StringBuffer();
    for (var i = 0; i < riyals.length; i++) {
      if (i > 0 && (riyals.length - i) % 3 == 0) grouped.write(',');
      grouped.write(riyals[i]);
    }
    return '$sign$grouped.$cents';
  }

  @override
  int compareTo(Money other) => halalas.compareTo(other.halalas);

  @override
  bool operator ==(Object other) => other is Money && other.halalas == halalas;

  @override
  int get hashCode => halalas.hashCode;

  @override
  String toString() => 'SAR ${format()}';
}
