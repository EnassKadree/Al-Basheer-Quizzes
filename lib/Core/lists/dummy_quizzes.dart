part of 'lists.dart';

extension Quizzes on Lists
{
  List<Quiz> dummyQuizzes()
  {
    return  
    [
      Quiz(
        id: 1,
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
      Quiz(
        id: 2,
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
      Quiz(
        id: 3,
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
      Quiz(
        id: 4,
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
    ];
  }
}