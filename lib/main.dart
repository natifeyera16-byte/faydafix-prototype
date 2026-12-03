import 'package:flutter/material.dart';

void main() => runApp(const FaydaFixApp());

class FaydaFixApp extends StatelessWidget {
  const FaydaFixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FaydaFix',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF0E4D5C),
        scaffoldBackgroundColor: const Color(0xFFF6F8F9),
      ),
      home: const CounterHomeScreen(),
    );
  }
}

class CounterHomeScreen extends StatefulWidget {
  const CounterHomeScreen({super.key});

  @override
  State<CounterHomeScreen> createState() => _CounterHomeScreenState();
}

class _CounterHomeScreenState extends State<CounterHomeScreen> {
  final List<String> _languages = ['አማርኛ', 'Afaan Oromoo', 'ትግርኛ', 'Soomaali'];
  String _selectedLang = 'አማርኛ';

  final TextEditingController _finController =
      TextEditingController(text: '4829-1034-7721');
  final TextEditingController _phoneController =
      TextEditingController(text: '+251 911 234 567');

  final List<String> _issues = [
    'Fingerprint Mismatch',
    'Name / DOB Record Error',
    'FIN Not Found',
    'Photo / Biometric Quality',
  ];
  String _selectedIssue = 'Fingerprint Mismatch';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E4D5C),
        foregroundColor: Colors.white,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('FaydaFix',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Text('Partner Counter Companion • Addis Ababa',
                style: TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(Icons.verified_user, size: 14, color: Color(0xFF4ADE80)),
                SizedBox(width: 4),
                Text('ET Hosted', style: TextStyle(fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF2F4),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFCBDCE0)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.account_balance, color: Color(0xFF0E4D5C)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Active Service Point: Partner Bank Counter #04',
                            style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF0E4D5C))),
                        SizedBox(height: 2),
                        Text(
                            'Connected to FaydaVerse Case System & 4-Language Call Center',
                            style: TextStyle(fontSize: 12, color: Colors.black54)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('1. Citizen Preferred Language',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _languages.map((lang) {
                final selected = _selectedLang == lang;
                return ChoiceChip(
                  label: Text(lang),
                  selected: selected,
                  selectedColor: const Color(0xFF0E4D5C),
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                  onSelected: (_) => setState(() => _selectedLang = lang),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            const Text('2. Capture Failed Check',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 10),
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _finController,
                            decoration: const InputDecoration(
                              labelText: 'Fayda ID Number (FIN)',
                              prefixIcon: Icon(Icons.badge_outlined),
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0E4D5C),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 16),
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Fayda QR Scanned: 4829-1034-7721')),
                            );
                          },
                          icon: const Icon(Icons.qr_code_scanner, size: 18),
                          label: const Text('Scan'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _phoneController,
                      decoration: const InputDecoration(
                        labelText: 'Citizen Mobile (for SMS Case ID)',
                        prefixIcon: Icon(Icons.phone_android),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('3. What Failed at the Counter?',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 10),
            ..._issues.map((issue) {
              final selected = _selectedIssue == issue;
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: selected
                        ? const Color(0xFF0E4D5C)
                        : Colors.grey.shade300,
                    width: selected ? 1.5 : 1,
                  ),
                ),
                child: RadioListTile<String>(
                  title: Text(issue,
                      style: TextStyle(
                          fontWeight:
                              selected ? FontWeight.w600 : FontWeight.normal)),
                  value: issue,
                  groupValue: _selectedIssue,
                  activeColor: const Color(0xFF0E4D5C),
                  onChanged: (val) => setState(() => _selectedIssue = val!),
                ),
              );
            }),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF16A36E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TriageScreen(
                        fin: _finController.text,
                        phone: _phoneController.text,
                        language: _selectedLang,
                        issue: _selectedIssue,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.bolt),
                label: const Text('Start 60-Second Counter Fix',
                    style:
                        TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TriageScreen extends StatefulWidget {
  final String fin;
  final String phone;
  final String language;
  final String issue;

  const TriageScreen({
    super.key,
    required this.fin,
    required this.phone,
    required this.language,
    required this.issue,
  });

  @override
  State<TriageScreen> createState() => _TriageScreenState();
}

class _TriageScreenState extends State<TriageScreen> {
  bool _step1 = true;
  bool _step2 = true;
  bool _step3 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E4D5C),
        foregroundColor: Colors.white,
        title: const Text('First-Contact Triage'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('FIN: ${widget.fin}',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15)),
                        const SizedBox(height: 4),
                        Text('Issue: ${widget.issue}',
                            style: const TextStyle(
                                color: Colors.redAccent, fontSize: 13)),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF2F4),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Text(widget.language,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.timer_outlined, color: Color(0xFF0E4D5C)),
                    SizedBox(width: 6),
                    Text('60-Second Guided Checklist',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15)),
                  ],
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text('Target < 45s',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF92400E))),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildStep(
              'Clean biometric scanner surface & check finger alignment',
              _step1,
              (v) => setState(() => _step1 = v!),
            ),
            _buildStep(
              'Retry verification with alternate finger (index / thumb)',
              _step2,
              (v) => setState(() => _step2 = v!),
            ),
            _buildStep(
              'Attempt Face / Registered-Phone OTP fallback check',
              _step3,
              (v) => setState(() => _step3 = v!),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF16A36E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ConfirmationScreen(
                        fin: widget.fin,
                        phone: widget.phone,
                        language: widget.language,
                        resolvedAtCounter: true,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Re-check Passed (Resolve at Counter)',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF0E4D5C),
                  side: const BorderSide(color: Color(0xFF0E4D5C), width: 1.5),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EscalationScreen(
                        fin: widget.fin,
                        phone: widget.phone,
                        language: widget.language,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.headset_mic_outlined),
                label: const Text(
                    'Still Failing → Route to FaydaVerse Call Center',
                    style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(String title, bool value, ValueChanged<bool?> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: value ? const Color(0xFF16A36E) : Colors.grey.shade300,
        ),
      ),
      child: CheckboxListTile(
        title: Text(title, style: const TextStyle(fontSize: 14)),
        value: value,
        activeColor: const Color(0xFF16A36E),
        onChanged: onChanged,
      ),
    );
  }
}

