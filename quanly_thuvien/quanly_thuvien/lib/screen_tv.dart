import 'package:flutter/material.dart';
import '../dulieu.dart';
import '../widget_tv.dart';

class LibraryManagementScreen extends StatefulWidget {
  const LibraryManagementScreen({super.key});

  @override
  State<LibraryManagementScreen> createState() => _LibraryManagementScreenState();
}

class _LibraryManagementScreenState extends State<LibraryManagementScreen> {
  // Trạng thái: Danh sách sinh viên
  List<Student> students = [
    Student('SV001', 'Nguyen Van A', borrowedBookIds: ['B001', 'B002']),
    Student('SV002', 'Tran Thi B', borrowedBookIds: ['B003']),
    Student('SV003', 'Le Van C'),
  ];
  
  // Trạng thái: Danh sách tất cả các quyển sách
  List<Book> books = [
    Book('B001', 'Lập trình di động'),
    Book('B002', 'Cơ sở dữ liệu'),
    Book('B003', 'Cấu trúc dữ liệu và giải thuật'),
    Book('B004', 'Giải tích 1'),
    Book('B005', 'Triết học Mác-Lênin'),
  ];

  // Trạng thái: Chỉ số của sinh viên đang được chọn
  int _currentStudentIndex = 0;

  // Trạng thái: Index của Bottom Navigation Bar
  int _selectedIndex = 0;
  
  // Getter lấy thông tin sinh viên hiện tại
  Student get _currentStudent => students[_currentStudentIndex];

  void _changeStudent() {
    setState(() {
      _currentStudentIndex = (_currentStudentIndex + 1) % students.length;
    });
  }

  // Hàm xử lý mượn/trả sách (Checkbox logic)
  void _toggleBookBorrowStatus(Book book, bool isBorrowed) {
    setState(() {
      if (isBorrowed) {
        // Mượn sách: Thêm BookId vào danh sách mượn
        if (!_currentStudent.borrowedBookIds.contains(book.bookId)) {
          _currentStudent.borrowedBookIds.add(book.bookId);
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('SV ${_currentStudent.name} đã mượn: ${book.title}')),
        );
      } else {
        // Trả sách: Xóa BookId khỏi danh sách mượn
        _currentStudent.borrowedBookIds.remove(book.bookId);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('SV ${_currentStudent.name} đã trả: ${book.title}')),
        );
      }
    });
  }

    // Hàm hiển thị hộp thoại cho sinh viên mượn thêm sách
  void _showBorrowBookDialog() {
    // Lọc ra danh sách sách CÓ THỂ MƯỢN (chưa được sinh viên hiện tại mượn)
    final availableBooks = books.where(
      (book) => !_currentStudent.borrowedBookIds.contains(book.bookId)
    ).toList();
    
    // Nếu không còn sách để mượn, hiển thị thông báo
    if (availableBooks.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Thư viện không còn sách nào khác để mượn!')),
      );
      return;
    }

    // Hiển thị hộp thoại mượn sách
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Mượn sách cho SV: ${_currentStudent.name}'),
          content: SizedBox(
            width: double.maxFinite,
            // Hiển thị danh sách các sách CÓ THỂ MƯỢN
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: availableBooks.length,
              itemBuilder: (context, index) {
                final book = availableBooks[index];
                
                // Sử dụng StatefulBuilder để có thể thay đổi trạng thái trong Dialog
                return StatefulBuilder(
                  builder: (BuildContext context, StateSetter dialogSetState) {
                    bool isChecked = _currentStudent.borrowedBookIds.contains(book.bookId);
                    
                    return CheckboxListTile(
                      title: Text(book.title),
                      subtitle: Text('ID: ${book.bookId}'),
                      value: isChecked,
                      onChanged: (bool? newValue) {
                        // Cập nhật trạng thái ngay trong Dialog và cả State chính
                        dialogSetState(() {
                          _toggleBookBorrowStatus(book, newValue!);
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      activeColor: Colors.green,
                    );
                  },
                );
              },
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Xong'),
            ),
          ],
        );
      },
    );
  }

  // Widget hiển thị thông tin sinh viên và nút Thay đổi
  Widget _buildStudentInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Sinh viên',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Text(
                  _currentStudent.name,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: _changeStudent,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
                child: const Text('Thay đổi', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Widget hiển thị danh sách sinh viên (Tab 2)
  Widget _buildStudentListTab() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Danh sách Sinh viên (${students.length})',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                final student = students[index];
                return ListTile(
                  leading: const Icon(Icons.person, color: Colors.blue),
                  title: Text(student.name),
                  subtitle: Text('Đang mượn: ${student.borrowedBookIds.length} sách'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Widget chứa nội dung của từng Tab
  Widget _buildContent() {
    switch (_selectedIndex) {
      case 0:
        // Tab Quản lý (Chỉ hiển thị sách đang mượn)
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // 1. Thông tin Sinh viên
              _buildStudentInfo(),
              
              // 2. Danh sách Sách đang mượn
              BookListWidget(
                books: books,
                currentStudent: _currentStudent,
                onToggle: _toggleBookBorrowStatus,
                isManagementMode: true, // TRUE: Chỉ hiển thị sách đang mượn
              ),
              
              const SizedBox(height: 30),
              
              // 3. Nút Thêm sách
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: _showBorrowBookDialog, // Mở Dialog nhập liệu
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 5,
                  ),
                  child: const Text('Thêm', style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      case 1:
        // Tab DS Sách (Hiển thị tất cả sách)
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: SingleChildScrollView(
            child: BookListWidget(
              books: books,
              currentStudent: null,
              onToggle: null,
              isManagementMode: false,
            ),
          ),
        );
      case 2:
        // Tab Sinh viên (Hiển thị tất cả sinh viên)
        return _buildStudentListTab();
      default:
        return const Center(child: Text("Tab không tồn tại"));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hệ thống\nQuản lý Thư viện',
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        toolbarHeight: 80,
        centerTitle: true,
      ),
      
      body: _buildContent(),
      
      // Thanh điều hướng dưới cùng (Bottom Navigation Bar)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.blue.shade700,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Quản lý', // Tab 0
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'DS Sách', // Tab 1
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Sinh viên', // Tab 2
          ),
        ],
      ),
    );
  }
}
