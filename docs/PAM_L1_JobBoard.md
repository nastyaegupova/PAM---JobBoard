# PAM Laboratory 1: JobBoard

## Title page

- University: Technical University of Moldova
- Faculty: Computers, Informatics and Microelectronics
- Department: Software Engineering and Automation
- Discipline: Mobile Application Programming (PAM)
- Laboratory: No. 1 - Development environment, Dart language and topic selection
- Student: **Fill in before submission**
- Group: **Fill in before submission**
- Lecturer: Ionel Antohi
- Academic year: 2026-2027

## Part A - Environment and demo application

The local Flutter executable is not available in the current development shell, so the required environment commands could not be run here. Before submission, run and paste the complete output of:

```text
flutter --version
flutter doctor
flutter devices
```

Also run the course demo in a clean Flutter workspace with `flutter create hello_pam`, `cd hello_pam`, and `flutter run`; record the exact Android emulator or physical device name and confirm that the counter increments.

## Part B - Dart exercises

The complete source is in `lib/dart_exercises.dart`; the runnable examples are in `bin/l1_exercises.dart`. Run them with `dart run bin/l1_exercises.dart`.

### E1 - Variables and null safety

`parseOrDefault(String? input, int fallback)` uses `int.tryParse` and `??`, without the `!` operator.

Expected results: `42`, `0`, `7`, `-1`.

### E2 - Collections and functional methods

`promotedAverage(List<int> grades)` filters passing grades with `where`, maps them to doubles, and reduces the sum. It returns `0.0` when the filtered list is empty.

Expected results: `7.75`, `9.666666666666666`, `0.0`.

### E3 - Named and optional parameters

`formatPrice(double amount, {String currency = 'MDL', int decimals = 2})` uses `toStringAsFixed`.

Expected results: `12.50 MDL`, `12.50 MDL`, `100.00 EUR`, `7.5 USD`.

### E4 - Classes

`Student` has the main and `Student.guest()` constructors, `toString`, value equality, and a matching `hashCode`.

Expected results include `Student(Ana Rusu, TI-231)`, `Student(Guest, —)`, equality `true`, and a set length of `1` for duplicate values.

### E5 - Mixin

`Loggable` is used by `CartService` and `AuthService`; each log line is prefixed with `runtimeType`.

Expected output includes `[CartService] товар добавлен: Paracetamol` and `[AuthService] пользователь вошёл: ana.rusu`.

### E6 - Asynchronous programming

`fetchProfile(String username)` waits two seconds with `Future.delayed`. The async `main` prints the loading message, awaits the profile, then prints `Готово.`.

## Part C - Mini-specification: T18 - JobBoard

### Target audience

JobBoard is for university students who want IT internships, part-time roles, and entry-level opportunities compatible with their studies. It reduces the time spent searching across scattered sources by combining relevant vacancies, filters, and application tracking in one mobile app.

### Screens

Login / Registration; IT vacancies list with search and filters; vacancy details; application form; My applications; user profile.

### Entities

- `JobPost`: `id`, `title`, `company`, `salaryRange`, `techStack`, `schedule`.
- `Application`: `id`, `jobPostId`, `userId`, `cvUrl`, `message`, `status`.

### Why this topic

Students often have the skills for an IT role but miss opportunities because the search process is fragmented and full-time listings dominate general job boards. Building JobBoard connects a practical student need with a clear mobile workflow: discover a suitable role, understand its requirements, apply with a short message, and follow the status in one place.

## Manual checks before submission

Run `flutter pub get`, `flutter analyze`, `flutter test`, and the app on an Android emulator or phone. Verify login and registration validation, vacancy search, vacancy details, application form validation, bottom navigation, and application status. Fill in the student, group, device, and lecturer-specific Part A details, then export this report as `PAM_L1_StudentName.pdf`.
