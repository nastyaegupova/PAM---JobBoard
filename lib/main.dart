import 'package:flutter/material.dart';

void main() {
  runApp(const JobBoardApp());
}

class JobBoardApp extends StatelessWidget {
  const JobBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JobBoard',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F6FFF),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
      ),
      home: const AuthScreen(),
    );
  }
}

class JobVacancy {
  const JobVacancy({
    required this.id,
    required this.title,
    required this.company,
    required this.location,
    required this.workMode,
    required this.duration,
    required this.salary,
    required this.description,
    required this.requirements,
    required this.tags,
    required this.companyLetter,
  });

  final String id;
  final String title;
  final String company;
  final String location;
  final String workMode;
  final String duration;
  final String salary;
  final String description;
  final List<String> requirements;
  final List<String> tags;
  final String companyLetter;
}

class JobApplication {
  const JobApplication({
    required this.id,
    required this.jobPostId,
    required this.userId,
    required this.cvUrl,
    required this.message,
    required this.jobId,
    required this.status,
    required this.appliedAt,
  });

  final String id;
  final String jobPostId;
  final String userId;
  final String cvUrl;
  final String message;
  final String jobId;
  final String status;
  final String appliedAt;
}

const List<JobVacancy> kVacancies = [
  JobVacancy(
    id: 'android',
    title: 'Android Developer Intern',
    company: 'PixelForge',
    location: 'Chișinău',
    workMode: 'Hybrid',
    duration: '3 months',
    salary: '€500/mo',
    description: 'Help build and test mobile workflows for a fast-growing fintech platform. You will work closely with the product and design teams to improve the Android app experience for students and professionals.',
    requirements: [
      'Familiar with Kotlin and Android UI fundamentals',
      'Basic knowledge of REST APIs and Git',
      'Comfortable working in a team and communicating updates',
    ],
    tags: ['Android', 'Kotlin', 'Fintech'],
    companyLetter: 'P',
  ),
  JobVacancy(
    id: 'frontend',
    title: 'Frontend Intern',
    company: 'CloudNest',
    location: 'Remote',
    workMode: 'Remote',
    duration: '4 months',
    salary: '€550/mo',
    description: 'Join the web team to build clean and responsive interfaces for internal tools and public dashboards. The internship includes code reviews and product improvements for student-focused services.',
    requirements: [
      'Experience with HTML, CSS, and JavaScript',
      'Interest in React or Flutter UI patterns',
      'Ability to turn mockups into working screens',
    ],
    tags: ['Web', 'UI', 'JavaScript'],
    companyLetter: 'C',
  ),
  JobVacancy(
    id: 'data',
    title: 'Data Analyst Intern',
    company: 'InsightLab',
    location: 'Bălți',
    workMode: 'On-site',
    duration: '6 months',
    salary: '€600/mo',
    description: 'Analyze user behavior data for a marketplace that connects students with local services. You will build reports that help product and marketing teams make better decisions.',
    requirements: [
      'Good analytical thinking and data storytelling',
      'Basic SQL and spreadsheet tools',
      'Curiosity about pattern detection and metrics',
    ],
    tags: ['SQL', 'Analytics', 'Insights'],
    companyLetter: 'I',
  ),
  JobVacancy(
    id: 'qa',
    title: 'QA Engineering Intern',
    company: 'CodeBloom',
    location: 'Tiraspol',
    workMode: 'Hybrid',
    duration: '2 months',
    salary: '€450/mo',
    description: 'Support the quality assurance process for a new study platform and test automation workflows. You will learn how to document bugs, validate features, and improve release confidence.',
    requirements: [
      'Basic understanding of testing concepts',
      'Familiar with writing bug reports',
      'Comfortable with detail-oriented work',
    ],
    tags: ['QA', 'Testing', 'Automation'],
    companyLetter: 'B',
  ),
];

