import 'package:flutter/material.dart';
import '../dulieu.dart';

// Định nghĩa callback khi trạng thái checkbox thay đổi
typedef BookToggleCallback = void Function(Book book, bool isBorrowed);

class BookListWidget extends StatelessWidget {
  final List<Book> books;
  final Student? currentStudent;
  final BookToggleCallback? onToggle;
  final bool isManagementMode;

  const BookListWidget({
    super.key,
    required this.books,
    required this.currentStudent,
    required this.onToggle,
    this.isManagementMode = true,
  });

  Widget _buildStaticListTile(Book book) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: ListTile(
          leading: const Icon(Icons.menu_book, color: Colors.blueGrey),
          title: Text(book.title, style: const TextStyle(fontWeight: FontWeight.w500)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          onTap: () {
            // Có thể thêm chức năng xem chi tiết sách ở đây
          },
        ),
      ),
    );
  }

  // Tạo Widget danh sách sách cho chế độ quản lý (có Checkbox)
  Widget _buildManagementListTile(BuildContext context, Book book) {
    if (currentStudent == null || onToggle == null) return const SizedBox.shrink();

    bool isChecked = currentStudent!.borrowedBookIds.contains(book.bookId);

    // Ở chế độ quản lý, ta chỉ hiển thị những cuốn sách đang mượn
    // Nếu isManagementMode=true và sách không mượn -> ẩn đi (SizedBox.shrink)
    if (isManagementMode && !isChecked) {
      return const SizedBox.shrink(); 
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: CheckboxListTile(
          title: Text(book.title),
          subtitle: Text('ID: ${book.bookId}'),
          value: isChecked,
          onChanged: (bool? newValue) {
            onToggle!(book, newValue!); // Gọi callback để thay đổi trạng thái trong State cha
          },
          activeColor: Colors.red.shade700, 
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    
    // Lọc sách nếu ở chế độ quản lý và chỉ muốn hiển thị sách đang mượn
    List<Book> displayBooks = books;
    if (isManagementMode && currentStudent != null) {
        displayBooks = books.where((book) => currentStudent!.borrowedBookIds.contains(book.bookId)).toList();
    }
    
    // Nếu ở chế độ quản lý và không mượn sách nào, hiển thị thông báo
    if (isManagementMode && displayBooks.isEmpty) {
        return const Padding(
            padding: EdgeInsets.only(top: 20.0),
            child: Center(
              child: Text(
                'Sinh viên này chưa mượn cuốn sách nào.\n Nhấn \'Thêm\' để bắt đầu hành trình đọc sách!',
                style: TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ),
        );
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 20.0, bottom: 10.0),
          child: Text(
            isManagementMode ? 'Danh sách sách' : 'Toàn bộ sách trong Thư viện (${books.length})',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
        ),
        
        // Vùng chứa danh sách sách (có nền xám nhạt)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.grey.shade200, 
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: displayBooks.map((book) {
              return isManagementMode 
                ? _buildManagementListTile(context, book)
                : _buildStaticListTile(book);
            }).toList(),
          ),
        ),
      ],
    );
  }
}
