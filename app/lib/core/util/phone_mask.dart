/// "0712345904" -> "0712 *** 904". Full numbers are never shown in the UI.
String maskPhone(String raw) {
  final d = raw.replaceAll(RegExp(r'\D'), '');
  if (d.length < 9) return '***';
  return '${d.substring(0, 4)} *** ${d.substring(d.length - 3)}';
}
