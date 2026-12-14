import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;
  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Theme.of(context).colorScheme.inversePrimary,title: Text(exam.title)),
      body: Container(
        width: double.infinity,
        color: Colors.purple.shade50,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(exam.title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            Text('Date: ${exam.formattedDate}'),
            const SizedBox(height: 8),
            Text("Time: ${exam.date.hour}:${exam.date.minute}${exam.date.minute<10?"0":""}"),
            const SizedBox(height: 8),
            Text('Rooms: ${exam.rooms.join(', ')}'),
            const SizedBox(height: 8),
            Text("Time until exam: ${exam.timeUntil}")
          ],
        ),
      ),
    );
  }
}