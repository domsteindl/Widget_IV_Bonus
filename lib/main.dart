import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int index = 0;
  int totalClicks = 0;
  late final List<Widget> screens;

  @override
  Widget build(BuildContext context) {
    final screens = [
      ListClicked(
        onTotalUpdated: (value) => setState(() {
          totalClicks = value;
        }),
      ),
      Info(() => totalClicks),
    ];
    
    return MaterialApp(
      home: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          onTap: (value) {
            setState(() {
              index = value;
            });
          },
          currentIndex: index,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.add_ic_call),
              label: "Liste",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.info), label: "Info"),
          ],
        ),
        body: IndexedStack(index: index, children: screens),
      ),
    );
  }
}

class Info extends StatelessWidget {
  final int Function() totalClicks;
  const Info(this.totalClicks, {super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(child: Text("Gesamte Klicks: ${totalClicks()}")),
    );
  }
}

class ListClicked extends StatefulWidget {
  final void Function(int totalCLicks) onTotalUpdated;
  const ListClicked({super.key, required this.onTotalUpdated});

  @override
  State<ListClicked> createState() => _ListClickedState();
}

class _ListClickedState extends State<ListClicked> {
  List<int> counters = [0, 0, 0];
  List<Color> currentColor = [Colors.white, Colors.white, Colors.white];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Row(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              child: Column(
                children: [
                  OutlinedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(currentColor[0]),
                    ),
                    onPressed: () => setState(() {
                      counters[0] += 1;
                      if (counters[0] >= 5) {
                        currentColor[0] = Colors.green;
                      }
                      widget.onTotalUpdated(counters.reduce((a, b) => a + b));
                    }),
                    child: Text("Klick mich"),
                  ),
                  Text(
                    "${counters[0]} mal geklickt",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            Container(
              width: 100,
              height: 100,
              child: Column(
                children: [
                  OutlinedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(currentColor[1]),
                    ),
                    onPressed: () => setState(() {
                      counters[1] += 1;
                      if (counters[1] >= 5) {
                        currentColor[1] = Colors.green;
                      }
                      widget.onTotalUpdated(counters.reduce((a, b) => a + b));
                    }),
                    child: Text("Klick mich"),
                  ),
                  Text(
                    "${counters[1]} mal geklickt",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            Container(
              width: 100,
              height: 100,
              child: Column(
                children: [
                  OutlinedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(currentColor[2]),
                    ),
                    onPressed: () => setState(() {
                      counters[2] += 1;
                      if (counters[2] >= 5) {
                        currentColor[2] = Colors.green;
                      }
                      widget.onTotalUpdated(counters.reduce((a, b) => a + b));
                    }),
                    child: Text("Klick mich"),
                  ),
                  Text(
                    "${counters[2]} mal geklickt",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
