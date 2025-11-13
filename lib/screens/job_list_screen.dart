import 'package:flutter/material.dart';
import '../models/job_models.dart';
import '../widgets/job_card.dart';
import 'job_detail_screen.dart';


class JobListScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const JobListScreen({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
  });

  @override
  State<JobListScreen> createState() => _JobListScreenState();
}

class _JobListScreenState extends State<JobListScreen> {
  String selectedCategory = 'Designer';
  
  static const yellowColor = Color(0xFFFFD700);
  static const darkYellow = Color(0xFFB8860B);
  static const yellowWithOpacity10 = Color(0x1AFFD700);
  static const yellowWithOpacity20 = Color(0x33FFD700);
  static const yellowWithOpacity30 = Color(0x4DFFD700);
  static const darkYellowWithOpacity10 = Color(0x1AB8860B);
  static const darkYellowWithOpacity20 = Color(0x33B8860B);
  static const darkYellowWithOpacity30 = Color(0x4DB8860B);

  List<Job> get filteredJobs {
    return allJobs.where((job) => job.category == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: isDark ? darkYellow : yellowColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.work_outline,
                color: isDark ? Colors.black : Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'JobHub Archive',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(
              widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: isDark ? Colors.white : Colors.black,
            ),
            onPressed: widget.toggleTheme,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            // Search
            Container(
              height: 50,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2A2A2A) : const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark ? darkYellowWithOpacity20 : yellowWithOpacity20,
                ),
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: Icon(
                      Icons.search,
                      color: isDark ? Colors.white60 : Colors.grey[600],
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search for your dream job...',
                        hintStyle: TextStyle(
                          color: isDark ? Colors.white60 : Colors.grey,
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 15,
                        ),
                      ),
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildCategory('Designer', isDark),
                  const SizedBox(width: 12),
                  _buildCategory('Android', isDark),
                  const SizedBox(width: 12),
                  _buildCategory('Back-end', isDark),
                  const SizedBox(width: 12),
                  _buildCategory('Big Data', isDark),
                  const SizedBox(width: 12),
                  _buildCategory('Front-end', isDark),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: isDark ? darkYellowWithOpacity10 : yellowWithOpacity10,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: isDark ? darkYellowWithOpacity30 : yellowWithOpacity30,
                      ),
                    ),
                    child: Text(
                      selectedCategory.toUpperCase(),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: isDark ? darkYellow : yellowColor,
                      ),
                    ),
                  ),
                  Text(
                    'See all →',
                    style: TextStyle(
                      color: isDark ? darkYellow : yellowColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // The list of vacancies for the selected category
            Expanded(
              child: ListView.builder(
                itemCount: filteredJobs.length,
                itemBuilder: (context, index) {
                  final job = filteredJobs[index];
                  return JobCard(
                    job: job,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => JobDetailScreen(
                            job: job,
                            toggleTheme: widget.toggleTheme,
                            isDarkMode: widget.isDarkMode,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategory(String category, bool isDark) {
    final isSelected = selectedCategory == category;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = category;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected 
              ? (isDark ? darkYellow : yellowColor)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected 
                ? (isDark ? darkYellow : yellowColor)
                : (isDark ? const Color(0xFF404040) : const Color(0xFFD1D5DB)),
          ),
        ),
        child: Text(
          category,
          style: TextStyle(
            color: isSelected 
                ? (isDark ? Colors.black : Colors.white)
                : (isDark ? Colors.white : Colors.black),
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}