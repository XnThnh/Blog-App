import 'package:intl/intl.dart';

String formatDatedMMMYYYY(DateTime time){
  return DateFormat("d MMM,yyyy").format(time);
}