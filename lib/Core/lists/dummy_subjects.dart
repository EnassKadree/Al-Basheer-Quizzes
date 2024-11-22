part of 'lists.dart';

extension Subjects on Lists
{
  List<Subject> dummySubjects()
  {
    return  
    [
      Subject(
        id: 1,
        name: "رياضيات",
        image: AppAssets.subject1,
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
      Subject(
        id: 2,
        name: "علوم",
        image: AppAssets.subject2,
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
      Subject(
        id: 3,
        name: "فيزياء",
        image: AppAssets.subject3,
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
      Subject(
        id: 4,
        name: "إنكليزي",
        image: AppAssets.subject4,
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
      Subject(
        id: 5,
        name: "كيمياء",
        image: AppAssets.subject7,
        deletedAt: null,
        createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
        updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      ),
    ];
  }
}