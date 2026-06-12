import 'package:equatable/equatable.dart';

enum BookStatus { available, issued, reserved }

enum UserRole { admin, librarian, viewer }

class BookEntity extends Equatable {
  final String id;
  final String title;
  final String author;
  final int publishedYear;
  final String category;
  final String coverImage;
  final BookStatus status;

  const BookEntity({
    required this.id,
    required this.title,
    required this.author,
    required this.publishedYear,
    required this.category,
    required this.coverImage,
    required this.status,
  });

  BookEntity copyWith({
    String? id,
    String? title,
    String? author,
    int? publishedYear,
    String? category,
    String? coverImage,
    BookStatus? status,
  }) {
    return BookEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      publishedYear: publishedYear ?? this.publishedYear,
      category: category ?? this.category,
      coverImage: coverImage ?? this.coverImage,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    author,
    publishedYear,
    category,
    coverImage,
    status,
  ];
}
