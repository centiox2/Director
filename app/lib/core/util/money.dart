/// Money is stored as integer minor units (KES cents) and formatted here.
abstract final class Money {
  /// 12840000 -> "128,400"; 12345 -> "123.45"; -150000 -> "-1,500"
  static String plain(int minor) {
    final negative = minor < 0;
    final abs = minor.abs();
    final cents = abs % 100;
    var s = _group(abs ~/ 100);
    if (cents != 0) s += '.${cents.toString().padLeft(2, '0')}';
    return negative ? '-$s' : s;
  }

  /// 12840000 -> "KES 128,400"
  static String kes(int minor) =>
      minor < 0 ? '-KES ${plain(-minor)}' : 'KES ${plain(minor)}';

  static String _group(int n) {
    final s = n.toString();
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
      b.write(s[i]);
    }
    return b.toString();
  }
}
