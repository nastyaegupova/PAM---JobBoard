// Вакансия — доменная модель. Этот файл останется и на L5.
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

  // Та же вакансия, но с другим id (нужно, когда хранилище выдаёт новый номер)
  Vacancy copyWith({int? id}) =>
      Vacancy(id ?? this.id, title, company, location, salary);
}