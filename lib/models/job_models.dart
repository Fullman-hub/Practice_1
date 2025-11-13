class Job {
  final String id;
  final String position;
  final String company;
  final String location;
  final String salary;
  final String category;
  final String type;
  final String applyBefore;
  final String description;
  final List<String> responsibilities;
  final String status;

  Job({
    required this.id,
    required this.position,
    required this.company,
    required this.location,
    required this.salary,
    required this.category,
    required this.type,
    required this.applyBefore,
    required this.description,
    required this.responsibilities,
    this.status = '',
  });
}

// Job data for all categories
final List<Job> allJobs = [
  // DESIGNERs
  Job(
    id: '1',
    position: 'Junior UX Designer',
    company: 'Canva',
    location: 'Poystock',
    salary: '\$40-60k/yearly',
    category: 'Designer',
    type: 'Full-time',
    applyBefore: '03 June, 2025',
    description: 'Can you bring creative human-centered ideas to life and make great things happen beyond what meets the eye? We believe in teamwork, fun, complex projects, diverse perspectives, and simple solutions. How about you? We\'re looking for a like-minded designer to join our team.',
    responsibilities: [
      'Drive the design process with cross-functional partners and design leads.',
      'Design new experiences and patterns in a complex ecosystem and across platforms.',
      'Partner with UX Research and Content Strategies through the design process.',
      'Work closely with Product and Engineering to implement designs.',
    ],
  ),
  Job(
    id: '2',
    position: 'Junior Product Designer',
    company: 'Figma',
    location: 'Amsterdam',
    salary: '\$40-60k/yearly',
    category: 'Designer',
    type: 'Full-time',
    applyBefore: '02 June, 2025',
    description: 'Join our product design team to create amazing user experiences.',
    responsibilities: [
      'Create user-centered designs',
      'Collaborate with product managers',
      'Conduct user research',
    ],
    status: 'Applied',
  ),
  Job(
    id: '3',
    position: 'Middle motion Designer',
    company: 'Apple',
    location: 'New-York',
    salary: '\$60-80k/yearly',
    category: 'Designer',
    type: 'Full-time',
    applyBefore: '01 June, 2025',
    description: 'Create engaging motion graphics and animations.',
    responsibilities: [
      'Design motion graphics',
      'Animate user interfaces',
      'Create video content',
    ],
    status: 'Expires Soon',
  ),
  
  // ANDROIDs
  Job(
    id: '4',
    position: 'Junior Android developer',
    company: 'Supercell',
    location: 'Paris',
    salary: '\$40-60k/yearly',
    category: 'Android',
    type: 'Full-time',
    applyBefore: '08 June, 2025',
    description: 'Develop amazing Android applications with modern technologies.',
    responsibilities: [
      'Kotlin and Java development',
      'Work with Android frameworks',
      'Collaborate with design team',
    ],
  ),
  Job(
    id: '5',
    position: 'Middle Android developer',
    company: 'Google',
    location: 'Boston',
    salary: '\$70-85k/yearly',
    category: 'Android',
    type: 'Full-time',
    applyBefore: '09 June, 2025',
    description: 'Senior Android development position with leadership opportunities.',
    responsibilities: [
      'Lead Android development',
      'Mentor junior developers',
      'Architecture design',
    ],
  ),
  
  // BACKENDs
  Job(
    id: '6',
    position: 'Junior Backend Developer',
    company: 'Uber',
    location: 'Warshava',
    salary: '\$50-70k/yearly',
    category: 'Back-end',
    type: 'Full-time',
    applyBefore: '03 September, 2025',
    description: 'Backend development with modern technologies.',
    responsibilities: [
      'API development',
      'Database design',
      'System architecture',
    ],
  ),
  
  // BIG DATAs
  Job(
    id: '7',
    position: 'Data Scientist',
    company: 'Google',
    location: 'London',
    salary: '\$60-80k/yearly',
    category: 'Big Data',
    type: 'Full-time',
    applyBefore: '24 August, 2025',
    description: 'Work with big data and machine learning.',
    responsibilities: [
      'Data analysis',
      'Machine learning models',
      'Data visualization',
    ],
  ),
  
  // FRONTENDs
  Job(
    id: '8',
    position: 'Frontend Developer',
    company: 'Instagram',
    location: 'Munchen',
    salary: '\$45-65k/yearly',
    category: 'Front-end',
    type: 'Full-time',
    applyBefore: '16 July, 2025',
    description: 'Create beautiful and responsive web applications.',
    responsibilities: [
      'React/Vue development',
      'UI/UX implementation',
      'Performance optimization',
    ],
  ),
];