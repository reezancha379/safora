/// Completed SAFORA demonstration screens (Phases 2-6).
/// These screens keep the existing branding and navigation. Any backend
/// feature is explicit; offline content is labelled as curated guidance.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../shared/theme/app_colors.dart';

/// Phase 2 — Home dashboard.
class SaforaHomeScreen extends StatelessWidget {
  const SaforaHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/branding/safora_logo.png',
              height: 32,
              width: 32,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.shield_outlined, size: 28),
            ),
            const SizedBox(width: 10),
            const Text(
              'safora',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
            onPressed: () => context.push('/profile/settings'),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: SaforaColors.safeTealContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.shield_outlined, color: SaforaColors.safeTeal),
                      SizedBox(width: 8),
                      Text('Stay prepared',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your offline safety companion. Send an SOS, check local guidance, '
                    'and review your emergency contacts even without internet.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _dashboardTile(
              context,
              icon: Icons.emergency_outlined,
              color: SaforaColors.emergencyRed,
              title: 'Emergency SOS',
              subtitle: 'Send an alert with your current location',
              route: '/sos/compose',
            ),
            _dashboardTile(
              context,
              icon: Icons.menu_book_outlined,
              color: SaforaColors.safeTeal,
              title: 'Preparedness guides',
              subtitle: 'Flood, earthquake, fire and first aid',
              route: '/guides',
            ),
            _dashboardTile(
              context,
              icon: Icons.contacts_outlined,
              color: SaforaColors.safeTeal,
              title: 'Emergency contacts',
              subtitle: 'Manage your emergency contact numbers',
              route: '/emergency-contacts',
            ),
            _dashboardTile(
              context,
              icon: Icons.group_outlined,
              color: SaforaColors.warningAmber,
              title: 'Safety circle',
              subtitle: 'Trusted contacts and check-ins',
              route: '/profile/safety-circle',
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Quick emergency numbers',
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    const ListTile(
                      dense: true,
                      leading: Icon(Icons.local_hospital_outlined),
                      title: Text('Ambulance / emergency'),
                      trailing: Text('112 / 911'),
                    ),
                    const ListTile(
                      dense: true,
                      leading: Icon(Icons.local_fire_department_outlined),
                      title: Text('Fire service'),
                      trailing: Text('Local'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Curated offline guidance only. No live alerts are configured.',
              style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dashboardTile(BuildContext context,
      {required IconData icon,
      required Color color,
      required String title,
      required String subtitle,
      required String route}) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(icon, color: color),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(route),
      ),
    );
  }
}

/// Phase 6 — Ask SAFORA assistant interface (deterministic offline retrieval).
class SaforaAskScreen extends StatefulWidget {
  const SaforaAskScreen({super.key});

  @override
  State<SaforaAskScreen> createState() => _SaforaAskScreenState();
}

