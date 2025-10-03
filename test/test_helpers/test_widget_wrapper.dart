class TestWidgetWrapper extends StatelessWidget {
  final Widget child;
  final GoRouter? goRouter;

  const TestWidgetWrapper({
    super.key,
    required this.child,
    this.goRouter,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<HomeController>(
          create: (_) => HomeController(HomeState.initial()),
        ),
        ChangeNotifierProvider<CreateController>(
          create: (_) => CreateController(CreateState.initial()),
        ),
        ChangeNotifierProvider<DetailController>(
          create: (_) => DetailController(DetailState.initial()),
        ),
        Provider<NotificationService>(
          create: (_) => NotificationService(),
        ),
      ],
      child: MaterialApp(
        home: Scaffold(body: child),
        routerConfig: goRouter,
      ),
    );
  }
}