class EscalationScreen extends StatefulWidget {
  final String fin;
  final String phone;
  final String language;

  const EscalationScreen({
    super.key,
    required this.fin,
    required this.phone,
    required this.language,
  });

  @override
  State<EscalationScreen> createState() => _EscalationScreenState();
}

class _EscalationScreenState extends State<EscalationScreen> {
  bool _attachDoc = true;
  bool _liveCallback = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E4D5C),
        foregroundColor: Colors.white,
        title: const Text('Call Center & Case Routing'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Direct Escalation to FaydaVerse',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            const Text(
              'Failure logs and counter context are sent automatically so the citizen never has to repeat their story.',
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFF0E4D5C),
                      foregroundColor: Colors.white,
                      child: Icon(Icons.translate),
                    ),
                    title: Text('${widget.language} Call Center Queue',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text('Auto-assigned • Est. callback: 5 mins'),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Attach Supporting Document Photo'),
                    subtitle: const Text(
                        'Kebele / Passport photo captured (encrypted)'),
                    value: _attachDoc,
                    activeColor: const Color(0xFF16A36E),
                    onChanged: (v) => setState(() => _attachDoc = v),
                  ),
                  SwitchListTile(
                    title: const Text('Request Live Language Callback'),
                    subtitle: Text('Call citizen at ${widget.phone}'),
                    value: _liveCallback,
                    activeColor: const Color(0xFF16A36E),
                    onChanged: (v) => setState(() => _liveCallback = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFA7F3D0)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.lock_outline, color: Color(0xFF047857), size: 18),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Data Residency Verified: Anonymised case logs stay strictly inside Ethiopian servers.',
                      style: TextStyle(fontSize: 12, color: Color(0xFF065F46)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0E4D5C),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ConfirmationScreen(
                        fin: widget.fin,
                        phone: widget.phone,
                        language: widget.language,
                        resolvedAtCounter: false,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.send),
                label: const Text('Create Unified Case ID & Send SMS',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ConfirmationScreen extends StatelessWidget {
  final String fin;
  final String phone;
  final String language;
  final bool resolvedAtCounter;

  const ConfirmationScreen({
    super.key,
    required this.fin,
    required this.phone,
    required this.language,
    required this.resolvedAtCounter,
  });

  String _getSmsText() {
    switch (language) {
      case 'Afaan Oromoo':
        return 'Rakkoon mirkaneessa Faydaa keessanii bakka tajaajilaatti furameera. Lakk. Addaa: FDX-2026-84921. Galatoomaa.';
      case 'ትግርኛ':
        return 'ናይ ፋይዳ ምርግጋጽ ጸገምኩም ኣብ መውሃቢ ኣገልግሎት ተፈቲሑ ኣሎ። መለለዪ ቁጽሪ፦ FDX-2026-84921። የቐንየልና።';
      case 'Soomaali':
        return 'Ciladdii xaqiijinta Fayda waa la xalliyay goobta adeegga. Lambarka Kiiska: FDX-2026-84921. Mahadsanid.';
      default:
        return 'የፋይዳ ማረጋገጫ ችግርዎ በአገልግሎት መስጫው ላይ ተፈቷል። መለያ ቁጥር፦ FDX-2026-84921። እናመሰግናለን።';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E4D5C),
        foregroundColor: Colors.white,
        title: const Text('Unified Case Confirmation'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const CircleAvatar(
              radius: 28,
              backgroundColor: Color(0xFFD1FAE5),
              child: Icon(Icons.check_circle,
                  size: 36, color: Color(0xFF16A36E)),
            ),
            const SizedBox(height: 14),
            Text(
              resolvedAtCounter
                  ? 'Resolved at First Contact!'
                  : 'Routed to FaydaVerse Call Center!',
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0E4D5C)),
            ),
            const SizedBox(height: 6),
            Text(
              resolvedAtCounter
                  ? 'Re-check succeeded at counter in 38 seconds.'
                  : 'Unified Case ID created and synced with $language queue.',
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF0E4D5C),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  const Text('UNIFIED CASE ID (COUNTER + CALL CENTER)',
                      style: TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                          letterSpacing: 0.8)),
                  const SizedBox(height: 8),
                  const Text('FDX-2026-84921',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('FIN: $fin • Channel Sync: Active',
                      style: const TextStyle(
                          color: Color(0xFF5EEAD4), fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.sms_outlined,
                            size: 18, color: Color(0xFF0E4D5C)),
                        const SizedBox(width: 6),
                        Text('SMS Sent to $phone ($language)',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(_getSmsText(),
                          style: const TextStyle(fontSize: 13, height: 1.4)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0E4D5C),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () =>
                    Navigator.popUntil(context, (route) => route.isFirst),
                child: const Text('Handle Next Citizen',
                    style:
                        TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
