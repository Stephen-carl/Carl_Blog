// i need to return a formatted date
import 'package:intl/intl.dart';

String formatDateMMDDYYYY(DateTime dateTime) {
  return DateFormat("d MMM, yyyy").format(dateTime);
}
