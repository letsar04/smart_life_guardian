import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
// Register providers here (TaskProvider, AuthProvider...)
        Provider(create: (_) => Object()),
      ],
      child: MaterialApp(
        title: 'SmartLife Guardian',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: const Color(0xFF121212),
          cardColor: const Color.fromARGB(255, 47, 39, 39),
        ),
        initialRoute: Routes.dashboard,
        routes: appRoutes,
      ),
    );
  }
}
