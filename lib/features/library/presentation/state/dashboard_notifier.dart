import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:marcus_evans/features/library/domain/book_entity.dart';
import 'package:marcus_evans/features/library/presentation/state/dashboard_state.dart';

final dashboardProvider = NotifierProvider<DashboardNotifier, DashboardState>(
  DashboardNotifier.new,
);

class DashboardNotifier extends Notifier<DashboardState> {
  @override
  DashboardState build() {
    return DashboardState(
      allBooks: _mockInitialData,
      currentRole: UserRole.admin,
      searchQuery: '',
      selectedAuthorFilter: '',
      selectedStatusFilter: null,
    );
  }

  // change role, update search, update author filter, update status filter
  void changeRole(UserRole role) {
    state = state.copyWith(currentRole: role);
  }

  void updateSearch(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void updateAuthorFilter(String author) {
    state = state.copyWith(selectedAuthorFilter: author);
  }

  void updateStatusFilter(BookStatus? status) {
    state = state.copyWith(selectedStatusFilter: status);
  }

  // Crud Operations: add book, edit book, delete book, change book status
  void addBook({
    required String id,
    required String title,
    required String author,
    required int publishedYear,
    required String category,
    required String coverImage,
    required BookStatus status,
  }) {
    final newBook = BookEntity(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      author: author,
      publishedYear: publishedYear,
      category: category,
      coverImage: coverImage,
      status: status,
    );
    state = state.copyWith(allBooks: [...state.allBooks, newBook]);
  }

  void editBook(
    String id, {
    required String title,
    required String author,
    required int publishedYear,
    required String category,
    required String coverImage,
    required BookStatus status,
  }) {
    final updatedList = state.allBooks.map((book) {
      if (book.id == id) {
        return book.copyWith(
          title: title,
          author: author,
          publishedYear: publishedYear,
          category: category,
          coverImage: coverImage,
          status: status,
        );
      }
      return book;
    }).toList();
    state = state.copyWith(allBooks: updatedList);
  }

  void deleteBook(String id) {
    final updatedList = state.allBooks.where((book) => book.id != id).toList();
    state = state.copyWith(allBooks: updatedList);
  }

  void changeBookStatus(String id, BookStatus status) {
    final updatedList = state.allBooks.map((b) {
      if (b.id == id) {
        return b.copyWith(status: status);
      }
      return b;
    }).toList();
    state = state.copyWith(allBooks: updatedList);
  }

  static final List<BookEntity> _mockInitialData = [
    const BookEntity(
      id: '1',
      title: "The Great Gatsby",
      author: "F. Scott Fitzgerald",
      publishedYear: 1925,
      category: "Classic Fiction",
      coverImage: "https://picsum.photos/200/300?random=1",
      status: BookStatus.available,
    ),
    const BookEntity(
      id: '2',
      title: "To Kill a Mockingbird",
      author: "Harper Lee",
      publishedYear: 1960,
      category: "Classic Fiction",
      coverImage: "https://picsum.photos/200/300?random=2",
      status: BookStatus.issued,
    ),
    const BookEntity(
      id: '3',
      title: "1984",
      author: "George Orwell",
      publishedYear: 1949,
      category: "Dystopian",
      coverImage: "https://picsum.photos/200/300?random=3",
      status: BookStatus.reserved,
    ),
    const BookEntity(
      id: '4',
      title: "Pride and Prejudice",
      author: "Jane Austen",
      publishedYear: 1813,
      category: "Romance",
      coverImage: "https://picsum.photos/200/300?random=4",
      status: BookStatus.available,
    ),
    const BookEntity(
      id: '5',
      title: "The Hobbit",
      author: "J.R.R. Tolkien",
      publishedYear: 1937,
      category: "Fantasy",
      coverImage: "https://picsum.photos/200/300?random=5",
      status: BookStatus.issued,
    ),
    const BookEntity(
      id: '6',
      title: "Harry Potter and the Sorcerer's Stone",
      author: "J.K. Rowling",
      publishedYear: 1997,
      category: "Fantasy",
      coverImage: "https://picsum.photos/200/300?random=6",
      status: BookStatus.available,
    ),
    const BookEntity(
      id: '7',
      title: "The Catcher in the Rye",
      author: "J.D. Salinger",
      publishedYear: 1951,
      category: "Literary Fiction",
      coverImage: "https://picsum.photos/200/300?random=7",
      status: BookStatus.reserved,
    ),
    const BookEntity(
      id: '8',
      title: "The Alchemist",
      author: "Paulo Coelho",
      publishedYear: 1988,
      category: "Adventure",
      coverImage: "https://picsum.photos/200/300?random=8",
      status: BookStatus.available,
    ),
    const BookEntity(
      id: '9',
      title: "Atomic Habits",
      author: "James Clear",
      publishedYear: 2018,
      category: "Self Help",
      coverImage: "https://picsum.photos/200/300?random=9",
      status: BookStatus.issued,
    ),
    const BookEntity(
      id: '10',
      title: "Clean Code",
      author: "Robert C. Martin",
      publishedYear: 2008,
      category: "Programming",
      coverImage: "https://picsum.photos/200/300?random=10",
      status: BookStatus.available,
    ),
    const BookEntity(
      id: '11',
      title: "Flutter in Action",
      author: "Eric Windmill",
      publishedYear: 2019,
      category: "Programming",
      coverImage: "https://picsum.photos/200/300?random=11",
      status: BookStatus.reserved,
    ),
    const BookEntity(
      id: '12',
      title: "Rich Dad Poor Dad",
      author: "Robert Kiyosaki",
      publishedYear: 1997,
      category: "Finance",
      coverImage: "https://picsum.photos/200/300?random=12",
      status: BookStatus.available,
    ),
  ];
}
