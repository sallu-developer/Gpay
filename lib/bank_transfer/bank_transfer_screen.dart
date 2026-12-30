import 'package:flutter/material.dart';

import '../shared/demo_alert.dart';
import 'widgets/to_others_tab.dart';
import 'widgets/to_self_tab.dart';

/// Bank transfer screen with "To others" and "To self" tabs.
class BankTransferScreen extends StatelessWidget {
  const BankTransferScreen({super.key, this.initialTabIndex = 0});

  /// Pass `1` to open directly on the "To self" tab.
  final int initialTabIndex;

  void _showMessage(BuildContext context, String message) {
    showDemoAlert(context, message);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: initialTabIndex.clamp(0, 1),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          title: const Text(
            'Bank transfer',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w400,
              color: Color(0xFF1F1F1F),
            ),
          ),
          actions: [
            PopupMenuButton<String>(
              icon: const Icon(
                Icons.more_vert_rounded,
                color: Color(0xFF1F1F1F),
              ),
              onSelected: (value) => _showMessage(context, '$value'),
              itemBuilder: (context) => const [
                PopupMenuItem(value: 'Get help', child: Text('Get help')),
                PopupMenuItem(
                  value: 'Send feedback',
                  child: Text('Send feedback'),
                ),
              ],
            ),
          ],
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(48),
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Color(0xFFE0E3EB), width: 1),
                ),
              ),
              child: TabBar(
                labelColor: Color(0xFF0B57D0),
                unselectedLabelColor: Color(0xFF444746),
                indicatorColor: Color(0xFF0B57D0),
                indicatorWeight: 3,
                labelStyle: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
                tabs: [
                  Tab(text: 'To others'),
                  Tab(text: 'To self'),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            ToOthersTab(
              onContinue: (account, ifsc) =>
                  _showMessage(context, ' Transfer to $account ($ifsc)'),
              onSearchIfsc: () => _showMessage(context, 'Search IFSC code'),
              onRecentTap: (name) => _showMessage(context, 'Selected $name'),
            ),
            ToSelfTab(
              onAddBank: () => _showMessage(context, 'Add bank account'),
              onNext: (from, to) =>
                  _showMessage(context, 'Self transfer $from → $to'),
            ),
          ],
        ),
      ),
    );
  }
}
