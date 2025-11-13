import 'package:flutter/material.dart';
import '../models/job_models.dart';

class JobCard extends StatelessWidget {
  final Job job;
  final VoidCallback onTap;

  const JobCard({
    super.key,
    required this.job,
    required this.onTap,
  });

  // Basic colors
  static const yellowColor = Color(0xFFFFD700);
  static const darkYellow = Color(0xFFB8860B);
  
  // Colors with transparency for yellow
  static const yellowWithOpacity10 = Color(0x1AFFD700);
  static const darkYellowWithOpacity10 = Color(0x1AB8860B);

  // Data for categories (color, icon, colors with transparency)
  static const _categoryData = {
    'Designer': _CategoryData(
      color: Colors.purple,
      icon: Icons.design_services,
      colorWithOpacity10: Color(0x1A6B46C1),
      colorWithOpacity30: Color(0x4D6B46C1),
    ),
    'Android': _CategoryData(
      color: Colors.green,
      icon: Icons.android,
      colorWithOpacity10: Color(0x1A059669),
      colorWithOpacity30: Color(0x4D059669),
    ),
    'Back-end': _CategoryData(
      color: Colors.orange,
      icon: Icons.storage,
      colorWithOpacity10: Color(0x1AD97706),
      colorWithOpacity30: Color(0x4DD97706),
    ),
    'Big Data': _CategoryData(
      color: Colors.red,
      icon: Icons.analytics,
      colorWithOpacity10: Color(0x1ADC2626),
      colorWithOpacity30: Color(0x4DDC2626),
    ),
    'Front-end': _CategoryData(
      color: Colors.blue,
      icon: Icons.code,
      colorWithOpacity10: Color(0x1A2563EB),
      colorWithOpacity30: Color(0x4D2563EB),
    ),
  };

  // Data for statuses
  static const _statusData = {
    'Applied': _StatusData(
      color: Colors.green,
      colorWithOpacity10: Color(0x1A059669),
      colorWithOpacity30: Color(0x4D059669),
    ),
    'Expires Soon': _StatusData(
      color: Colors.orange,
      colorWithOpacity10: Color(0x1AD97706),
      colorWithOpacity30: Color(0x4DD97706),
    ),
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final categoryData = _categoryData[job.category] ?? _defaultCategoryData;
    final statusData = job.status.isNotEmpty ? _statusData[job.status] : null;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: isDark ? const Color(0x33000000) : const Color(0x1A000000),
                blurRadius: 15,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(
              color: isDark ? const Color(0xFF404040) : const Color(0xFFF3F4F6),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top row with category and status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Category
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: categoryData.colorWithOpacity10,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          categoryData.icon,
                          size: 12,
                          color: categoryData.color,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          job.category,
                          style: TextStyle(
                            color: categoryData.color,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Status
                  if (statusData != null)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: statusData.colorWithOpacity10,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: statusData.colorWithOpacity30,
                        ),
                      ),
                      child: Text(
                        job.status,
                        style: TextStyle(
                          color: statusData.color,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Position name
              Text(
                job.position,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              
              // Company and location
              Row(
                children: [
                  Icon(Icons.business_center, size: 16, 
                      color: isDark ? Colors.white60 : Colors.grey[600]),
                  const SizedBox(width: 6),
                  Text(
                    job.company,
                    style: TextStyle(
                      fontSize: 14, 
                      color: isDark ? Colors.white70 : Colors.grey[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Icon(Icons.location_on, size: 16, 
                      color: isDark ? Colors.white60 : Colors.grey[600]),
                  const SizedBox(width: 6),
                  Text(
                    job.location,
                    style: TextStyle(
                      fontSize: 14, 
                      color: isDark ? Colors.white70 : Colors.grey[700],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              
              // Salary and type of work
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: isDark ? darkYellowWithOpacity10 : yellowWithOpacity10,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      job.salary,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isDark ? darkYellow : yellowColor,
                      ),
                    ),
                  ),
                  Text(
                    job.type,
                    style: TextStyle(
                      fontSize: 13,
                      color: isDark ? Colors.white60 : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Default data for unknown categories
  static const _defaultCategoryData = _CategoryData(
    color: yellowColor,
    icon: Icons.work,
    colorWithOpacity10: yellowWithOpacity10,
    colorWithOpacity30: Color(0x4DFFD700),
  );
}

// The data model for the category
class _CategoryData {
  final Color color;
  final IconData icon;
  final Color colorWithOpacity10;
  final Color colorWithOpacity30;

  const _CategoryData({
    required this.color,
    required this.icon,
    required this.colorWithOpacity10,
    required this.colorWithOpacity30,
  });
}

// The data model for the status
class _StatusData {
  final Color color;
  final Color colorWithOpacity10;
  final Color colorWithOpacity30;

  const _StatusData({
    required this.color,
    required this.colorWithOpacity10,
    required this.colorWithOpacity30,
  });
}