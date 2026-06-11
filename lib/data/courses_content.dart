import '../models/course_model.dart';

const List<CourseModel> coursesContent = [

  // ===============================
  // SCHOOL
  // ===============================

  CourseModel(
    id: "math_001",
    learningPathId: "school_math",
    title: "Mathematics Fundamentals",
    shortDescription:
        "Numbers, Addition, Subtraction, Geometry and Logical Thinking",
    description:
        "Master mathematics from basic numbers to advanced problem solving using interactive lessons.",
    category: "Mathematics",
    instructor: "OMKI Mathematics Team",
    difficulty: "Beginner",
    durationMinutes: 180,
    totalLessons: 24,
    xpReward: 300,
    certificateEnabled: true,
    rating: 4.9,
    students: 25480,
    isBestSeller: true,
    price: 0,
  ),

  CourseModel(
    id: "science_001",
    learningPathId: "school_science",
    title: "Science Explorer",
    shortDescription:
        "Physics, Chemistry, Biology and Environment",
    description:
        "Interactive science learning with experiments and quizzes.",
    category: "Science",
    instructor: "OMKI Science Team",
    difficulty: "Beginner",
    durationMinutes: 220,
    totalLessons: 28,
    xpReward: 350,
    certificateEnabled: true,
    rating: 4.8,
    students: 18240,
    isBestSeller: true,
    price: 0,
  ),

  CourseModel(
    id: "english_001",
    learningPathId: "school_english",
    title: "English Communication",

    shortDescription:
        "Grammar, Vocabulary and Speaking",

    description:
        "Improve reading, writing, grammar and communication skills.",

    category: "English",

    instructor: "OMKI English Faculty",

    difficulty: "Beginner",

    durationMinutes: 200,

    totalLessons: 25,

    xpReward: 300,

    certificateEnabled: true,

    rating: 4.9,

    students: 16210,

    price: 0,
  ),

  CourseModel(
    id: "computer_001",

    learningPathId: "school_computer",

    title: "Computer Basics",

    shortDescription:
        "Computer, Internet and AI Basics",

    description:
        "Learn modern computer skills for school and career.",

    category: "Computer",

    instructor: "OMKI Tech Team",

    difficulty: "Beginner",

    durationMinutes: 180,

    totalLessons: 20,

    xpReward: 250,

    certificateEnabled: true,

    rating: 5,

    students: 11230,

    price: 0,
  ),

  // ===============================
  // PROFESSIONAL
  // ===============================

  CourseModel(
    id: "flutter_001",

    learningPathId: "professional_flutter",

    title: "Flutter App Development",

    shortDescription:
        "Build Android, iOS & Web Apps",

    description:
        "Complete Flutter development with real projects.",

    category: "Development",

    instructor: "OMKI Academy",

    difficulty: "Intermediate",

    durationMinutes: 960,

    totalLessons: 96,

    xpReward: 1000,

    certificateEnabled: true,

    rating: 4.9,

    students: 8500,

    isBestSeller: true,

    price: 999,
  ),

  CourseModel(
    id: "ai_001",

    learningPathId: "professional_ai",

    title: "AI & ChatGPT Masterclass",

    shortDescription:
        "Artificial Intelligence & Automation",

    description:
        "Prompt engineering, AI tools, automation and business AI.",

    category: "Artificial Intelligence",

    instructor: "OMKI AI Team",

    difficulty: "Intermediate",

    durationMinutes: 720,

    totalLessons: 70,

    xpReward: 850,

    certificateEnabled: true,

    rating: 4.9,

    students: 9300,

    isBestSeller: true,

    price: 1499,
  ),

  CourseModel(
    id: "python_001",

    learningPathId: "professional_python",

    title: "Python Programming",

    shortDescription:
        "Programming from Basics to Advanced",

    description:
        "Learn Python with projects and AI integration.",

    category: "Programming",

    instructor: "OMKI Coding Team",

    difficulty: "Beginner",

    durationMinutes: 840,

    totalLessons: 82,

    xpReward: 900,

    certificateEnabled: true,

    rating: 4.8,

    students: 7600,

    price: 799,
  ),
];