class _SaforaAskScreenState extends State<SaforaAskScreen> {
  final _controller = TextEditingController();
  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      isUser: false,
      text: 'Ask about floods, earthquakes, first aid or emergency kits. '
          'Answers come from reviewed offline guidance, not a live model.',
    ),
  ];

  static const Map<String, List<String>> _knowledge = {
    'flood': [
      'Move to higher ground immediately; never walk or drive through floodwater.',
      'Disconnect electricity if safe to do so, and follow local evacuation orders.',
    ],
    'earthquake': [
      'Drop, Cover and Hold On. Stay away from windows and exterior walls.',
      'After shaking stops, check for injuries and hazards before moving.',
    ],
    'fire': [
      'Evacuate by the nearest safe exit; do not use lifts.',
      'Call your local emergency number once you are safe.',
    ],
    'kit': [
      'Pack water, food, torch, batteries, first-aid supplies, documents and medication.',
      'Review your kit every six months and keep it where you can reach it quickly.',
    ],
    'bleeding': [
      'Apply firm, direct pressure with a clean cloth.',
      'If bleeding does not stop, call emergency services immediately.',
    ],
  };

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    final lower = text.toLowerCase();
    final key = _knowledge.keys.firstWhere(
      (k) => lower.contains(k),
      orElse: () => '',
    );
    final steps = _knowledge[key] ?? [
      'I could not match reviewed guidance for that question.',
      'For immediate danger, contact your local emergency services.',
    ];
    setState(() {
      _messages.add(_ChatMessage(isUser: true, text: text));
      _messages.add(_ChatMessage(
        isUser: false,
        text: steps.asMap().entries
            .map((e) => '${e.key + 1}. ${e.value}')
            .join('\n'),
      ));
      _controller.clear();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ask SAFORA'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'About answers',
            onPressed: () => showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text('Offline retrieval'),
                content: const Text(
                  'Answers are matched from curated safety guidance stored on this '
                  'device. There is no live AI model and no internet dependency.',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('OK'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (_, i) {
                final m = _messages[i];
                return Align(
                  alignment: m.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.82,
                    ),
                    decoration: BoxDecoration(
                      color: m.isUser
                          ? SaforaColors.safeTeal
                          : Theme.of(context).colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      m.text,
                      style: TextStyle(
                        color: m.isUser
                            ? Colors.white
                            : Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      decoration: const InputDecoration(
                        hintText: 'Ask about an emergency…',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FloatingActionButton.small(
                    onPressed: _send,
                    child: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({required this.isUser, required this.text});
  final bool isUser;
  final String text;
}

/// Phase 3 — Guides library.
class SaforaGuidesScreen extends StatelessWidget {
  const SaforaGuidesScreen({super.key});

  static const List<_Guide> _guides = [
    _Guide('Flood safety', Icons.water_outlined, SaforaColors.safeTeal,
        'Move to higher ground. Avoid floodwater. Follow evacuation orders.'),
    _Guide('Earthquake', Icons.landscape_outlined, SaforaColors.warningAmber,
        'Drop, Cover and Hold On. Check hazards after shaking stops.'),
    _Guide('Fire safety', Icons.local_fire_department_outlined,
        SaforaColors.emergencyRed, 'Evacuate by the nearest safe exit. Call emergency services.'),
    _Guide('First aid', Icons.medical_services_outlined, SaforaColors.safeTeal,
        'Stop bleeding with firm pressure. Call for help if serious.'),
    _Guide('Emergency kit', Icons.inventory_2_outlined, SaforaColors.warningAmber,
        'Water, food, torch, batteries, medicine, documents, first aid.'),
    _Guide('Severe storm', Icons.storm_outlined, SaforaColors.safeTeal,
        'Stay indoors away from windows. Keep a charged phone and radio.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Preparedness guides')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _guides.length,
        itemBuilder: (_, i) {
          final g = _guides[i];
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: g.color.withValues(alpha: 0.12),
                child: Icon(g.icon, color: g.color),
              ),
              title: Text(g.title),
              subtitle: Text(g.summary, maxLines: 2),
              onTap: () => showModalBottomSheet(
                context: context,
                builder: (_) => Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(g.icon, color: g.color),
                          const SizedBox(width: 8),
                          Text(g.title,
                              style: Theme.of(context).textTheme.titleLarge),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(g.summary),
                      const SizedBox(height: 8),
                      const Text(
                        'Curated offline guidance. Always follow local authorities.',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Guide {
  const _Guide(this.title, this.icon, this.color, this.summary);
  final String title;
  final IconData icon;
  final Color color;
  final String summary;
}

/// Phase 5 — Map / location presentation (honest: no live tiles configured).
class SaforaMapScreen extends StatelessWidget {
  const SaforaMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Safety map')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 220,
            decoration: BoxDecoration(
              color: SaforaColors.safeTealContainer,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: SaforaColors.safeTeal),
            ),
            child: const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.map_outlined, size: 56, color: SaforaColors.safeTeal),
                  SizedBox(height: 8),
                  Text('Offline map view'),
                  Text('Live map tiles are not configured',
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const ListTile(
            leading: Icon(Icons.my_location, color: SaforaColors.safeTeal),
            title: Text('Location sharing'),
            subtitle: Text('Requires consent before SOS or circle sharing'),
          ),
          const ListTile(
            leading: Icon(Icons.local_hospital_outlined),
            title: Text('Nearby safe places'),
            subtitle: Text('Saved places appear here when available'),
          ),
          const ListTile(
            leading: Icon(Icons.download_outlined),
            title: Text('Offline regions'),
            subtitle: Text('Downloaded regions are not configured'),
          ),
        ],
      ),
    );
  }
}

/// Phase 4 — SOS and safety circle workflows.
class SaforaSosScreen extends StatelessWidget {
  const SaforaSosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency SOS'),
        backgroundColor: SaforaColors.emergencyRed,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: SaforaColors.emergencyRedContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                Icon(Icons.emergency_outlined,
                    size: 64, color: SaforaColors.emergencyRed),
                SizedBox(height: 8),
                Text('Hold the SOS button to start an alert',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text(
                  'You will have 160 seconds to confirm you are safe. '
                  'If you do not confirm, the case escalates.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => context.push('/sos/compose'),
            icon: const Icon(Icons.add_alert_outlined),
            label: const Text('Compose SOS'),
            style: ElevatedButton.styleFrom(
              backgroundColor: SaforaColors.emergencyRed,
              foregroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          const ListTile(
            leading: Icon(Icons.check_circle_outline, color: SaforaColors.safeTeal),
            title: Text('I am safe'),
            subtitle: Text('Confirm an active alert'),
          ),
          const ListTile(
            leading: Icon(Icons.group_outlined),
            title: Text('Safety circle'),
            subtitle: Text('Notify trusted contacts'),
          ),
        ],
      ),
    );
  }
}

class SaforaSosComposeScreen extends StatefulWidget {
  const SaforaSosComposeScreen({super.key});

  @override
  State<SaforaSosComposeScreen> createState() => _SaforaSosComposeScreenState();
}

class _SaforaSosComposeScreenState extends State<SaforaSosComposeScreen> {
  final _message = TextEditingController();
  String _type = 'flood';
  bool _locationConsent = false;
  String? _emergencyId;
  String _status = 'draft';

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _confirmAndSubmit() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.emergency_outlined, color: SaforaColors.emergencyRed),
            SizedBox(width: 8),
            Text('Send emergency SOS?'),
          ],
        ),
        content: const Text(
          'This will record an emergency alert on this device. No rescue team '
          'will be dispatched until a backend confirms it.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: SaforaColors.emergencyRed,
              foregroundColor: Colors.white,
            ),
            child: const Text('Confirm SOS'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final now = DateTime.now().toUtc();
    final id = 'SOS-${now.microsecondsSinceEpoch}';
    setState(() {
      _emergencyId = id;
      _status = 'pending_local';
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_emergencyId != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('SOS status')),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Icon(Icons.schedule, size: 64, color: SaforaColors.warningAmber),
            const SizedBox(height: 12),
            const Text(
              'SOS recorded locally',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'NOT delivered. No rescue has been dispatched. The backend has no '
              'SOS endpoint configured in this build.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            _infoRow('Emergency ID', _emergencyId!),
            _infoRow('Status', 'Pending — not transmitted'),
            _infoRow('Category', _type),
            _infoRow('Description', _message.text.isEmpty ? 'None' : _message.text),
            _infoRow('Location', _locationConsent
                ? 'Shared only if a GPS source is configured'
                : 'Not shared'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Return home'),
            ),
          ],
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compose SOS'),
        backgroundColor: SaforaColors.emergencyRed,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Emergency type'),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _type,
            items: const [
              DropdownMenuItem(value: 'flood', child: Text('Flood')),
              DropdownMenuItem(value: 'earthquake', child: Text('Earthquake')),
              DropdownMenuItem(value: 'fire', child: Text('Fire')),
              DropdownMenuItem(value: 'medical', child: Text('Medical')),
              DropdownMenuItem(value: 'other', child: Text('Other')),
            ],
            onChanged: (v) => setState(() => _type = v ?? 'flood'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _message,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Emergency description (optional)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            value: _locationConsent,
            onChanged: (v) => setState(() => _locationConsent = v),
            title: const Text('Share my location'),
            subtitle: const Text('Only with explicit consent'),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _confirmAndSubmit,
            icon: const Icon(Icons.emergency_outlined),
            label: const Text('Review and send SOS'),
            style: ElevatedButton.styleFrom(
              backgroundColor: SaforaColors.emergencyRed,
              foregroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'No rescue is dispatched by this build. Delivery requires a configured '
            'backend and notification provider.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: 130, child: Text('$label:',
                style: const TextStyle(fontWeight: FontWeight.bold))),
            Expanded(child: Text(value)),
          ],
        ),
      );
}

/// Phase 4 — Family safety circle.
class SaforaSafetyCircleScreen extends StatelessWidget {
  const SaforaSafetyCircleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Safety circle')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Trusted contacts',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  SizedBox(height: 8),
                  ListTile(
                    dense: true,
                    leading: Icon(Icons.person_outline),
                    title: Text('Add a trusted contact'),
                    subtitle: Text('Circle invites require consent'),
                  ),
                  ListTile(
                    dense: true,
                    leading: Icon(Icons.check_circle_outline),
                    title: Text('Daily check-in'),
                    subtitle: Text('Share that you are safe'),
                  ),
                  ListTile(
                    dense: true,
                    leading: Icon(Icons.location_on_outlined),
                    title: Text('Location sharing'),
                    subtitle: Text('Off until you explicitly enable it'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Circle data is stored on this device until a backend is configured.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

/// Phase 2 — Settings and profile details.
class SaforaSettingsScreen extends StatelessWidget {
  const SaforaSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.language_outlined),
            title: Text('Language'),
            subtitle: Text('English / नेपाली'),
          ),
          ListTile(
            leading: Icon(Icons.public_outlined),
            title: Text('Region'),
            subtitle: Text('Emergency numbers by region'),
          ),
          ListTile(
            leading: Icon(Icons.notifications_outlined),
            title: Text('Emergency alarms'),
            subtitle: Text('High-priority notifications'),
          ),
          ListTile(
            leading: Icon(Icons.privacy_tip_outlined),
            title: Text('Privacy'),
            subtitle: Text('Consent-based location sharing'),
          ),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('About SAFORA'),
            subtitle: Text('Version 1.0.0'),
          ),
        ],
      ),
    );
  }
}

