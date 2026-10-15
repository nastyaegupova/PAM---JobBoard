class Vacancy {
  final String title;
  final String company;
  final String location;
  final double salary;

  const Vacancy(
      this.title,
      this.company,
      this.location,
      this.salary,
      );
}

const mockVacancies = [
  Vacancy(
    'Junior Python Developer',
    'Orange',
    'Chișinău',
    1200,
  ),
  Vacancy(
    'Data Analyst',
    'MAIB',
    'Chișinău',
    1500,
  ),
  Vacancy(
    'Business Analyst',
    'Moldcell',
    'Chișinău',
    1300,
  ),
  Vacancy(
    'Project Manager',
    'Endava',
    'Chișinău',
    1600,
  ),
  Vacancy(
    'UI/UX Designer',
    'Amdaris',
    'Chișinău',
    1400,
  ),
  Vacancy(
    'QA Engineer',
    'Allied Testing',
    'Chișinău',
    1100,
  ),
];