const List<JobApplication> kApplicationStatus = [
  JobApplication(
    id: 'application-android',
    jobPostId: 'android',
    userId: 'student-ana',
    cvUrl: 'https://example.com/cv/ana-rusu.pdf',
    message: 'I would be glad to discuss my Android projects in an interview.',
    jobId: 'android',
    status: 'Interview',
    appliedAt: '2 days ago',
  ),
  JobApplication(
    id: 'application-frontend',
    jobPostId: 'frontend',
    userId: 'student-ana',
    cvUrl: 'https://example.com/cv/ana-rusu.pdf',
    message: 'I am interested in learning from the web team.',
    jobId: 'frontend',
    status: 'Applied',
    appliedAt: '1 week ago',
  ),
  JobApplication(
    id: 'application-data',
    jobPostId: 'data',
    userId: 'student-ana',
    cvUrl: 'https://example.com/cv/ana-rusu.pdf',
    message: 'My SQL coursework prepared me for this opportunity.',
    jobId: 'data',
    status: 'Screening',
    appliedAt: '3 days ago',
  ),
];

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final _loginFormKey = GlobalKey<FormState>();
  final _registerFormKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _openHome(GlobalKey<FormState> formKey) {
    if (!(formKey.currentState?.validate() ?? false)) return;
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final profileName = name.isNotEmpty
        ? name
        : (email.isNotEmpty ? email.split('@').first : 'Student');

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => JobBoardHome(studentName: profileName)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFEEF5FF),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 18),
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F6FFF),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.work_outline_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'JobBoard',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF101828),
                          ),
                        ),
                        Text(
                          'Student jobs & internships',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF475467),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const TabBar(
                    indicator: BoxDecoration(
                      color: Color(0xFFEAF2FF),
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                    labelColor: Color(0xFF0F6FFF),
                    unselectedLabelColor: Color(0xFF667085),
                    tabs: [
                      Tab(text: 'Login'),
                      Tab(text: 'Register'),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: TabBarView(
                    children: [
                      _LoginForm(
                        emailController: _emailController,
                        passwordController: _passwordController,
                        formKey: _loginFormKey,
                        onSubmit: () => _openHome(_loginFormKey),
                      ),
                      _RegisterForm(
                        nameController: _nameController,
                        emailController: _emailController,
                        passwordController: _passwordController,
                        formKey: _registerFormKey,
                        onSubmit: () => _openHome(_registerFormKey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LoginForm extends StatelessWidget {
  const _LoginForm({
    required this.emailController,
    required this.passwordController,
    required this.onSubmit,
    required this.formKey,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final VoidCallback onSubmit;
  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: formKey,
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Welcome back',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF101828),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Find internships and part-time roles that fit your studies.',
            style: TextStyle(fontSize: 15, color: Color(0xFF475467)),
          ),
          const SizedBox(height: 24),
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email',
              prefixIcon: Icon(Icons.email_outlined),
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              final email = value?.trim() ?? '';
              if (email.isEmpty || !email.contains('@')) {
                return 'Enter a valid email address';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: passwordController,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Password',
              prefixIcon: Icon(Icons.lock_outline),
              border: OutlineInputBorder(),
            ),
            validator: (value) => (value?.length ?? 0) < 6
                ? 'Password must contain at least 6 characters'
                : null,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: onSubmit,
            icon: const Icon(Icons.login_rounded),
            label: const Text('Sign in'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Need a profile? ',
                style: TextStyle(color: Color(0xFF475467)),
              ),
              Text(
                'Register',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F6FFF),
                ),
              ),
            ],
          ),
        ],
        ),
      ),
    );
  }
}

class _RegisterForm extends StatelessWidget {
  const _RegisterForm({
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.onSubmit,
    required this.formKey,
  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final VoidCallback onSubmit;
  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: formKey,
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Create account',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF101828),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Set up your student profile and start applying in minutes.',
            style: TextStyle(fontSize: 15, color: Color(0xFF475467)),
          ),
          const SizedBox(height: 24),
          TextFormField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Full name',
              prefixIcon: Icon(Icons.person_outline),
              border: OutlineInputBorder(),
            ),
            validator: (value) => (value?.trim().length ?? 0) < 2
                ? 'Enter your full name'
                : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email',
              prefixIcon: Icon(Icons.email_outlined),
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              final email = value?.trim() ?? '';
              if (email.isEmpty || !email.contains('@')) {
                return 'Enter a valid email address';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: passwordController,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Password',
              prefixIcon: Icon(Icons.lock_outline),
              border: OutlineInputBorder(),
            ),
            validator: (value) => (value?.length ?? 0) < 6
                ? 'Password must contain at least 6 characters'
                : null,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: onSubmit,
            icon: const Icon(Icons.person_add_alt_1_rounded),
            label: const Text('Create account'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ],
        ),
      ),
    );
  }
}

