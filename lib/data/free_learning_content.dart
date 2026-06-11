import '../models/learning_section_model.dart';

const freeLearningSections = [

  LearningSectionModel(
    id: "kids",
    title: "Tiny Explorers",
    subtitle: "Fun learning for young minds",
    image: "assets/free/kids.png",
    route: "/kids",
    courseCount: 12,
    featured: true,
  ),

  LearningSectionModel(
    id: "school",
    title: "School Success",
    subtitle: "Build stronger concepts",
    image: "assets/free/school.png",
    route: "/school",
    courseCount: 18,
    featured: true,
  ),

  LearningSectionModel(
    id: "students",
    title: "Campus Ready",
    subtitle: "Placement & career skills",
    image: "assets/free/student.png",
    route: "/students",
    courseCount: 15,
    featured: false,
  ),

  LearningSectionModel(
    id: "professional",
    title: "Career Growth",
    subtitle: "Upgrade your skills",
    image: "assets/free/professional.png",
    route: "/professional",
    courseCount: 20,
    featured: true,
  ),
];