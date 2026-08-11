import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:tickets_w33_test/models/ticket.dart';
import 'package:tickets_w33_test/pages/records_page.dart';
import 'package:tickets_w33_test/pages/tickets_list_page.dart';

import '../controllers/tickets_controller.dart';
import 'events_list_page.dart';

class TicketsCreatePage extends StatefulWidget {
  const TicketsCreatePage({super.key});

  @override
  State<TicketsCreatePage> createState() => _TicketsCreatePageState();
}

class _TicketsCreatePageState extends State<TicketsCreatePage> {
  final controller = Get.isRegistered<TicketsController>()
      ? Get.find<TicketsController>()
      : Get.put(TicketsController());
  bool showPicture = false;
  TicketType selectedTicketType = TicketType.openingCeremony;
  final TextEditingController nameController = TextEditingController();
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
      appBar: AppBar(title: Text("Ticket Create"), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            child: Column(
              children: [
                DropdownMenu(
                  onSelected: (value) {
                    if (value == null) return;
                    selectedTicketType = value;
                  },
                  initialSelection: TicketType.openingCeremony,
                  dropdownMenuEntries: [
                    DropdownMenuEntry(
                      value: TicketType.openingCeremony,
                      label: "Opening Ceremony",
                    ),
                    DropdownMenuEntry(
                      value: TicketType.closingCeremony,
                      label: "Closing Ceremony",
                    ),
                  ],
                ),
                TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(hintText: "Input your name"),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      showPicture = !showPicture;
                    });
                  },
                  child: Text("Choose one picture"),
                ),
                Container(
                  height: Get.height * .3,
                  width: double.maxFinite,
                  color: Colors.grey,
                  child: showPicture ? Image.asset("assets/logo.png") : null,
                ),
                Spacer(),
                ElevatedButton(
                  onPressed: () {
                    Ticket ticket = Ticket(
                      id: "${controller.closingTickets.length}-${controller.openingTickets.length}",
                      title: nameController.value.text,
                      type: selectedTicketType,
                      date: DateTime.now(),
                      order: selectedTicketType == TicketType.openingCeremony
                          ? controller.openingTickets.length
                          : controller.closingTickets.length,
                    );
                    controller.addTicket(ticket);
                    Get.back();
                  },
                  child: Text("Create"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