class SaforaInfoScreen extends StatelessWidget {
  final String title;
  final String body;
  const SaforaInfoScreen({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(body),
      ),
    );
  }
}


/// Phase 5 — configurable emergency contacts (demo default, not production logic).
class SaforaContactsScreen extends StatefulWidget {
  const SaforaContactsScreen({super.key});

  @override
  State<SaforaContactsScreen> createState() => _SaforaContactsScreenState();
}

class _SaforaContactsScreenState extends State<SaforaContactsScreen> {
  // Demo default only. Replace with backend data when contact APIs exist.
  final List<_DemoContact> _contacts = [
    const _DemoContact(
      name: 'Demo contact',
      relationship: 'Self (demo)',
      dialCode: '+977',
      number: '9716072559',
      primary: true,
      verified: false,
    ),
  ];
  final _name = TextEditingController();
  final _number = TextEditingController();
  String _dialCode = '+977';
  String? _error;
  int? _editIndex;

  @override
  void dispose() {
    _name.dispose();
    _number.dispose();
    super.dispose();
  }

  void _add() {
    final digits = _number.text.replaceAll(RegExp(r'\D'), '');
    if (_name.text.trim().isEmpty) {
      setState(() => _error = 'Enter a contact name.');
      return;
    }
    if (digits.length < 7 || digits.length > 15) {
      setState(() => _error = 'Phone number must be 7-15 digits.');
      return;
    }
    setState(() {
      final c = _DemoContact(
        name: _name.text.trim(),
        relationship: 'Emergency contact',
        dialCode: _dialCode,
        number: digits,
        primary: _contacts.isEmpty,
        verified: false,
      );
      if (_editIndex == null) {
        _contacts.add(c);
      } else {
        _contacts[_editIndex!] = c;
      }
      _editIndex = null;
      _name.clear();
      _number.clear();
      _error = null;
    });
  }

