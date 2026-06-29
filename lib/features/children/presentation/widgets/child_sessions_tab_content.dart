import 'package:flutter/material.dart';
import '../../models/child_session_model.dart';
import 'session_card.dart';
import 'sessions_section_header.dart';

class ChildSessionsTabContent extends StatelessWidget {
  final ChildSessionModel sessionModel;
  final List<SessionCard> sessions;

  const ChildSessionsTabContent({
    super.key,
    required this.sessionModel,
    required this.sessions,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 20, bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SessionsSectionHeader(
            title: sessionModel.title,
            subtitle: sessionModel.description,
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: sessions.length,
              itemBuilder: (context, index) {
                final session = sessions[index];
                return SessionCardWidget(
                  session: session,
                  onWatchTapped: () {
                    // TODO: Open session video from API URL via Child Repository
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('تشغيل: ${session.title}')),
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
