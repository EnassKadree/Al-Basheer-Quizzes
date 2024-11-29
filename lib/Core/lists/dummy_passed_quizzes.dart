part of 'lists.dart';

extension DummyPassedQuizzes on Lists
{
  List<PassedQuiz> dummyPassedQuizzes()
  {
    return  
    [
      PassedQuiz(
        id: 1,
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        subjectName: 'الكيمياء',
        unitName: 'العضوية',
        mark: 80,
        fullMark: 100
      ),
      PassedQuiz(
        id: 2,
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        subjectName: 'الكيمياء',
        unitName: 'العضوية',
        mark: 80,
        fullMark: 100
      ),
      PassedQuiz(
        id: 3,
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        subjectName: 'الكيمياء',
        unitName: 'العضوية',
        mark: 80,
        fullMark: 100
      ),
      PassedQuiz(
        id: 4,
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        subjectName: 'الكيمياء',
        unitName: 'العضوية',
        mark: 80,
        fullMark: 100
      ),
    ];
  }
}