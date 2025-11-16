import 'package:intl/intl.dart';

class DateFormatter {
  static String readable(DateTime? dt) {
    if (dt == null) return '-';
    final f = DateFormat('yyyy-MM-dd HH:mm');
    return f.format(dt.toLocal());
  }
}
