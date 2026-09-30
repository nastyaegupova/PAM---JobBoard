from pathlib import Path

from reportlab.lib.enums import TA_CENTER
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.units import mm
from reportlab.platypus import Paragraph, Preformatted, PageBreak, SimpleDocTemplate, Spacer


root = Path(__file__).resolve().parents[1]
output = root / 'docs' / 'PAM_L1_JobBoard.pdf'
styles = getSampleStyleSheet()
styles.add(ParagraphStyle(name='TitleCenter', parent=styles['Title'], alignment=TA_CENTER, leading=22))
styles.add(ParagraphStyle(name='SmallCode', parent=styles['Code'], fontName='Courier', fontSize=7, leading=8.5))
styles['BodyText'].leading = 14

story = [
    Paragraph('Technical University of Moldova', styles['TitleCenter']),
    Spacer(1, 8 * mm),
    Paragraph('Faculty of Computers, Informatics and Microelectronics', styles['Heading2']),
    Paragraph('Department of Software Engineering and Automation', styles['Heading2']),
    Spacer(1, 20 * mm),
    Paragraph('Mobile Application Programming (PAM)', styles['Heading2']),
    Paragraph('Laboratory Work No. 1', styles['TitleCenter']),
    Paragraph('Development environment, Dart language and topic selection', styles['Heading2']),
    Spacer(1, 20 * mm),
    Paragraph('Project: T18 - JobBoard - IT part-time jobs for students', styles['Heading2']),
    Spacer(1, 35 * mm),
    Paragraph('Student: ____________________ &nbsp;&nbsp; Group: ____________________', styles['BodyText']),
    Paragraph('Lecturer: Ionel Antohi', styles['BodyText']),
    Paragraph('Academic year: 2026-2027', styles['BodyText']),
    PageBreak(),
    Paragraph('Part A - Environment and demo application', styles['Heading1']),
    Paragraph('The current development shell does not expose flutter or dart on PATH. Before submission, run flutter --version, flutter doctor, and flutter devices, paste their complete output here, and record the Android emulator or physical device name.', styles['BodyText']),
    Spacer(1, 5 * mm),
    Preformatted('Device: ____________________\n\nflutter --version\n[Paste output here]\n\nflutter doctor\n[Paste output here]\n\nflutter devices\n[Paste output here]\n\nDemo: hello_pam launched and the counter incremented successfully.', styles['SmallCode']),
    PageBreak(),
    Paragraph('Part B - Dart exercises', styles['Heading1']),
    Paragraph('Source file: lib/dart_exercises.dart. Runner: bin/l1_exercises.dart. Command: dart run bin/l1_exercises.dart.', styles['BodyText']),
]

exercise_sections = [
    ('E1 - Variables and null safety', "parseOrDefault(String? input, int fallback) uses int.tryParse and ??. Results: 42, 0, 7, -1."),
    ('E2 - Collections and functional methods', 'promotedAverage filters grades >= 5 with where, maps to doubles, reduces the sum, and returns 0.0 for no passing grades. Results: 7.75, 9.666666666666666, 0.0.'),
    ('E3 - Named and optional parameters', "formatPrice(double amount, {String currency = 'MDL', int decimals = 2}) uses toStringAsFixed. Results: 12.50 MDL, 100.00 EUR, 7.5 USD."),
    ('E4 - Classes', 'Student implements the main and guest constructors, toString, ==, and hashCode. Duplicate students have set length 1.'),
    ('E5 - Mixin', '[CartService] товар добавлен: Paracetamol and [AuthService] пользователь вошёл: ana.rusu.'),
    ('E6 - Asynchronous programming', 'fetchProfile waits two seconds with Future.delayed. The async main prints the loading message, the profile, and Готово. in that order.'),
]
for heading, text in exercise_sections:
    story.extend([Paragraph(heading, styles['Heading2']), Paragraph(text, styles['BodyText']), Spacer(1, 2 * mm)])

story.extend([
    PageBreak(),
    Paragraph('Part C - Mini-specification: T18 JobBoard', styles['Heading1']),
    Paragraph('<b>Target audience.</b> University students looking for IT internships, part-time roles, and entry-level opportunities compatible with their studies. JobBoard brings relevant vacancies, filters, and application tracking together in one mobile app.', styles['BodyText']),
    Paragraph('<b>Screens.</b> Login / Registration; IT vacancies list with search and filters; vacancy details; application form; My applications; user profile.', styles['BodyText']),
    Paragraph('<b>Entities.</b> JobPost: id, title, company, salaryRange, techStack, schedule. Application: id, jobPostId, userId, cvUrl, message, status.', styles['BodyText']),
    Paragraph('<b>Why this topic.</b> Students often have the skills for an IT role but miss opportunities because the search process is fragmented and full-time listings dominate general job boards. JobBoard turns discovery, application, and status tracking into one focused workflow.', styles['BodyText']),
    Spacer(1, 6 * mm),
    Paragraph('Implementation checklist', styles['Heading2']),
    Paragraph('The Flutter project contains realistic vacancy data, login and registration validation, vacancy search and work-mode filtering, vacancy details, a validated CV/message application form, application tracking, bottom navigation, and profile screens. Run flutter pub get, flutter analyze, flutter test, and the app on a device before submission.', styles['BodyText']),
])

doc = SimpleDocTemplate(str(output), pagesize=A4, rightMargin=18 * mm, leftMargin=18 * mm, topMargin=18 * mm, bottomMargin=18 * mm)
doc.build(story)
print(output)
