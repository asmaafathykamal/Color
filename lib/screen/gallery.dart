import 'package:flutter/material.dart';
import 'package:task/screen/detail.dart';

class GalleryScreen extends StatefulWidget {
  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  final List<Color> allColors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.teal,
  ];

  List<Color> filteredColors = [];

  final Map<Color, List<String>> colorNames = {
    Colors.red: ["red", "أحمر"],
    Colors.blue: ["blue", "أزرق"],
    Colors.green: ["green", "أخضر"],
    Colors.orange: ["orange", "برتقالي"],
    Colors.purple: ["purple", "بنفسجي"],
    Colors.teal: ["teal", "تركواز"],
  };

  @override
  void initState() {
    super.initState();
    filteredColors = allColors;
  }

  void filterColors(String value) {
    setState(() {
      filteredColors = allColors.where((color) {
        final names = colorNames[color] ?? [];
        return names.any(
          (name) => name.toLowerCase().contains(value.toLowerCase()),
        );
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gallery")),
      body: Column(
        children: [
          // 🔍 Search
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              onChanged: filterColors,
              decoration: InputDecoration(
                hintText: "  Search...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),

          // 📦 Grid
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(10),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: filteredColors.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            DetailScreen(color: filteredColors[index]),
                      ),
                    );
                  },
                  child: Container(color: filteredColors[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
