import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/ticket.dart';

class TicketsController extends GetxController {
  static const _key = 'tickets';

  final openingTickets = <Ticket>[].obs;
  final closingTickets = <Ticket>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadTickets();
  }

  Future<void> loadTickets() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) {
      openingTickets.value = [];
      closingTickets.value = [];
      return;
    }
    final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
    final tickets = decoded
        .map((e) => Ticket.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
    _splitAndSort(tickets);
  }

  void _splitAndSort(List<Ticket> tickets) {
    final opening =
        tickets.where((t) => t.type == TicketType.openingCeremony).toList()
          ..sort((a, b) => a.order.compareTo(b.order));
    final closing =
        tickets.where((t) => t.type == TicketType.closingCeremony).toList()
          ..sort((a, b) => a.order.compareTo(b.order));
    openingTickets.value = opening;
    closingTickets.value = closing;
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    final all = [...openingTickets, ...closingTickets];
    final encoded = jsonEncode(all.map((t) => t.toJson()).toList());
    await prefs.setString(_key, encoded);
  }

  Future<void> addTicket(Ticket ticket) async {
    final list = ticket.type == TicketType.openingCeremony
        ? openingTickets
        : closingTickets;
    ticket.order = list.length;
    list.add(ticket);
    await _persist();
  }

  /// Reorder within a single group. Cross-group drag is prevented by
  /// using two separate ReorderableListViews (see the page), so `type`
  /// here just tells us which list to mutate.
  Future<void> reorder(TicketType type, int oldIndex, int newIndex) async {
    final list = type == TicketType.openingCeremony
        ? openingTickets
        : closingTickets;
    if (newIndex > oldIndex) newIndex -= 1;
    final item = list.removeAt(oldIndex);
    list.insert(newIndex, item);
    for (var i = 0; i < list.length; i++) {
      list[i].order = i;
    }
    list.refresh();
    await _persist();
  }

  Future<void> deleteTicket(Ticket ticket) async {
    if (ticket.type == TicketType.openingCeremony) {
      openingTickets.remove(ticket);
    } else {
      closingTickets.remove(ticket);
    }
    for (var i = 0; i < openingTickets.length; i++) {
      openingTickets[i].order = i;
    }
    for (var i = 0; i < closingTickets.length; i++) {
      closingTickets[i].order = i;
    }
    await _persist();
  }
}
