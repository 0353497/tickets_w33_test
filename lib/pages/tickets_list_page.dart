import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tickets_w33_test/pages/tickets_create_page.dart';
import 'package:tickets_w33_test/pages/tickets_details_page.dart';

import '../controllers/tickets_controller.dart';
import '../models/ticket.dart';
import 'events_list_page.dart';
import 'records_page.dart';

class TicketsListPage extends StatelessWidget {
  const TicketsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Only register once; reuse the same instance on rebuilds.
    final controller = Get.isRegistered<TicketsController>()
        ? Get.find<TicketsController>()
        : Get.put(TicketsController());

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Tickets List"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () => Get.to(() => const TicketsCreatePage()),
                child: const Text("Create a new ticket"),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Obx(() {
                  // Force an actual read inside the Obx scope so GetX
                  // can register the subscription.
                  final tickets = controller.openingTickets.toList();
                  return _TicketGroup(
                    title: "Opening Ceremony Tickets",
                    type: TicketType.openingCeremony,
                    tickets: tickets,
                    controller: controller,
                  );
                }),
              ),
              Expanded(
                child: Obx(() {
                  final tickets = controller.closingTickets.toList();
                  return _TicketGroup(
                    title: "Closing Ceremony Tickets",
                    type: TicketType.closingCeremony,
                    tickets: tickets,
                    controller: controller,
                  );
                }),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (value) {
          if (value == 0) Get.to(() => const EventsListPage());
          if (value == 1) Get.to(() => const TicketsListPage());
          if (value == 2) Get.to(() => const RecordsPage());
        },
        items: const [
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
    );
  }
}

class _TicketGroup extends StatelessWidget {
  const _TicketGroup({
    required this.title,
    required this.type,
    required this.tickets,
    required this.controller,
  });

  final String title;
  final TicketType type;
  final List<Ticket> tickets;
  final TicketsController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
        Expanded(
          child: tickets.isEmpty
              ? const Center(child: Text("No tickets yet"))
              : ReorderableListView.builder(
                  itemCount: tickets.length,
                  onReorder: (oldIndex, newIndex) {
                    controller.reorder(type, oldIndex, newIndex);
                  },
                  itemBuilder: (context, index) {
                    final ticket = tickets[index];
                    return Dismissible(
                      key: ValueKey(ticket.id),
                      direction: DismissDirection.horizontal,
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      secondaryBackground: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) => controller.deleteTicket(ticket),
                      child: ListTile(
                        title: Text(ticket.title),
                        subtitle: Text(
                          "${ticket.date.year}-${ticket.date.month.toString().padLeft(2, '0')}-${ticket.date.day.toString().padLeft(2, '0')}",
                        ),
                        onTap: () =>
                            Get.to(() => TicketsDetailsPage(ticket: ticket)),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
