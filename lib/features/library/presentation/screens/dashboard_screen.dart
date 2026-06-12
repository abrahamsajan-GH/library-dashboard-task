import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:marcus_evans/core/style_and_layout/app_constants.dart';
import 'package:marcus_evans/features/library/domain/book_entity.dart';
import 'package:marcus_evans/features/library/presentation/state/dashboard_notifier.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardProvider);
    final notifier = ref.read(dashboardProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Library Dashboard"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Role Selector
            Center(
              child: SegmentedButton<UserRole>(
                segments: const [
                  ButtonSegment(
                    value: UserRole.admin,
                    label: Text('Admin'),
                    icon: Icon(Icons.admin_panel_settings),
                  ),
                  ButtonSegment(
                    value: UserRole.librarian,
                    label: Text('Librarian'),
                    icon: Icon(Icons.local_library),
                  ),
                  ButtonSegment(
                    value: UserRole.viewer,
                    label: Text('Viewer'),
                    icon: Icon(Icons.person),
                  ),
                ],
                selected: {state.currentRole},
                onSelectionChanged: (Set<UserRole> newSelection) {
                  notifier.changeRole(newSelection.first);
                },
                style: SegmentedButton.styleFrom(
                  selectedBackgroundColor: Theme.of(
                    context,
                  ).primaryColor.withValues(alpha: 0.2),
                ),
              ),
            ),
            Constants.h24,

            // Stats overview
            GridView.count(
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              shrinkWrap: true,
              childAspectRatio: 1.15, // Adjusted to prevent bottom overflow
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              children: [
                StatCard(
                  title: "Total Books",
                  value: state.totalBooks.toString(),
                  icon: Icons.book,
                  color: Colors.blue,
                ),
                StatCard(
                  title: "Available",
                  value: state.availableBooks.toString(),
                  icon: Icons.check_circle,
                  color: Colors.green,
                ),
                StatCard(
                  title: "Issued",
                  value: state.issuedBooks.toString(),
                  icon: Icons.cancel,
                  color: Colors.red,
                ),
                StatCard(
                  title: "Reserved",
                  value: state.reservedBooks.toString(),
                  icon: Icons.warning,
                  color: Colors.orange,
                ),
              ],
            ),
            Constants.h24,

            // Search Input
            TextField(
              decoration: const InputDecoration(
                labelText: "Search by Title",
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: notifier.updateSearch,
            ),
            Constants.h16,

            // Filter Selectors
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    isExpanded: true,
                    decoration: const InputDecoration(
                      label: Text("Author"),
                      prefixIcon: Icon(Icons.person),
                    ),
                    initialValue: state.selectedAuthorFilter.isEmpty
                        ? "All"
                        : state.selectedAuthorFilter,
                    items: [
                      const DropdownMenuItem(
                        value: "All",
                        child: Text("All", overflow: TextOverflow.ellipsis),
                      ),
                      ...state.distinctAuthors.map(
                        (author) => DropdownMenuItem(
                          value: author,
                          child: Text(author, overflow: TextOverflow.ellipsis),
                        ),
                      ),
                    ],
                    onChanged: (value) => notifier.updateAuthorFilter(
                      value == "All" ? "" : (value ?? ""),
                    ),
                  ),
                ),
                Constants.w16,
                Expanded(
                  child: DropdownButtonFormField<BookStatus>(
                    isExpanded: true,
                    decoration: const InputDecoration(
                      label: Text("Status"),
                      prefixIcon: Icon(Icons.book),
                    ),
                    initialValue: state.selectedStatusFilter,
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text("All", overflow: TextOverflow.ellipsis),
                      ),
                      ...BookStatus.values.map(
                        (status) => DropdownMenuItem(
                          value: status,
                          child: Text(
                            status.name,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                    onChanged: notifier.updateStatusFilter,
                  ),
                ),
              ],
            ),
            Constants.h24,

            // Section Title & Add Trigger Action Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "Book Catalogue (${state.filteredBooks.length})",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                if (state.currentRole == UserRole.admin)
                  ElevatedButton.icon(
                    icon: const Icon(Icons.add),
                    onPressed: () => _showBookFormDialog(context, ref),
                    label: const Text("Add Book"),
                  ),
              ],
            ),
            Constants.h16,

            // Book List
            state.filteredBooks.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Text("No items match your selected filters."),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.filteredBooks.length,
                    itemBuilder: (context, index) {
                      final book = state.filteredBooks[index];
                      return BookCardWidget(
                        book: book,
                        currentRole: state.currentRole,
                        onDelete: () => notifier.deleteBook(book.id),
                        onChangeStatus: (status) =>
                            notifier.changeBookStatus(book.id, status),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}

void _showBookFormDialog(BuildContext context, WidgetRef ref) {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController authorController = TextEditingController();
  final TextEditingController publishedYearController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController coverImageController = TextEditingController();
  BookStatus? status = BookStatus.available;
  String? selectedAuthor;

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Add Book"),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            Constants.h12,
            TextField(
              controller: authorController,
              decoration: const InputDecoration(labelText: "Author"),
            ),
            Constants.h12,
            TextField(
              controller: publishedYearController,
              decoration: const InputDecoration(labelText: "Published Year"),
              keyboardType: TextInputType.number,
            ),
            Constants.h12,
            TextField(
              controller: categoryController,
              decoration: const InputDecoration(labelText: "Category"),
            ),
            Constants.h12,
            TextField(
              controller: coverImageController,
              decoration: const InputDecoration(labelText: "Cover Image URL"),
            ),
            Constants.h12,
            DropdownButtonFormField<String>(
              isExpanded: true,
              decoration: const InputDecoration(labelText: "Author Filter"),
              initialValue: selectedAuthor,
              items: [
                const DropdownMenuItem(
                  value: "All",
                  child: Text("All", overflow: TextOverflow.ellipsis),
                ),
                ...ref.read(dashboardProvider).distinctAuthors.map((author) {
                  return DropdownMenuItem(
                    value: author,
                    child: Text(author, overflow: TextOverflow.ellipsis),
                  );
                }),
              ],
              onChanged: (value) {
                selectedAuthor = value;
              },
            ),
            Constants.h12,
            DropdownButtonFormField<BookStatus>(
              isExpanded: true,
              decoration: const InputDecoration(labelText: "Status"),
              initialValue: status,
              items: [
                ...BookStatus.values.map((s) {
                  return DropdownMenuItem(
                    value: s,
                    child: Text(s.name, overflow: TextOverflow.ellipsis),
                  );
                }),
              ],
              onChanged: (value) {
                status = value;
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            ref
                .read(dashboardProvider.notifier)
                .addBook(
                  id: DateTime.now().toIso8601String(),
                  title: titleController.text.isNotEmpty
                      ? titleController.text
                      : "Unknown Title",
                  author: authorController.text.isNotEmpty
                      ? authorController.text
                      : "Unknown Author",
                  publishedYear:
                      int.tryParse(publishedYearController.text) ?? 2024,
                  category: categoryController.text.isNotEmpty
                      ? categoryController.text
                      : "General",
                  coverImage: coverImageController.text.isNotEmpty
                      ? coverImageController.text
                      : "https://picsum.photos/200/300?random=99",
                  status: status ?? BookStatus.available,
                );
            Navigator.pop(context);
          },
          child: const Text("Add Book"),
        ),
      ],
    ),
  );
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BookCardWidget extends StatelessWidget {
  final BookEntity book;
  final UserRole currentRole;
  final VoidCallback onDelete;
  final Function(BookStatus) onChangeStatus;

  const BookCardWidget({
    super.key,
    required this.book,
    required this.currentRole,
    required this.onDelete,
    required this.onChangeStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      clipBehavior: Clip.antiAlias,
      elevation: 4,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section
          Stack(
            children: [
              Image.network(
                book.coverImage,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  height: 200,
                  width: double.infinity,
                  color: Colors.grey.withValues(alpha: 0.2),
                  child: const Icon(
                    Icons.menu_book,
                    size: 60,
                    color: Colors.grey,
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    book.status.name.toUpperCase(),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: book.status == BookStatus.available
                          ? Colors.green
                          : book.status == BookStatus.issued
                          ? Colors.red
                          : Colors.orange,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Details Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.person, size: 16, color: Colors.grey),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        book.author,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: Colors.grey[700],
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      book.publishedYear.toString(),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Icon(Icons.category, size: 16, color: Colors.grey),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        book.category,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[700],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                // Action Buttons
                if (currentRole != UserRole.viewer) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0),
                    child: Divider(),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (currentRole == UserRole.admin)
                        TextButton.icon(
                          onPressed: onDelete,
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.redAccent,
                          ),
                          label: const Text(
                            "Delete",
                            style: TextStyle(color: Colors.redAccent),
                          ),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                          ),
                        ),
                      if (currentRole == UserRole.admin)
                        const SizedBox(width: 8),
                      PopupMenuButton<String>(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        onSelected: (action) {
                          final targetStatus = BookStatus.values.firstWhere(
                            (e) => e.name == action,
                          );
                          onChangeStatus(targetStatus);
                        },
                        itemBuilder: (context) => BookStatus.values
                            .where((s) => s != book.status)
                            .map(
                              (s) => PopupMenuItem(
                                value: s.name,
                                child: Row(
                                  children: [
                                    Icon(
                                      s == BookStatus.available
                                          ? Icons.check_circle_outline
                                          : s == BookStatus.issued
                                          ? Icons.remove_circle_outline
                                          : Icons.watch_later_outlined,
                                      size: 20,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                    const SizedBox(width: 8),
                                    Text('Mark as ${s.name}'),
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).primaryColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Change Status",
                                style: TextStyle(
                                  color: Theme.of(context).primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.arrow_drop_down,
                                color: Theme.of(context).primaryColor,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
