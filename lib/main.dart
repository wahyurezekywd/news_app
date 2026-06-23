import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:news_app/screens/news_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  initializeDateFormatting();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with SingleTickerProviderStateMixin {

  late TabController tabController;
  late List<String> categories;
  late List<Tab> tabs;

  void initState() {
    super.initState();

    categories = ["Business","Entertainment","General","Health","Science","Sports","Technology"];
    tabs = categories.map((category) => Tab(text: category,)).toList();
    tabController = TabController(length: categories.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("News App"),
        bottom: TabBar(
          tabs: tabs,
          controller: tabController,
          tabAlignment: TabAlignment.start,
          indicatorSize: TabBarIndicatorSize.tab,
          isScrollable: true,
      ),
      ),
      body: TabBarView(
          controller: tabController,
          children: categories.map((category){
            return NewsScreen(category: category);
      }).toList()
    ),
  );
  }
}