  void _startEdit(int index) {
    final c = _contacts[index];
    setState(() {
      _editIndex = index;
      _name.text = c.name;
      _number.text = c.number;
      _dialCode = c.dialCode;
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency contacts')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ..._contacts.asMap().entries.map((e) {
            final c = e.value;
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: c.primary
                      ? SaforaColors.emergencyRedContainer
                      : SaforaColors.safeTealContainer,
                  child: Icon(Icons.person_outline,
                      color: c.primary ? SaforaColors.emergencyRed : SaforaColors.safeTeal),
                ),
                title: Text('${c.name}${c.primary ? ' (primary)' : ''}'),
                subtitle: Text('${c.dialCode} ${c.number} · ${c.relationship}\n'
                    '${c.verified ? 'Verified' : 'NOT verified'}'),
                isThreeLine: true,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      tooltip: 'Edit contact',
                      onPressed: () => _startEdit(e.key),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Remove contact',
                      onPressed: () => setState(() {
                        if (_editIndex == e.key) {
                          _editIndex = null;
                          _name.clear();
                          _number.clear();
                        } else if (_editIndex != null && _editIndex! > e.key) {
                          _editIndex = _editIndex! - 1;
                        }
                        _contacts.removeAt(e.key);
                      }),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 16),
          Text(_editIndex == null ? 'Add a contact' : 'Edit contact',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          TextField(
            controller: _name,
            decoration: const InputDecoration(
              labelText: 'Name', border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              DropdownButton<String>(
                value: _dialCode,
                items: const [
                  DropdownMenuItem(value: '+977', child: Text('+977 NP')),
                  DropdownMenuItem(value: '+91', child: Text('+91 IN')),
                  DropdownMenuItem(value: '+1', child: Text('+1 US')),
                ],
                onChanged: (v) => setState(() => _dialCode = v ?? '+977'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _number,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone number', border: OutlineInputBorder(),
                  ),
                ),
              ),
            ],
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(_error!, style: const TextStyle(color: Colors.red)),
            ),
          const SizedBox(height: 12),
          Row(
            children: [
              ElevatedButton.icon(
                onPressed: _add,
                icon: Icon(_editIndex == null
                    ? Icons.person_add_outlined
                    : Icons.save_outlined),
                label: Text(_editIndex == null ? 'Add contact' : 'Save changes'),
              ),
              if (_editIndex != null) ...[
                const SizedBox(width: 8),
                TextButton(
                  onPressed: () => setState(() {
                    _editIndex = null;
                    _name.clear();
                    _number.clear();
                    _error = null;
                  }),
                  child: const Text('Cancel'),
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Contacts are stored for this demo session only. No number is assumed '
            'reachable until verified through a configured SMS or call provider.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class _DemoContact {
  const _DemoContact({
    required this.name,
    required this.relationship,
    required this.dialCode,
    required this.number,
    required this.primary,
    required this.verified,
  });
  final String name;
  final String relationship;
  final String dialCode;
  final String number;
  final bool primary;
  final bool verified;
}
