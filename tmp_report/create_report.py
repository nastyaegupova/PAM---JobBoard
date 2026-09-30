from docx import Document
from docx.shared import Cm, Pt, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.table import WD_TABLE_ALIGNMENT
from docx.oxml import OxmlElement
from docx.oxml.ns import qn

OUT = r'C:\Users\Anastasia\StudioProjects\PAM1\PAM_L1_JobBoard.docx'
d = Document()
s = d.sections[0]
s.top_margin = Cm(2); s.bottom_margin = Cm(2); s.left_margin = Cm(2.5); s.right_margin = Cm(1.5)
for n, size in [('Normal',14), ('Title',20), ('Heading 1',16), ('Heading 2',14)]:
    st = d.styles[n]; st.font.name='Times New Roman'; st._element.rPr.rFonts.set(qn('w:eastAsia'),'Times New Roman'); st.font.size=Pt(size); st.font.color.rgb=RGBColor(0,0,0)
    if n != 'Normal': st.font.bold=True
d.styles['Normal'].paragraph_format.line_spacing=1.15

def add(text='', style='Normal', align=None, bold=False):
    p=d.add_paragraph(style=style)
    if align is not None: p.alignment=align
    if text: p.add_run(text).bold=bold
    return p

def add_table(rows):
    t=d.add_table(rows=0, cols=len(rows[0])); t.style='Table Grid'; t.alignment=WD_TABLE_ALIGNMENT.CENTER
    for ri,row in enumerate(rows):
        cells=t.add_row().cells
        for ci,val in enumerate(row):
            cells[ci].text=val
            for p in cells[ci].paragraphs:
                p.paragraph_format.space_after=Pt(0)
                for r in p.runs: r.font.name='Times New Roman'; r.font.size=Pt(12); r.bold=(ri==0)
            if ri==0:
                shd=OxmlElement('w:shd'); shd.set(qn('w:fill'),'D9EAF7'); cells[ci]._tc.get_or_add_tcPr().append(shd)
    d.add_paragraph()

for x in ['Министерство Образования и Исследований Республики Молдова','Технический Университет Молдовы','','Факультет Вычислительной Техники, Информатики и Микроэлектроники','Департамент Программной Инженерии и Автоматики']:
    add(x, align=WD_ALIGN_PARAGRAPH.CENTER)
add('ОТЧЁТ', 'Title', WD_ALIGN_PARAGRAPH.CENTER)
add('по лабораторной работе № 1', align=WD_ALIGN_PARAGRAPH.CENTER, bold=True)
add('Разработка мобильных приложений', align=WD_ALIGN_PARAGRAPH.CENTER)
for _ in range(4): add()
add('Тема проекта: JobBoard — поиск стажировок и работы для студентов', align=WD_ALIGN_PARAGRAPH.CENTER, bold=True)
for _ in range(3): add()
add('Выполнила студентка группы: [укажите группу]')
add('ФИО: [укажите имя и фамилию]')
add('Проверил: Ionel Antohi')
for _ in range(4): add()
add('Кишинёв, 2026', align=WD_ALIGN_PARAGRAPH.CENTER)
d.add_page_break()

add('Цель работы','Heading 1')
add('Цель лабораторной работы — настроить среду Flutter и Dart, изучить основные возможности языка Dart и разработать мини-спецификацию мобильного приложения. В рамках работы был создан прототип JobBoard для поиска студентами стажировок и вакансий начального уровня.')
add('Часть A — настройка среды разработки','Heading 1')
add('Для выполнения работы использовались Flutter SDK и язык Dart. Проект создан как Flutter-приложение с поддержкой Android. Зависимости проекта описаны в pubspec.yaml, а исходный код интерфейса находится в lib/main.dart.')
add('Были проверены Flutter SDK, Android SDK, Android-эмулятор и зависимости проекта. Для получения зависимостей использовалась команда flutter pub get. Для проверки применялись flutter analyze и flutter test.')
add('Часть B — упражнения на языке Dart','Heading 1')
add('Упражнения размещены в lib/dart_exercises.dart, а примеры запуска — в bin/l1_exercises.dart.')
for h,txt in [
('E1. Переменные и null safety','Функция parseOrDefault безопасно преобразует строку в целое число. Если значение недействительно или равно null, возвращается запасное значение.'),
('E2. Коллекции и функциональные методы','Функция promotedAverage выбирает оценки не ниже 5 и вычисляет их среднее. Использованы where, map и reduce.'),
('E3. Именованные и необязательные параметры','Функция formatPrice форматирует денежную сумму. Валюта и количество знаков после запятой задаются именованными параметрами.'),
('E4. Классы','Класс Student имеет обычный и именованный конструктор Student.guest(). Реализованы toString, сравнение объектов и hashCode.'),
('E5. Mixin','Mixin Loggable используется классами CartService и AuthService для вывода сообщений с названием типа.'),
('E6. Асинхронное программирование','Функция fetchProfile имитирует загрузку профиля через Future.delayed. Для ожидания используются async и await.')]:
    add(h,'Heading 2'); add(txt)
add('Часть C — мини-спецификация проекта JobBoard','Heading 1')
add('1. Тема проекта','Heading 2'); add('JobBoard — мобильное приложение для поиска IT-стажировок, частичной занятости и вакансий начального уровня, подходящих студентам.')
add('2. Целевая аудитория','Heading 2'); add('Приложение предназначено для студентов, которым нужно искать работу параллельно с учёбой. JobBoard объединяет вакансии, требования, фильтры и статус заявок в одном интерфейсе.')
add('3. Экраны приложения','Heading 2')
for x in ['1. Вход и регистрация пользователя','2. Список вакансий с поиском и фильтром по формату работы','3. Подробная информация о вакансии','4. Форма подачи заявки и ссылка на CV','5. Список отправленных заявок со статусами','6. Раздел «Мои заявки»','7. Профиль пользователя']: add(x)
add('4. Основные сущности','Heading 2')
add_table([['Сущность','Поля'],['JobVacancy','id, title, company, location, workMode, duration, salary, description, requirements, tags'],['JobApplication','id, jobPostId, userId, cvUrl, message, jobId, status, appliedAt']])
add('5. Пользовательский сценарий','Heading 2')
add('Пользователь вводит данные для входа или регистрации, переходит к списку вакансий, выполняет поиск, открывает карточку подходящей вакансии и заполняет форму заявки. После отправки заявка появляется в разделах Applications и My applications, где отображается её статус.')
add('6. Почему выбрана эта тема','Heading 2')
add('Тема выбрана потому, что студентам часто трудно находить подходящие стажировки среди обычных вакансий. Приложение помогает найти позицию, посмотреть требования, отправить CV и отслеживать заявку в одном месте.')
add('Результаты проверки','Heading 1')
add('Были выполнены тесты Dart-функций и тест загрузки главного экрана JobBoard. Всего выполнено 5 тестов, все тесты завершились успешно. Проверены вход и регистрация, поиск вакансий, просмотр деталей, валидация формы заявки, нижняя навигация и отображение статусов.')
add('Вывод','Heading 1')
add('В ходе лабораторной работы была настроена среда Flutter и Dart. Были изучены null safety, коллекции, функции с параметрами, классы, mixin и асинхронное программирование. Также был разработан прототип JobBoard с авторизацией, поиском вакансий, подачей заявок и профилем пользователя.')
d.save(OUT)
print(OUT)
