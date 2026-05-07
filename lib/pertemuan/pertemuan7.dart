import 'package:flutter/material.dart';

class RadiobuttonPage extends StatefulWidget {
  const RadiobuttonPage({super.key});

  @override
  _CompleteRadioButtonFormState createState() =>
      _CompleteRadioButtonFormState();
}

class _CompleteRadioButtonFormState extends State<RadiobuttonPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _umurController = TextEditingController();

  String? _selectedGender;
  String? _selectedJob;
  String? _selectedWorkType;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<Map<String, dynamic>> _jobOptions = [
    {
      'value': 'Admin',
      'icon': Icons.support_agent,
      'color': Color(0xFF2196F3),
      'description': 'Mengelola data',
    },
    {
      'value': 'Guru',
      'icon': Icons.school,
      'color': Color(0xFF9C27B0),
      'description': 'Mendidik generasi',
    },
    {
      'value': 'Programmer',
      'icon': Icons.code,
      'color': Color(0xFF4CAF50),
      'description': 'Mengembangkan software',
    },
    {
      'value': 'Pengusaha',
      'icon': Icons.business,
      'color': Color(0xFFFFA000),
      'description': 'Mengelola bisnis',
    },
    {
      'value': 'Desainer',
      'icon': Icons.design_services,
      'color': Color(0xFF00BCD4),
      'description': 'Kreativitas visual',
    },
  ];

  final List<Map<String, dynamic>> _workTypeOptions = [
    {
      'value': 'Full Time',
      'subtitle': 'Bekerja 40 jam/minggu',
      'icon': Icons.work,
      'color': Color(0xFF00897B),
      'benefits': ['Asuransi kesehatan', 'Tunjangan hari raya'],
    },
    {
      'value': 'Part Time',
      'subtitle': 'Bekerja < 40 jam/minggu',
      'icon': Icons.access_time,
      'color': Color(0xFFFB8C00),
      'benefits': ['Jadwal fleksibel', 'Liburan panjang'],
    },
    {
      'value': 'Freelance',
      'subtitle': 'Pekerja lepas',
      'icon': Icons.laptop,
      'color': Color(0xFF8E24AA),
      'benefits': ['Kerja remote', 'Rate per project'],
    },
    {
      'value': 'Kontrak',
      'subtitle': 'Perjanjian waktu tertentu',
      'icon': Icons.description,
      'color': Color(0xFFE65100),
      'benefits': ['Bonus kontrak', 'Evaluasi berkala'],
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _namaController.dispose();
    _umurController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Form dengan RadioButton"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF00695C), Color(0xFF00BFA5)],
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
          ),
        ),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildModernTextField(
                  controller: _namaController,
                  label: "Nama",
                  hint: "Masukkan nama",
                  icon: Icons.person,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Wajib diisi" : null,
                ),
                const SizedBox(height: 20),
                _buildModernTextField(
                  controller: _umurController,
                  label: "Umur",
                  hint: "Masukkan umur",
                  icon: Icons.cake,
                  keyboardType: TextInputType.number,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Wajib diisi" : null,
                ),

                const SizedBox(height: 20),

                /// GENDER
                Row(
                  children: [
                    Expanded(
                      child: _buildAnimatedGenderCard(
                        title: "Laki-laki",
                        value: "Laki-laki",
                        groupValue: _selectedGender,
                        icon: Icons.male,
                        color: Colors.blue,
                        gradient: const LinearGradient(
                          colors: [Colors.blue, Colors.lightBlue],
                        ),
                        onChanged: (v) => setState(() => _selectedGender = v),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildAnimatedGenderCard(
                        title: "Perempuan",
                        value: "Perempuan",
                        groupValue: _selectedGender,
                        icon: Icons.female,
                        color: Colors.pink,
                        gradient: const LinearGradient(
                          colors: [Colors.pink, Colors.pinkAccent],
                        ),
                        onChanged: (v) => setState(() => _selectedGender = v),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// JOB
                Wrap(
                  spacing: 10,
                  children: _jobOptions.map((job) {
                    return ChoiceChip(
                      label: Text(job['value']),
                      selected: _selectedJob == job['value'],
                      onSelected: (_) {
                        setState(() => _selectedJob = job['value']);
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 20),

                /// WORK TYPE
                Column(
                  children: _workTypeOptions.map((work) {
                    return _buildModernWorkTile(
                      work: work,
                      groupValue: _selectedWorkType,
                      onChanged: (v) => setState(() => _selectedWorkType = v),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(
                      child: _buildGradientButton(
                        onPressed: _submitForm,
                        text: "Simpan",
                        icon: Icons.save,
                        gradient: const LinearGradient(
                          colors: [Color(0xFF00897B), Color(0xFF00BFA5)],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildOutlineButton(
                        onPressed: _resetForm,
                        text: "Reset",
                        icon: Icons.refresh,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ================= WIDGET =================

  Widget _buildModernTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
      validator: validator,
    );
  }

  Widget _buildAnimatedGenderCard({
    required String title,
    required String value,
    required String? groupValue,
    required IconData icon,
    required Color color,
    required Gradient gradient,
    required Function(String) onChanged,
  }) {
    final isSelected = groupValue == value;

    return GestureDetector(
      onTap: () => onChanged(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: isSelected ? gradient : null,
          color: isSelected ? null : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? Colors.white : color),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(color: isSelected ? Colors.white : color),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernWorkTile({
    required Map<String, dynamic> work,
    required String? groupValue,
    required Function(String) onChanged,
  }) {
    final isSelected = groupValue == work['value'];
    final workColor = work['color'];

    return RadioListTile(
      title: Text(work['value']),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(work['subtitle']),
          Wrap(
            spacing: 6,
            children: (work['benefits'] as List<String>)
                .map((b) => Chip(label: Text(b)))
                .toList(),
          ),
        ],
      ),
      value: work['value'],
      groupValue: groupValue,
      onChanged: (v) => onChanged(v.toString()),
      activeColor: workColor,
    );
  }

  Widget _buildGradientButton({
    required VoidCallback onPressed,
    required String text,
    required IconData icon,
    required Gradient gradient,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(text),
    );
  }

  Widget _buildOutlineButton({
    required VoidCallback onPressed,
    required String text,
    required IconData icon,
  }) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(text),
    );
  }

  /// ================= LOGIC =================

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Berhasil"),
          content: Text("Nama: ${_namaController.text}"),
        ),
      );
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _namaController.clear();
    _umurController.clear();

    setState(() {
      _selectedGender = null;
      _selectedJob = null;
      _selectedWorkType = null;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Form direset")));
  }
}
