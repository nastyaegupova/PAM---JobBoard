// Отклик на вакансию — доменная модель. Останется и на L5.
class Application {
  final int id;          // НОВОЕ: номер отклика — чтобы удалить именно его
  final String vacancy;
  final String company;
  final String date;
  final String status;

  const Application(
      this.id,
      this.vacancy,
      this.company,
      this.date,
      this.status,
      );

  // Тот же отклик, но с другим id (номер новому отклику даёт хранилище)
  Application copyWith({int? id}) =>
      Application(id ?? this.id, vacancy, company, date, status);
}