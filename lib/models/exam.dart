class Exam {
  const Exam({required this.title,required this.date,required this.rooms});
  final String title;
  final DateTime date;
  final List<String> rooms;

  String get formattedDate => "${date.day}.${date.month}.${date.year}";
  String get timeUntil {
    final diff = date.difference(DateTime.now());
    if (diff.isNegative) return 'Finished';

    final days = diff.inDays;
    final hours = diff.inHours % 24;
    final minutes = diff.inMinutes % 60;

    if (days > 0) return 'In $days days $hours hours';
    if (hours > 0) return 'In $hours hours $minutes minutes';
    return 'In $minutes minutes';
  }
}
