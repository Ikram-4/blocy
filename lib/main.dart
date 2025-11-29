import 'bloc/chat_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'repositories/chat_repository.dart';
import 'bloc/chat_bloc.dart';
import 'screens/chat_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repo = ChatRepository();
  await repo.init();

  runApp(MyApp(repo: repo));
}

class MyApp extends StatelessWidget {
  final ChatRepository repo;
  const MyApp({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: repo,
      child: BlocProvider(
        create: (_) => ChatBloc(repo)..add(LoadMessages()),
        child: MaterialApp(
          title: 'Local Chat (BLoC)',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
            scaffoldBackgroundColor: Colors.grey.shade100,
            appBarTheme: const AppBarTheme(elevation: 0, centerTitle: true),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          ),
          home: const ChatScreen(),
        ),
      ),
    );
  }
}
