import 'package:material_ui/material_ui.dart';
import 'package:untitled/models/exam.dart';
import 'package:untitled/screens/exam_detail_screen.dart';
import 'package:untitled/widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget{
  final List<Exam> exams;
  const ExamListScreen({super.key, required this.exams});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Распоред за испити - 241187'),
      ),
      body: Container(
          color: Colors.purple.shade50,
          child: Column(
            children:
            [
              Expanded(child:ListView.builder(itemCount: exams.length,itemBuilder: (context,index)=> ExamCard(exam: exams[index], onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exams[index])),
              )))),
              Card(child:Text("Number of exams: ${exams.length}"))
            ],
          )
      ),
    );
  }
}
