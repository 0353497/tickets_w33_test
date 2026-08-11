import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:tickets_w33_test/models/ticket.dart';
import 'package:tickets_w33_test/pages/records_page.dart';
import 'package:tickets_w33_test/pages/tickets_list_page.dart';

import 'events_list_page.dart';

class TicketsDetailsPage extends StatefulWidget {
  const TicketsDetailsPage({super.key, required this.ticket});
  final Ticket ticket;
  @override
  State<TicketsDetailsPage> createState() => _TicketsDetailsPageState();
}

class _TicketsDetailsPageState extends State<TicketsDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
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
        automaticallyImplyLeading: true,
        title: Text("Ticket Details"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(64.0),
          child: Column(
            children: [
              Expanded(
                child: Card(
                  child: Column(
                    children: [
                      Expanded(child: Image.asset("assets/logo.png")),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                "Ticket type: ${widget.ticket.type == TicketType.openingCeremony ? "Opening" : "Closing"}",
                              ),
                              Text("Audience’s name: ${widget.ticket.title}"),
                              Text(
                                DateFormat(
                                  "YYYY-MM-DD HH:MM",
                                ).format(widget.ticket.date),
                              ),
                              Text("Seat: ${widget.ticket.seat}"),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Get.snackbar("Save Successfully", "");
                },
                child: Text("Download"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