class JobBoardHome extends StatefulWidget {
  const JobBoardHome({super.key, required this.studentName});

  final String studentName;

  @override
  State<JobBoardHome> createState() => _JobBoardHomeState();
}

class _JobBoardHomeState extends State<JobBoardHome> {
  int _selectedIndex = 0;
  final Set<String> _appliedJobIds = {'android', 'frontend', 'data'};
  final List<JobApplication> _applications = List<JobApplication>.of(
    kApplicationStatus,
  );

  void _applyToJob(JobVacancy job) {
    setState(() {
      _appliedJobIds.add(job.id);
      if (!_applications.any((application) => application.jobId == job.id)) {
        _applications.add(
          JobApplication(
            id: 'application-${job.id}',
            jobPostId: job.id,
            userId: 'student-ana',
            cvUrl: 'https://example.com/cv/ana-rusu.pdf',
            message: 'I am excited to contribute to ${job.company}.',
            jobId: job.id,
            status: 'Applied',
            appliedAt: 'Just now',
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<JobVacancy> myApplications = kVacancies
        .where((job) => _appliedJobIds.contains(job.id))
        .toList();

    final List<Widget> pages = [
      JobsTab(
        vacancies: kVacancies,
        appliedIds: _appliedJobIds,
        onApply: _applyToJob,
      ),
      ApplicationsTab(applications: _applications, vacancies: kVacancies),
      MyApplicationsTab(vacancies: myApplications, appliedIds: _appliedJobIds),
      ProfileTab(studentName: widget.studentName),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.search), label: 'Vacancies'),
          NavigationDestination(
            icon: Icon(Icons.assignment_turned_in_outlined),
            label: 'Applications',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt_rounded),
            label: 'My apps',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class JobsTab extends StatefulWidget {
  const JobsTab({
    super.key,
    required this.vacancies,
    required this.appliedIds,
    required this.onApply,
  });

  final List<JobVacancy> vacancies;
  final Set<String> appliedIds;
  final void Function(JobVacancy job) onApply;

  @override
  State<JobsTab> createState() => _JobsTabState();
}

class _JobsTabState extends State<JobsTab> {
  String _query = '';
  String? _workMode;

  List<JobVacancy> get _filteredVacancies {
    final query = _query.toLowerCase();
    return widget.vacancies.where((job) {
      final matchesQuery = query.isEmpty ||
          '${job.title} ${job.company} ${job.tags.join(' ')}'
              .toLowerCase()
              .contains(query);
      final matchesMode = _workMode == null || job.workMode == _workMode;
      return matchesQuery && matchesMode;
    }).toList();
  }

  Future<void> _chooseFilter() async {
    final modes = [null, 'Remote', 'Hybrid', 'On-site'];
    final selected = await showModalBottomSheet<String?>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: modes
              .map(
                (mode) => ListTile(
                  leading: Icon(
                    mode == null ? Icons.clear_all : Icons.work_outline,
                  ),
                  title: Text(mode ?? 'All work modes'),
                  trailing: _workMode == mode
                      ? const Icon(Icons.check, color: Color(0xFF0F6FFF))
                      : null,
                  onTap: () => Navigator.pop(context, mode),
                ),
              )
              .toList(),
        ),
      ),
    );
    if (mounted) setState(() => _workMode = selected);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          floating: true,
          backgroundColor: const Color(0xFFF5F7FB),
          title: const Text(
            'Find jobs',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          actions: [
            IconButton(
              onPressed: _chooseFilter,
              icon: const Icon(Icons.filter_list_rounded),
            ),
          ],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search internships or roles',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final job = _filteredVacancies[index];
            final applied = widget.appliedIds.contains(job.id);
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Card(
                elevation: 0,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => VacancyDetailScreen(
                          vacancy: job,
                          isApplied: applied,
                          onApply: widget.onApply,
                        ),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEAF2FF),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                job.companyLetter,
                                style: const TextStyle(
                                  color: Color(0xFF0F6FFF),
                                  fontWeight: FontWeight.w800,
                                  fontSize: 23,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    job.title,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF101828),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${job.company} • ${job.location}',
                                    style: const TextStyle(
                                      color: Color(0xFF475467),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: job.tags
                              .map(
                                (tag) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF2F4F7),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    tag,
                                    style: const TextStyle(
                                      color: Color(0xFF344054),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(
                              Icons.schedule_rounded,
                              size: 18,
                              color: Color(0xFF667085),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              job.duration,
                              style: const TextStyle(color: Color(0xFF475467)),
                            ),
                            const Spacer(),
                            const Icon(
                              Icons.payments_outlined,
                              size: 18,
                              color: Color(0xFF667085),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              job.salary,
                              style: const TextStyle(color: Color(0xFF475467)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => VacancyDetailScreen(
                                        vacancy: job,
                                        isApplied: applied,
                                        onApply: widget.onApply,
                                      ),
                                    ),
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: const Color(0xFF0F6FFF),
                                  side: const BorderSide(
                                    color: Color(0xFF0F6FFF),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text(applied ? 'Applied' : 'Apply now'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }, childCount: _filteredVacancies.length),
        ),
      ],
    );
  }
}

class VacancyDetailScreen extends StatelessWidget {
  const VacancyDetailScreen({
    super.key,
    required this.vacancy,
    required this.isApplied,
    required this.onApply,
  });

  final JobVacancy vacancy;
  final bool isApplied;
  final void Function(JobVacancy job) onApply;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vacancy details')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 18),
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0F6FFF), Color(0xFF1D80FF)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      vacancy.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${vacancy.company} • ${vacancy.location}',
                      style: const TextStyle(color: Color(0xFFEAF2FF)),
                    ),
                  ],
                ),
              ),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: vacancy.tags
                    .map(
                      (tag) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEAF2FF),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          tag,
                          style: const TextStyle(
                            color: Color(0xFF0F6FFF),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 20),
              _InfoRow(label: 'Work mode', value: vacancy.workMode),
              _InfoRow(label: 'Duration', value: vacancy.duration),
              _InfoRow(label: 'Stipend', value: vacancy.salary),
              const SizedBox(height: 22),
              const Text(
                'About the role',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF101828),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                vacancy.description,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.6,
                  color: Color(0xFF475467),
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Requirements',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF101828),
                ),
              ),
              const SizedBox(height: 10),
              ...vacancy.requirements
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.check_circle_rounded,
                            color: Color(0xFF0F6FFF),
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              item,
                              style: const TextStyle(
                                color: Color(0xFF475467),
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
              const SizedBox(height: 22),
              FilledButton.icon(
                onPressed: isApplied
                    ? null
                    : () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ApplicationFormScreen(
                              vacancy: vacancy,
                              onSubmit: () {
                                onApply(vacancy);
                                Navigator.of(context).pop();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Application sent for ${vacancy.title}.',
                                      style: const TextStyle(color: Colors.white),
                                    ),
                                    backgroundColor: const Color(0xFF0F6FFF),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                icon: Icon(isApplied ? Icons.check_circle : Icons.send_rounded),
                label: Text(
                  isApplied ? 'Application sent' : 'Apply for this role',
                ),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ApplicationFormScreen extends StatefulWidget {
  const ApplicationFormScreen({
    super.key,
    required this.vacancy,
    required this.onSubmit,
  });

  final JobVacancy vacancy;
  final VoidCallback onSubmit;

  @override
  State<ApplicationFormScreen> createState() => _ApplicationFormScreenState();
}

class _ApplicationFormScreenState extends State<ApplicationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cvController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _cvController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Application form')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              widget.vacancy.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(widget.vacancy.company),
            const SizedBox(height: 24),
            TextFormField(
              controller: _cvController,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(
                labelText: 'CV link',
                hintText: 'https://drive.google.com/your-cv',
                prefixIcon: Icon(Icons.link_rounded),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final cv = value?.trim() ?? '';
                if (!cv.startsWith('http')) return 'Enter a valid CV link';
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _messageController,
              minLines: 5,
              maxLines: 8,
              decoration: const InputDecoration(
                labelText: 'Message to the hiring team',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
              validator: (value) => (value?.trim().length ?? 0) < 20
                  ? 'Write at least 20 characters'
                  : null,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {
                if (_formKey.currentState?.validate() ?? false) {
                  widget.onSubmit();
                }
              },
              icon: const Icon(Icons.send_rounded),
              label: const Text('Submit application'),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: Color(0xFF101828),
            ),
          ),
          Text(value, style: const TextStyle(color: Color(0xFF475467))),
        ],
      ),
    );
  }
}

