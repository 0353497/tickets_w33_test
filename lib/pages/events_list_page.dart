import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tickets_w33_test/pages/event_details_page.dart';
import 'package:tickets_w33_test/pages/records_page.dart';
import 'package:tickets_w33_test/pages/tickets_list_page.dart';
import 'package:tickets_w33_test/services/json_reader.dart';

class EventsListPage extends StatefulWidget {
  const EventsListPage({super.key});

  @override
  State<EventsListPage> createState() => _EventsListPageState();
}

class _EventsListPageState extends State<EventsListPage> {
  late Future<List> data;

  List filteredList = [];
  List originalData = [];

  @override
  void initState() {
    super.initState();
    data = JsonReader.readJson();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          if (value == 0) Get.to(() => EventsListPage());
          if (value == 1) Get.to(() => TicketsListPage());
          if (value == 2) Get.to(() => RecordsPage());
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.event), label: "Events"),
          BottomNavigationBarItem(
            icon: Icon(Icons.airplane_ticket),
            label: "Tickets",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.emergency_recording_sharp),
            label: "Records",
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text("Events", style: Get.textTheme.titleMedium),
              Row(
                spacing: 12,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        filteredList = originalData;
                      });
                    },
                    child: Text("All"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      filteredList = originalData
                          .where((item) => !item["eventReadStatus"])
                          .toList();
                      setState(() {});
                    },
                    child: Text("Unread"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      filteredList = originalData
                          .where((item) => item["eventReadStatus"])
                          .toList();
                      setState(() {});
                    },
                    child: Text("Read"),
                  ),
                ],
              ),
              Expanded(
                child: FutureBuilder(
                  future: data,
                  builder: (context, asyncSnapshot) {
                    if (asyncSnapshot.connectionState ==
                        ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (originalData.isEmpty) {
                      filteredList = asyncSnapshot.data!;
                    }
                    originalData = asyncSnapshot.data!;

                    return ListView.builder(
                      itemCount: filteredList.length,
                      itemBuilder: (_, index) {
                        final item = filteredList[index];
                        return ListTile(
                          onTap: () => Get.to(() => EventDetailsPage(item)),
                          leading: SizedBox(
                            child: Image.asset(
                              "assets/events_resources/images/${item["eventPictures"][0]}",
                            ),
                          ),
                          title: Text(item["eventTitle"]),
                          subtitle: Text(
                            item["eventText"],
                            maxLines: 2,
                            overflow: .ellipsis,
                          ),
                          trailing: Text(
                            item["eventReadStatus"] ? "read" : "unread",
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
