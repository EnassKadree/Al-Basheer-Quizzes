part of 'lists.dart';

extension Exams on Lists
{
  List<Exam> dummyExams()
  {
    return  
    [
      Exam(
        id: 1,
        subjectName: "رياضيات",
        unitName: "الأشعة والجبر",
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
      Exam(
        id: 2,
        subjectName: "علوم",
        unitName: "الجهاز العصبي",
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
      Exam(
        id: 3,
        subjectName: "فيزياء",
        unitName: "النواس الثقلي المركب",
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
      Exam(
        id: 4,
        subjectName: "إنكليزي",
        unitName: "",
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
      Exam(
        id: 5,
        subjectName: "كيمياء",
        unitName: "",
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
    ];
  }
}