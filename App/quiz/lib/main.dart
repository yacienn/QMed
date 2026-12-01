import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz/app/wrapper.dart';
import 'package:quiz/feature/auth/presentation/controllers/auth_vm.dart';
import 'package:quiz/feature/auth/data/http_auth_repository.dart';
import 'package:quiz/feature/auth/data/storage/secure_token_store.dart';
import 'package:quiz/feature/auth/domain/usecases/sign_in.dart';
import 'package:quiz/feature/auth/domain/usecases/sign_up.dart';
import 'package:quiz/feature/leaderboard/data/http_leaderboard_repository.dart';
import 'package:quiz/feature/leaderboard/domain/usecases/load_leaderboard.dart';
import 'package:quiz/feature/auth/presentation/pages/login_page.dart';
import 'package:quiz/feature/auth/presentation/pages/signup_page.dart';
import 'package:quiz/feature/home/presentation/controllers/home_vm.dart';
import 'package:quiz/feature/home/presentation/controllers/websocket_vm.dart';
import 'package:quiz/feature/home/presentation/pages/home_page.dart';
import 'package:quiz/feature/leaderboard/presentation/pages/leaderboard_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        Provider<LoadLeaderboard>(
          create: (_) => LoadLeaderboard(HttpLeaderboardRepository()),
        ),
        ChangeNotifierProvider(
          create: (_) {
            final repository = HttpAuthRepository();
            return AuthVm(
              signIn: SignInUseCase(repository),
              signUp: SignUpUseCase(repository),
              tokenStore: SecureTokenStore(),
            );
          },
        ),
        ChangeNotifierProvider(create:(_)=>WebsocketVm()), 
        ChangeNotifierProvider(create: (_)=>HomeVm()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: {
        "/": (context) =>  Wrapper(),
        "/home": (context) => const HomePage(),
        "/log_in":(context)=> const LogPage(),
        "/sign_up" :(context)=> const SignupPage(),
        "/leaderboard": (context) => const LeaderboardPage(),
  
      },
    );
  }
}
