import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/custom_app_bar_widget.dart';
import '../widgets/exam_card.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({
    super.key,
    required this.title,
    required this.index,
  });

  final String title;
  final String index;

  List<Exam> get exams => [
        Exam(
          subjectName: 'Вовед во компјутерски науки',
          time: DateTime(2026, 11, 18, 9, 0),
          rooms: ['А1', 'А2'],
        ),
        Exam(
          subjectName: 'Математика 1',
          time: DateTime(2026, 11, 20, 12, 0),
          rooms: ['Б1'],
        ),
        Exam(
          subjectName: 'Структурно програмирање',
          time: DateTime(2026, 11, 25, 10, 30),
          rooms: ['Лабораторија 2'],
        ),
        Exam(
          subjectName: 'Објектно-ориентирано програмирање',
          time: DateTime(2026, 12, 8, 9, 0),
          rooms: ['А3', 'А4'],
        ),
        Exam(
          subjectName: 'Дискретна математика',
          time: DateTime(2026, 12, 10, 11, 0),
          rooms: ['Б2'],
        ),
        Exam(
          subjectName: 'Алгоритми и податочни структури',
          time: DateTime(2026, 12, 14, 10, 0),
          rooms: ['В1', 'В2'],
        ),
        Exam(
          subjectName: 'Бази на податоци',
          time: DateTime(2026, 12, 17, 12, 30),
          rooms: ['Лабораторија 1'],
        ),
        Exam(
          subjectName: 'Оперативни системи',
          time: DateTime(2026, 12, 21, 9, 30),
          rooms: ['А1'],
        ),
        Exam(
          subjectName: 'Веб програмирање',
          time: DateTime(2027, 1, 12, 11, 0),
          rooms: ['Лабораторија 3'],
        ),
        Exam(
          subjectName: 'Компјутерски мрежи',
          time: DateTime(2027, 1, 15, 13, 0),
          rooms: ['Б3', 'Б4'],
        ),
        Exam(
          subjectName: 'Вештачка интелигенција',
          time: DateTime(2027, 1, 20, 10, 0),
          rooms: ['В3'],
        ),
      ];

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    final sortedExams = List<Exam>.from(widget.exams)
      ..sort((a, b) => a.time.compareTo(b.time));

    return Scaffold(
      appBar: CustomAppBar(
        title: '${widget.title} - ${widget.index}',
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: sortedExams.length,
              itemBuilder: (context, index) {
                final exam = sortedExams[index];
                return ExamCard(exam: exam);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Chip(
              avatar: const Icon(Icons.event_note, size: 18),
              label: Text('Вкупно испити: ${sortedExams.length}'),
              backgroundColor: const Color.fromRGBO(215, 227, 252, 1),
              side: BorderSide.none,
            ),
          ),
        ],
      ),
    );
  }
}
