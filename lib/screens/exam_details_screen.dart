import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/exam.dart';
import '../widgets/custom_app_bar_widget.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final difference = exam.time.difference(now);
    final isPassed = difference.isNegative;
    final days = difference.inDays;
    final hours = difference.inHours % 24;

    final formattedDate = DateFormat('dd.MM.yyyy').format(exam.time);
    final formattedTime = DateFormat('HH:mm').format(exam.time);

    return Scaffold(
      appBar: CustomAppBar(title: exam.subjectName),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.book, color: Colors.blue),
                title: const Text('Предмет'),
                subtitle: Text(
                  exam.subjectName,
                  style: const TextStyle(fontSize: 17),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_today, color: Colors.blue),
                title: const Text('Датум'),
                subtitle: Text(
                  formattedDate,
                  style: const TextStyle(fontSize: 17),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.access_time, color: Colors.blue),
                title: const Text('Време'),
                subtitle: Text(
                  formattedTime,
                  style: const TextStyle(fontSize: 17),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.meeting_room, color: Colors.blue),
                title: const Text('Простории'),
                subtitle: Text(
                  exam.rooms.join(', '),
                  style: const TextStyle(fontSize: 17),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isPassed ? Colors.red.shade50 : Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    isPassed ? Icons.event_busy : Icons.timer,
                    color: isPassed ? Colors.red : Colors.green,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      isPassed
                          ? 'Овој испит е веќе поминат.'
                          : 'Преостанато време: $days дена, $hours часа',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: isPassed ? Colors.red.shade800 : Colors.green.shade800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
