import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_check_radio/custom_list-tile.dart';
import 'package:flutter_check_radio/dropdown_tiles.dart';
import 'extension_function.dart';

class ApplicationForm extends StatefulWidget {
  const ApplicationForm({super.key});

  @override
  State<ApplicationForm> createState() => _ApplicationFormState();
}

class _ApplicationFormState extends State<ApplicationForm> {
  final _formKey = GlobalKey<FormState>();

  // controllers (dispose in dispose)
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _about = TextEditingController();

  // UI state
  String _gender = 'Male';
  bool _agree = false;
  bool _notifications = true;
  String? _selectedCity;
  final List<String> _cities = ['Karachi', 'Lahore', 'Islamabad'];

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _address.dispose();
    _about.dispose();
    super.dispose();
  }

  InputDecoration _decorate(String label, {IconData? icon}) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      prefixIcon: icon != null ? Icon(icon, color: Colors.white70) : null,
      filled: true,
      fillColor: const Color.fromARGB(255, 255, 255, 255).withOpacity(0.08),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.14)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.cyanAccent, width: 2),
      ),
    );
  }

  void _submit() {
    final valid = _formKey.currentState?.validate() ?? false;
    if (!valid) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("fill all the information correctly")));
      return;
    }
    if (!_agree) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("You must accept the Terms & Conditions")),
      );
      return;
    }

    // Simple success toast
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Submitted: ${_name.text.trim()} — ${_email.text.trim()}',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final maxWidth = width >= 900
        ? 700
        : width >= 600
        ? 560
        : width * 0.96;

    return Scaffold(
      // Drawer for professional feel
      drawer: _buildDrawer(),
      appBar: AppBar(
        title: const Text('Application Form'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF6D28D9),
              Color(0xFFDB2777),
              Color(0xFF3B82F6),
              Color(0xFF14B8A6),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: ListView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            children: [
              // Logo header (wave/clipper could be added separately)
              const SizedBox(height: 8),
              Center(
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 10),
                    ],
                  ),
                  child: const Icon(
                    Icons.flutter_dash_sharp,
                    color: Colors.white,
                    size: 56,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text(
                  ' Application Form',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Glass card
              Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 700),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                      child: Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(85, 255, 255, 255),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.12),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black38,
                              blurRadius: 12,
                              offset: Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              // Full Name
                              TextFormField(
                                controller: _name,
                                style: const TextStyle(color: Colors.white),
                                decoration: _decorate(
                                  'Full Name',
                                  icon: Icons.person,
                                ),
                                validator: (v) =>
                                    (v == null || v.trim().isEmpty)
                                    ? 'Name is required'
                                    : null,
                              ),
                              const SizedBox(height: 12),

                              // Email (uses extension validator)
                              TextFormField(
                                controller: _email,
                                keyboardType: TextInputType.emailAddress,
                                style: const TextStyle(color: Colors.white),
                                decoration: _decorate(
                                  'Email',
                                  icon: Icons.email,
                                ),
                                validator: (v) {
                                  if (v == null || v.trim().isEmpty) {
                                    return 'Email is required';
                                  }
                                  if (!v.isValidEmail()) {
                                    return 'Enter a valid email';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 12),

                              // Phone (11 digits)
                             Container(
  padding: const EdgeInsets.symmetric(horizontal: 8),
  decoration: BoxDecoration(
    color: Colors.white.withOpacity(0.08),
    borderRadius: BorderRadius.circular(12),
  ),
  child:Container(
  padding: const EdgeInsets.symmetric(horizontal: 8),
  decoration: BoxDecoration(
    color: Colors.white.withOpacity(0.08),
    borderRadius: BorderRadius.circular(12),
  ),
  child: Row(
    children: [
      // Country Code Dropdown
      DropdownButton<String>(
        value: "+92",
        dropdownColor: Colors.deepPurple.shade400,
        underline: const SizedBox(), // removes underline
        style: const TextStyle(color: Colors.white, fontSize: 16),
        items: [
          DropdownMenuItem(
            value: "+92",
            child: CountryCodes(flagImage: NetworkImage("https://flagcdn.com/w40/pk.png"), code: "+92"),
          ),
          DropdownMenuItem(
            value: "+1",
            child: CountryCodes(flagImage: NetworkImage("https://flagcdn.com/w40/us.png"), code: "+1"),
          ),
          DropdownMenuItem(
            value: "+91",
            child: CountryCodes(flagImage: NetworkImage("https://flagcdn.com/w40/in.png"), code: "+91"),
          ),
        ],
        onChanged: (value) {
         
        },
      ),

      const SizedBox(width: 8),

      // Phone Number Field
      Expanded(
        child: TextFormField(
          controller: _phone,
          keyboardType: TextInputType.phone,
          maxLength: 10, // ✅ changed
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: "Phone Number",
            hintStyle: TextStyle(color: Colors.white54),
            counterText: '', // hides counter
          ),
          validator: (v) {
            final val = v?.trim() ?? '';
            if (val.isEmpty) return 'Phone is required';
            if (!val.isNumeric()) return 'Digits only';
            if (val.length != 10) return 'Phone must be 10 digits';
            return null;
          },
        ),
      ),
    ],
  ),
),

),

                              const SizedBox(height: 8),

                              // City dropdown (3 cities)
                              DropdownButtonFormField<String>(
                                value: _selectedCity,
                                dropdownColor: Colors.deepPurple.shade400,
                                decoration: _decorate(
                                  'Select City',
                                  icon: Icons.location_city,
                                ),
                                items: _cities
                                    .map(
                                      (c) => DropdownMenuItem(
                                        value: c,
                                        child: Text(
                                          c,
                                          style: const TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (v) =>
                                    setState(() => _selectedCity = v),
                                validator: (v) =>
                                    v == null ? 'Please select a city' : null,
                              ),
                              const SizedBox(height: 12),

                              // About (short)
                              TextFormField(
                                controller: _about,
                                maxLines: 2,
                                style: const TextStyle(color: Colors.white),
                                decoration: _decorate(
                                  'About You',
                                  icon: Icons.info_outline,
                                ),
                                validator: (v) =>
                                    (v == null || v.trim().isEmpty)
                                    ? 'Tell us a bit about you'
                                    : null,
                              ),
                              const SizedBox(height: 12),

                              // Gender radios
                              Row(
                                children: [
                                  const Text(
                                    'Gender:',
                                    style: TextStyle(color: Colors.white70),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Wrap(
                                      spacing: 8,
                                      children: [
                                        ChoiceChip(
                                          label: const Text('Male'),
                                          selected: _gender == 'Male',
                                          onSelected: (_) =>
                                              setState(() => _gender = 'Male'),
                                        ),
                                        ChoiceChip(
                                          label: const Text('Female'),
                                          selected: _gender == 'Female',
                                          onSelected: (_) => setState(
                                            () => _gender = 'Female',
                                          ),
                                        ),
                                        ChoiceChip(
                                          label: const Text('Other'),
                                          selected: _gender == 'Other',
                                          onSelected: (_) =>
                                              setState(() => _gender = 'Other'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),

                              // Terms checkbox (must agree)
                              CheckboxListTile(
                                contentPadding: EdgeInsets.zero,
                                value: _agree,
                                onChanged: (v) =>
                                    setState(() => _agree = v ?? false),
                                title: const Text(
                                  'I agree to the Terms & Conditions',
                                  style: TextStyle(color: Colors.white),
                                ),
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                              ),

                              // Toggle switch
                              SwitchListTile(
                                contentPadding: EdgeInsets.zero,
                                value: _notifications,
                                onChanged: (v) =>
                                    setState(() => _notifications = v),
                                title: const Text(
                                  'Enable Notifications',
                                  style: TextStyle(color: Colors.white),
                                ),
                                activeColor: Colors.cyanAccent,
                              ),

                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: _submit,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color.fromARGB(
                                      255,
                                      109,
                                      102,
                                      188,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text(
                                    'Submit',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Drawer _buildDrawer() {
    return Drawer(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF9333EA), Color(0xFFEC4899)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.transparent),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.flutter_dash_sharp, size: 64, color: Colors.white),
                  SizedBox(height: 8),
                  Text(
                    'My App',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            ),
            // ListTile(
            //   leading: const Icon(Icons.home, color: Colors.white),
            //   title: const Text('Home', style: TextStyle(color: Colors.white)),
            //   onTap: () => Navigator.of(context).pop(),
            // ),"
             CustomListTile(title: 'Home', icon: Icons.home),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.white),
              title: const Text(
                'Profile',
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.white),
              title: const Text(
                'Settings',
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {},
            ),
            const Divider(color: Colors.white54),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text(
                'Logout',
                style: TextStyle(color: Colors.redAccent),
              ),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
