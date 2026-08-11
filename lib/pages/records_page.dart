import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tickets_w33_test/pages/tickets_list_page.dart';

import 'events_list_page.dart';

class RecordsPage extends StatefulWidget {
  const RecordsPage({super.key});

  @override
  State<RecordsPage> createState() => _RecordsPageState();
}

class _RecordsPageState extends State<RecordsPage> {
  int audioFiles = 1;
  bool hasRecorded = false;

  @override
  void initState() {
    super.initState();
    init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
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
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Records"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        if (!hasRecorded) {
                          Get.defaultDialog(
                            title:
                                "we require your the microphone to make recordings",
                            middleText: "",
                            confirm: ElevatedButton(
                              onPressed: () => Get.back(),
                              child: Text("Confirm"),
                            ),
                            cancel: ElevatedButton(
                              onPressed: Get.back,
                              child: Text("Cancel"),
                            ),
                          );
                        }
                        setState(() {
                          hasRecorded = true;
                        });
                      },
                      child: Text("Voice Record"),
                    ),
                    ElevatedButton(onPressed: null, child: Text("Voice Play")),
                    ElevatedButton(
                      onPressed: () {
                        Get.snackbar("Submit Successfully", "");
                        setState(() {
                          audioFiles++;
                        });
                      },
                      child: Text("Submit"),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    Text("Audios List"),
                    Expanded(
                      child: ListView.builder(
                        itemCount: audioFiles,
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: Text("audio ${index + 1}"),
                            trailing: Icon(Icons.play_arrow),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void init() async {
    await Future.delayed(1.seconds);
  }
}
