String formatDateTime(DateTime value) {
  String twoDigits(int number) => number.toString().padLeft(2, '0');

  final day = twoDigits(value.day);
  final month = twoDigits(value.month);
  final hour = twoDigits(value.hour);
  final minute = twoDigits(value.minute);

  return '$day/$month/${value.year} $hour:$minute';
}
