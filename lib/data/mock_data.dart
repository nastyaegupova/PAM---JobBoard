class Vacancy {
  final int id;
  final String title;
  final String company;
  final String location;
  final double salary;

  const Vacancy(
      this.id,
      this.title,
      this.company,
      this.location,
      this.salary,
      );
}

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