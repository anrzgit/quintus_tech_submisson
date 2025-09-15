import 'package:intl/intl.dart';

String formatdateBydMMMYYYY(DateTime dateTime) {
  return DateFormat('d MMM, yyyy').format(dateTime);
}
