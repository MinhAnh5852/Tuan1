class Book {
  final String bookId;
  final String title;
  
  Book(this.bookId, this.title);
}

class Student {
  final String studentId;
  final String name;
  // Danh sách ID sách sinh viên đang mượn
  List<String> borrowedBookIds;

  Student(this.studentId, this.name, {List<String>? borrowedBookIds})
      : borrowedBookIds = borrowedBookIds ?? [];
}