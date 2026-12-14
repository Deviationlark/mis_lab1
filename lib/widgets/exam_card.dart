import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;
  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: exam.date.compareTo(DateTime.now())>0?Colors.green.shade50:Colors.red.shade100,
      child: ListTile(
        onTap: onTap,
          title: Text(exam.title),
            subtitle: Column(
              children: [
                Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.date_range),
                      Text("Date: ${exam.formattedDate}"),
                    ]
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.access_time),
                    Text("Time: ${exam.date.hour}:${exam.date.minute}${exam.date.minute<10?"0":""}"),
                  ],
                ),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.room_outlined),
                        Text("Rooms:")
                      ],
                    ),
                    ...exam.rooms.map((room) => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.room),
                        Text(room)
                      ],
                    ))
                  ],
                )
              ]
            )
      ),
    );
  }
}
