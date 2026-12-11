import 'package:booknest_exam/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final authController = Get.find<AuthController>();

  int selectedTab = 0;
  String searchText = '';

  final savedTitles = <String>{'The Silent Forest'};

  final books = [
    {
      'title': 'The Silent Forest',
      'author': 'Daniel Brooks',
      'rating': '4.7',
      'image':
          'https://images.unsplash.com/photo-1448375240586-882707db888b?w=240&q=80',
    },
    {
      'title': 'The Hidden Forest',
      'author': 'Sana Riaz',
      'rating': '4.3',
      'image':
          'https://images.unsplash.com/photo-1473448912268-2022ce9509d8?w=240&q=80',
    },
    {
      'title': 'The Golden Forest',
      'author': 'Rosa Lin',
      'rating': '5.0',
      'image':
          'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=240&q=80',
    },
    {
      'title': 'The Last Forest',
      'author': 'Arif Nasir',
      'rating': '4.2',
      'image':
          'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=240&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    final screenheight = MediaQuery.of(context).size.height;

    final visibleBooks = books.where((book) {
      final title = book['title']!;
      final author = book['author']!;

      if (selectedTab == 1) {
        return savedTitles.contains(title);
      }

      final query = searchText.trim().toLowerCase();
      return title.toLowerCase().contains(query) ||
          author.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF9F8FD),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenwidth * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: screenheight * 0.045),

              if (selectedTab == 0) ...[
                Obx(() {
                  final name = authController.user['name']?.toString() ?? '';

                  return Text(
                    name.isEmpty ? 'Hello, reader' : 'Hello, $name',
                    style: GoogleFonts.poppins(
                      fontSize: screenwidth * 0.06,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1C1B2E),
                    ),
                  );
                }),
                Text(
                  'What will you read today?',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: const Color(0xFF737386),
                  ),
                ),
                SizedBox(height: screenheight * 0.025),

                TextField(
                  onChanged: (value) {
                    setState(() {
                      searchText = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search by title or author',
                    hintStyle: GoogleFonts.poppins(
                      fontSize: 14,
                      color: const Color(0xFF737386),
                    ),
                    prefixIcon: const Icon(Icons.search, size: 21),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE8E7ED)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE8E7ED)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF6554C0)),
                    ),
                  ),
                ),
                SizedBox(height: screenheight * 0.022),
              ],

              Text(
                ['Discover Books', 'Saved Books', 'Profile'][selectedTab],
                style: GoogleFonts.poppins(
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1C1B2E),
                ),
              ),
              const SizedBox(height: 14),

              if (selectedTab == 2)
                Obx(() {
                  return ListTile(
                    tileColor: Colors.white,
                    leading: const Icon(
                      Icons.person_outline,
                      color: Color(0xFF6554C0),
                    ),
                    title: Text(authController.user['name']?.toString() ?? ''),
                    subtitle: Text(authController.user['email']?.toString() ?? ''),
                  );
                })
              else if (visibleBooks.isEmpty)
                Expanded(
                  child: Center(
                    child: Text(
                      selectedTab == 1
                          ? 'Your saved books will appear here.'
                          : 'No books match your search.',
                      style: GoogleFonts.poppins(color: Colors.black54),
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView.separated(
                    itemCount: visibleBooks.length,
                    padding: const EdgeInsets.only(bottom: 12),
                    separatorBuilder: (context, index) {
                      return const SizedBox(height: 10);
                    },
                    itemBuilder: (context, index) {
                      final book = visibleBooks[index];
                      final title = book['title']!;
                      final isSaved = savedTitles.contains(title);

                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            // Network image and title form the book cover.
                            ClipRRect(
                              borderRadius: BorderRadius.circular(7),
                              child: SizedBox(
                                width: screenwidth * 0.165,
                                height: screenwidth * 0.25,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.network(
                                      book['image']!,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return const ColoredBox(
                                          color: Color(0xFF37564A),
                                        );
                                      },
                                    ),
                                    Container(color: Colors.black38),
                                    Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: Text(
                                        title.toUpperCase(),
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.lora(
                                          fontSize: screenwidth * 0.029,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF1C1B2E),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    book['author']!,
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: const Color(0xFF737386),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.star_rounded,
                                        size: 17,
                                        color: Color(0xFFFFB849),
                                      ),
                                      const SizedBox(width: 3),
                                      Text(
                                        book['rating']!,
                                        style: GoogleFonts.poppins(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            IconButton(
                              tooltip: isSaved ? 'Remove from Saved' : 'Save book',
                              icon: Icon(
                                isSaved ? Icons.bookmark : Icons.bookmark_border,
                                color: isSaved
                                    ? const Color(0xFF6554C0)
                                    : const Color(0xFF737386),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (isSaved) {
                                    savedTitles.remove(title);
                                  } else {
                                    savedTitles.add(title);
                                  }
                                });
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedTab,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF6554C0),
        unselectedItemColor: const Color(0xFF737386),
        onTap: (index) {
          FocusScope.of(context).unfocus();
          setState(() {
            selectedTab = index;
            searchText = '';
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border),
            label: 'Saved',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}