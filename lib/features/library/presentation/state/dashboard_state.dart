import 'package:equatable/equatable.dart';
import 'package:marcus_evans/features/library/domain/book_entity.dart';

class DashboardState extends Equatable {
  final List<BookEntity> allBooks;
  final UserRole currentRole;
  final String searchQuery;
  final String selectedAuthorFilter;
  final BookStatus? selectedStatusFilter;

  const DashboardState({
    required this.allBooks,
    required this.currentRole,
    required this.searchQuery,
    required this.selectedAuthorFilter,
    required this.selectedStatusFilter,
  });

  int get totalBooks => allBooks.length;

  int get availableBooks =>
      allBooks.where((book) => book.status == BookStatus.available).length;

  int get issuedBooks =>
      allBooks.where((book) => book.status == BookStatus.issued).length;

  int get reservedBooks =>
      allBooks.where((book) => book.status == BookStatus.reserved).length;

  List<BookEntity> get filteredBooks {
    return allBooks.where((book) {
      final matchesSearch = book.title.toLowerCase().contains(
        searchQuery.toLowerCase(),
      );

      final matchesAuthor =
          selectedAuthorFilter.isEmpty ||
          book.author.toLowerCase().contains(
            selectedAuthorFilter.toLowerCase(),
          );

      final matchesStatus =
          selectedStatusFilter == null || book.status == selectedStatusFilter;

      return matchesSearch && matchesAuthor && matchesStatus;
    }).toList();
  }

  List<String> get distinctAuthors {
    return allBooks.map((book) => book.author).toSet().toList();
  }

  DashboardState copyWith({
    List<BookEntity>? allBooks,
    UserRole? currentRole,
    String? searchQuery,
    String? selectedAuthorFilter,
    BookStatus? selectedStatusFilter,
    bool clearStatusFilter = false,
  }) {
    return DashboardState(
      allBooks: allBooks ?? this.allBooks,
      currentRole: currentRole ?? this.currentRole,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedAuthorFilter: selectedAuthorFilter ?? this.selectedAuthorFilter,
      selectedStatusFilter: clearStatusFilter
          ? null
          : (selectedStatusFilter ?? this.selectedStatusFilter),
    );
  }

  @override
  List<Object?> get props => [
    allBooks,
    currentRole,
    searchQuery,
    selectedAuthorFilter,
    selectedStatusFilter,
  ];
}
