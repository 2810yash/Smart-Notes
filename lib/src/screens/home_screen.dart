import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> dropdownList = ["Sort by date", "Sort by priority"];
  late String dropdownVale = dropdownList.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notes 📝"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.note_add_outlined))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                  labelText: "Search",
                  prefixIcon: Icon(Icons.search_outlined),
                  border: OutlineInputBorder()),
            ),
            Row(
              children: [
                IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.arrow_downward_outlined)),
                DropdownButton(
                    value: dropdownVale,
                    items: dropdownList
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (newValue) {
                      setState(() {
                        dropdownVale = newValue!;
                      });
                    }),
                Spacer(),
                IconButton(onPressed: () {}, icon: Icon(Icons.menu))
              ],
            ),
            Expanded(
              child: GridView.builder(
                itemCount: 09,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 4,
                    mainAxisSpacing: 4,
                  ),
                  itemBuilder: (context, int index) {
                    return Container(
                        child: Column(
                      children: [
                        Text(
                          "Title Text",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("Note Text"),
                        // Spacer(),
                        Row(
                          children: [
                            Spacer(),
                            IconButton(
                                onPressed: () {}, icon: Icon(Icons.edit)),
                            IconButton(
                                onPressed: () {}, icon: Icon(Icons.delete)),
                          ],
                        )
                      ],
                    ));
                  }),
            )
          ],
        ),
      ),
    );
  }
}
