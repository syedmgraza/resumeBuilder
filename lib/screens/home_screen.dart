import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:skeletonizer/skeletonizer.dart'; // ⬅ 1. Import Skeletonizer

import '../model/project.dart';
import '../service/api_service.dart';
import '../model/user_model.dart';
import '../providers/config_provider.dart';
import '../providers/location_provider.dart';
import 'config_panal.dart';


class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ApiService _apiService = ApiService();
  Future<UserModel?>? resumeFuture;

  @override
  void initState() {
    super.initState();
    resumeFuture = _apiService.getResumeData();
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(configProvider);
    final locationAsync = ref.watch(locationStreamProvider);


    final h1Size = config.h1Size;
    final h2Size = config.h2Size;
    final pSize = config.pSize;
    final h1Color = Color(config.h1Color);
    final h2Color = Color(config.h2Color);
    final pColor = Color(config.pColor);
    final bgColor = Color(config.backgroundColor);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text(
          'Resume Builder',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),

            locationAsync.when(
              data: (pos) => Center(
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "📍 Lat: ${pos.latitude.toStringAsFixed(5)} | Lon: ${pos.longitude.toStringAsFixed(5)}",
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.blueGrey),
                  ),
                ),
              ),
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text("Loc Error: $e", style: const TextStyle(color: Colors.red)),
            ),

            const SizedBox(height: 10),


            Expanded(
              child: FutureBuilder<UserModel?>(
                future: resumeFuture,
                builder: (context, snapshot) {


                  final bool isLoading = snapshot.connectionState == ConnectionState.waiting;


                  if (!isLoading && snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }

                  final UserModel? user = isLoading ? _getDummyUser() : snapshot.data;


                  if (user == null) {
                    return const Center(child: Text('Failed to load resume data.'));
                  }


                  final resumeHtml = generateResumeHtml(user);

                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(16.0),
                    child: Skeletonizer(
                      enabled: isLoading,
                      effect: ShimmerEffect(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                      ),
                      child: HtmlWidget(
                        resumeHtml,


                        key: ValueKey(
                            "${isLoading}_${h1Size}_${h2Size}_${pSize}_${h1Color.value}_${h2Color.value}_${pColor.value}"
                        ),

                        customStylesBuilder: (element) {
                          switch (element.localName) {
                            case 'h1':
                              return {
                                'font-size': '${h1Size}px',
                                'font-weight': '700',
                                'color': colorToCss(h1Color),
                                'margin': '0 0 10px 0',
                              };
                            case 'h2':
                              return {
                                'font-size': '${h2Size}px',
                                'font-weight': '700',
                                'color': colorToCss(h2Color),
                                'border-bottom': '1px solid ${colorToCss(h2Color)}',
                                'padding-bottom': '4px',
                                'margin': '15px 0 10px 0',
                              };
                            case 'p':
                            case 'li':
                              return {
                                'font-size': '${pSize}px',
                                'color': colorToCss(pColor),
                                'line-height': '1.5',
                              };
                          }
                          return null;
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            const Divider(height: 1),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: ConfigurationPanel(),
            ),
          ],
        ),
      ),
    );
  }

  UserModel _getDummyUser() {
    return UserModel(
      name: "Loading User Name",
      email: "loading.user@example.com",
      phone: "+00 123 456 7890",
      address: "123 Placeholder Street, City",
      twitter: "@loading_handle",
      summary: "This is a placeholder summary text that is long enough to show three or four lines of skeleton loading bars on the screen.",
      skills: ["Flutter Dev", "Dart Language", "State Management", "API Integration"],
      projects: [
        Project(
            title: "Project Alpha Placeholder",
            startDate: "2020",
            endDate: "2021",
            description: "This is a description of the project to ensure the skeleton looks correct."
        ),
        Project(
            title: "Project Beta Placeholder",
            startDate: "2022",
            endDate: "Present",
            description: "Another description line here for visual balance."
        ),
      ],

    );
  }

  String generateResumeHtml(UserModel user) {
    return """
    <body>
      <div style="text-align:center;">
        <h1>${escapeHtml(user.name)}</h1>
        <p>${escapeHtml(user.phone)} | ${escapeHtml(user.email)} | ${escapeHtml(user.address)}</p>
      </div>

      <h2>Summary</h2>
      <p>${escapeHtml(user.summary)}</p>

      <h2>Skills</h2>
      <ul>
        ${user.skills.map((e) => "<li>${escapeHtml(e)}</li>").join("")}
      </ul>

      <h2>Projects</h2>
      ${user.projects.map((p) => """
        <div style="margin-bottom: 15px;">
          <strong style="font-size: 1.1em;">${escapeHtml(p.title)}</strong>
          <span style="float:right; font-size:0.9em;">${escapeHtml(p.startDate)} - ${escapeHtml(p.endDate)}</span>
          <p>${escapeHtml(p.description)}</p>
        </div>
      """).join("")}
    </body>
    """;
  }

  String escapeHtml(String? s) {
    if (s == null) return '';
    return s
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&#039;');
  }

  String colorToCss(Color c) =>
      '#${c.value.toRadixString(16).padLeft(8, '0').substring(2)}';
}