class ApplicationsTab extends StatelessWidget {
  const ApplicationsTab({
    super.key,
    required this.applications,
    required this.vacancies,
  });

  final List<JobApplication> applications;
  final List<JobVacancy> vacancies;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverAppBar(
          pinned: true,
          title: Text(
            'Applications',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          backgroundColor: Color(0xFFF5F7FB),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final application = applications[index];
            final job = vacancies.firstWhere(
              (item) => item.id == application.jobId,
            );

            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEBF8F2),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.check_circle_rounded,
                        color: Color(0xFF12B76A),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            job.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${job.company} • ${application.appliedAt}',
                            style: const TextStyle(color: Color(0xFF475467)),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF2FF),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        application.status,
                        style: const TextStyle(
                          color: Color(0xFF0F6FFF),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }, childCount: applications.length),
        ),
      ],
    );
  }
}

class MyApplicationsTab extends StatelessWidget {
  const MyApplicationsTab({
    super.key,
    required this.vacancies,
    required this.appliedIds,
  });

  final List<JobVacancy> vacancies;
  final Set<String> appliedIds;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverAppBar(
          pinned: true,
          title: Text(
            'My applications',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          backgroundColor: Color(0xFFF5F7FB),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final job = vacancies[index];
            final submitted = appliedIds.contains(job.id);

            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Card(
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ListTile(
                  leading: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF2FF),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        job.companyLetter,
                        style: const TextStyle(
                          color: Color(0xFF0F6FFF),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  title: Text(
                    job.title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text('${job.company} • ${job.location}'),
                  trailing: submitted
                      ? const Chip(
                          label: Text('Submitted'),
                          backgroundColor: Color(0xFFEBF8F2),
                          labelStyle: TextStyle(
                            color: Color(0xFF12B76A),
                            fontWeight: FontWeight.w700,
                          ),
                        )
                      : null,
                ),
              ),
            );
          }, childCount: vacancies.length),
        ),
      ],
    );
  }
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key, required this.studentName});

  final String studentName;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverAppBar(
          pinned: true,
          title: Text('Profile', style: TextStyle(fontWeight: FontWeight.w800)),
          backgroundColor: Color(0xFFF5F7FB),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F6FFF),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Center(
                          child: Text(
                            studentName
                                .substring(0, studentName.length > 1 ? 2 : 1)
                                .toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 24,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              studentName,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Computer Science • TI-231',
                              style: TextStyle(color: Color(0xFF475467)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Row(
                  children: [
                    Expanded(
                      child: _StatCard(label: 'Applications', value: '12'),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(label: 'Interviews', value: '3'),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      _SettingRow(label: 'Email', value: 'student@domain.md'),
                      _SettingRow(label: 'Location', value: 'Chișinău'),
                      _SettingRow(label: 'CV status', value: 'Updated'),
                      _SettingRow(label: 'Notifications', value: 'Enabled'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF101828),
            ),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(color: Color(0xFF475467))),
        ],
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFF475467)),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: Color(0xFF101828),
            ),
          ),
        ],
      ),
    );
  }
}
