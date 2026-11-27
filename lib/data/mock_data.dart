import 'vacancy.dart';
import 'application.dart';

const mockVacancies = [
  Vacancy(
    1,
    'Junior Python Developer',
    'Orange',
    'Chișinău',
    1200,
  ),
  Vacancy(
    2,
    'Data Analyst',
    'MAIB',
    'Chișinău',
    1500,
  ),
  Vacancy(
    3,
    'Business Analyst',
    'Moldcell',
    'Chișinău',
    1300,
  ),
  Vacancy(
    4,
    'Project Manager',
    'Endava',
    'Chișinău',
    1600,
  ),
  Vacancy(
    5,
    'UI/UX Designer',
    'Amdaris',
    'Chișinău',
    1400,
  ),
  Vacancy(
    6,
    'QA Engineer',
    'Allied Testing',
    'Chișinău',
    1100,
  ),
];

// Seed откликов (раньше лежал прямо в applications_screen.dart)
const mockApplications = [
  Application(1, 'Junior Python Developer', 'Orange', '01 October 2026', 'Under review'),
  Application(2, 'Data Analyst', 'MAIB', '28 September 2026', 'Sent'),
  Application(3, 'Business Analyst', 'Moldcell', '25 September 2026', 'Interview'),
  Application(4, 'Project Manager', 'Endava', '20 September 2026', 'Under review'),
  Application(5, 'UI/UX Designer', 'Amdaris', '18 September 2026', 'Rejected'),
  Application(6, 'QA Engineer', 'Allied Testing', '15 September 2026', 'Sent'),
];