import 'package:material_ui/material_ui.dart';
import 'package:untitled/models/exam.dart';
import 'package:untitled/screens/exam_list_screen.dart';
import 'package:untitled/widgets/exam_card.dart';

final List<Exam> exams = [
  Exam(title: 'Databases', date: DateTime(2026, 11, 23, 9, 0), rooms: ['101', '102']),
  Exam(title: 'Algorithms', date: DateTime(2026, 12, 2, 11, 0), rooms: ['201']),
  Exam(title: 'Operating Systems', date: DateTime(2026, 12, 10, 9, 0), rooms: ['Lab 1', 'Lab 2']),
  Exam(title: 'Computer Networks', date: DateTime(2027, 1, 25, 13, 0), rooms: ['305']),
  Exam(title: 'Linear Algebra', date: DateTime(2027, 1, 27, 10, 0), rooms: ['Aula A', 'Aula B']),
  Exam(title: 'Statistics', date: DateTime(2027, 1, 29, 9, 0), rooms: ['102']),
  Exam(title: 'Software Engineering', date: DateTime(2027, 2, 1, 12, 0), rooms: ['204', '205']),
  Exam(title: 'Web Programming', date: DateTime(2027, 2, 3, 9, 0), rooms: ['Lab 3']),
  Exam(title: 'Discrete Mathematics', date: DateTime(2027, 2, 5, 11, 0), rooms: ['Aula A']),
  Exam(title: 'English', date: DateTime(2027, 2, 8, 10, 0), rooms: ['301', '302', '303']),
]..sort((a,b) => a.date.compareTo(b.date));

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: ExamListScreen(exams: exams),
    );
  }
}
