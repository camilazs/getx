import 'package:get/get.dart';
import 'app_routes.dart';

// Views
import 'modules/home/home_view.dart';
import 'modules/catalog/catalog_view.dart';
import 'modules/entries/entries_view.dart';
import 'modules/entries/new_entry_view.dart';
import 'modules/quiz/quiz_view.dart';
import 'modules/progress/progress_view.dart';
import 'modules/settings/settings_view.dart';

class AppPages {
  static final routes = <GetPage>[
    GetPage(name: AppRoutes.home, page: () => const HomeView()),
    GetPage(name: AppRoutes.catalog, page: () => const CatalogView()),
    GetPage(name: AppRoutes.entries, page: () => const EntriesView()),
    GetPage(name: AppRoutes.newEntry, page: () => const NewEntryView()),
    GetPage(name: AppRoutes.quiz, page: () => const QuizView()),
    GetPage(name: AppRoutes.progress, page: () => const ProgressView()),
    GetPage(name: AppRoutes.settings, page: () => const SettingsView()),
  ];
}
