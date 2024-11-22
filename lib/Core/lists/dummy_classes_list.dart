part of 'lists.dart';

extension Classes on Lists
{
  List<SchoolClass> dummyClasses()
  {
    return  [
    SchoolClass(
      id: 1,
      name: "بكلوريا علمي",
      deletedAt: null,
      createdAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
      updatedAt: DateTime.parse("2024-11-21T15:12:45.000000Z").toString(),
    ),
  ];
  }
}