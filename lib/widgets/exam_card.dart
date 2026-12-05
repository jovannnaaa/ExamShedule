import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/exam.dart';
import '../screens/exam_details_screen.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final isPassed = exam.time.isBefore(DateTime.now());
    final formattedDate = DateFormat('dd.MM.yyyy').format(exam.time);
    final formattedTime = DateFormat('HH:mm').format(exam.time);

    return Card(
      color: isPassed
          ? Colors.red.shade50
          : Colors.green.shade50,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        title: Text(
          exam.subjectName,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: isPassed ? Colors.red.shade800 : Colors.green.shade800,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: isPassed ? Colors.red.shade700 : Colors.green.shade700,
                ),
                const SizedBox(width: 8),
                Text('$formattedDate во $formattedTime'),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.meeting_room,
                  size: 16,
                  color: isPassed ? Colors.red.shade700 : Colors.green.shade700,
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(exam.rooms.join(', '))),
              ],
            ),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ExamDetailsScreen(exam: exam),
            ),
          );
        },
      ),
    );
  }
}
