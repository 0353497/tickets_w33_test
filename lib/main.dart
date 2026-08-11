// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:tickets_w33_test/pages/events_list_page.dart';

void main() {
  runApp(const MyApp());

  const QuickActions quickActions = QuickActions();

  quickActions.setShortcutItems(<ShortcutItem>[
    const ShortcutItem(type: 'events', localizedTitle: 'Events'),
    const ShortcutItem(type: 'tickets', localizedTitle: 'Tickets'),
    const ShortcutItem(type: 'records', localizedTitle: 'Records'),
  ]);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: EventsListPage());
  }
}
