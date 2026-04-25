import 'package:flutter/material.dart';

class ChipScreen extends StatefulWidget {
  const ChipScreen({super.key});

  @override
  State<ChipScreen> createState() => _ChipScreenState();
}

class _ChipScreenState extends State<ChipScreen> {
  List<Map<String, String>> itemsMap = [
    {"key": "All", "value": "all"},
    {"key": "Apple", "value": "apple"},
    {"key": "Coke", "value": "coke"},
    {"key": "IceCream", "value": "icecream"},
    {"key": "Beer", "value": "beer"},
    {"key": "Sprite", "value": "sprite"},
  ];
  Set<String> selected = {};

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: StatefulBuilder(
            builder: (context, setState) => ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: itemsMap.length,

              itemBuilder: (context, index) => ChoiceChip(
                label: Text(
                  itemsMap[index]["key"] ?? "nullable",
                  style: TextStyle(color: Colors.black),
                ),
                selected: selected.contains(itemsMap[index]["key"]),
                backgroundColor: Colors.white,
                selectedColor: Colors.purple,
                showCheckmark: false,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                onSelected: (value) {
                  setState(() {
                    final key = itemsMap[index]["key"]!;

                    if (index == 0) {
                      selected.clear();
                      selected.add(key);
                    } else if (selected.contains(key)) {
                      selected.remove(key);
                    } else {
                      selected.add(key);
                      selected.remove(itemsMap[0]["key"]);
                    }
                  });
                },
              ),
              separatorBuilder: (context, index) => SizedBox(width: 10),
            ),
          ),
        ),

        ElevatedButton(
          onPressed: () {
            List<String> selectedValues = itemsMap
                .where((item) => selected.contains(item["key"]))
                .map((item) => item["value"]!)
                .toList();

            print(selectedValues);
          },
          child: Text("Show"),
        ),
      ],
    );
  }
}
