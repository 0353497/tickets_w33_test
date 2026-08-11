import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EventDetailsPage extends StatefulWidget {
  const EventDetailsPage(this.item, {super.key});
  final dynamic item;
  @override
  State<EventDetailsPage> createState() => _EventDetailsPageState();
}

class _EventDetailsPageState extends State<EventDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Event Details", style: Get.textTheme.titleLarge),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: .center,
            children: [
              Text(
                "${widget.item["eventTitle"]}",
                style: Get.textTheme.titleSmall,
              ),
              Text("view count: 0", style: Get.textTheme.bodyMedium),

              Row(
                mainAxisAlignment: .center,
                spacing: 12,
                children: [
                  for (int i = 0; i < 3; i++)
                    Expanded(
                      child: InkWell(
                        onTap: () => Get.dialog(
                          Dialog(
                            child: SizedBox(
                              width: Get.width * .8,
                              height: Get.height * .7,
                              child: PageView(
                                controller: PageController(initialPage: i),
                                children: [
                                  for (int j = 0; j < 3; j++)
                                    Image.asset(
                                      "assets/events_resources/images/${widget.item["eventPictures"][j]}",
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        child: Image.asset(
                          "assets/events_resources/images/${widget.item["eventPictures"][i]}",
                        ),
                      ),
                    ),
                ],
              ),
              Text(widget.item["eventText"]),
            ],
          ),
        ),
      ),
    );
  }
}
