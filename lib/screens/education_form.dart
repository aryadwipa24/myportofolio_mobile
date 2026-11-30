import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/models/education.dart';

import 'dart:typed_data';

class EducationForm extends StatefulWidget {
  const EducationForm({super.key});

  @override
  State<EducationForm> createState() => _EducationFormPageState();
}

class _EducationFormPageState extends State<EducationForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _startController = TextEditingController();
  final TextEditingController _endController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  String _educationName = "";
  DateTime? _educationStarted;
  DateTime? _educationEnded;
  String _educationEndedStr = "";
  String _educationStartedStr = "";
  String _category = "pendidikan";
  XFile? _imageFile;
  Uint8List? _imageBytes;
  bool _isSubmitting = false;

  final List<String> _categories = ['pendidikan'];

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final loggedIn = await ensureLoggedIn(context);

    if (!mounted || !loggedIn) return;

    final token = context.read<AuthState>().token;

    if (token == null) return;

    setState(() {
      _isSubmitting = true;
    });

    final newEducation = Education(
      title: _educationName.trim(),
      category: _category,
      start: _educationStartedStr,
      end: _educationEnded == null ? null : _educationEndedStr,
    );

    try {
      await context.read<ApiClient>().createEducation(
        newEducation,
        token: token,
        imageFile: _imageFile,
      );

      if (!mounted) return;

      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Berhasil!'),
          content: const Text('Pendidikan berhasil ditambahkan.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        ),
      );

      if (!mounted) return;
      Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (!mounted) return;

      if (e.statusCode == 401) {
        await context.read<AuthState>().logout();

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Sesi berakhir. Silakan login kembali.'),
          ),
        );

        await ensureLoggedIn(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal menambahkan pendidikan: ${e.statusCode}'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Add Education Form')),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      drawer: const LeftDrawer(),

      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === Education Name ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Nama Riwayat Pendidikan",
                    labelText: "Nama Riwayat Pendidikan",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  onChanged: (String? value) {
                    setState(() {
                      _educationName = value!;
                    });
                  },
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Nama riwayat pendidikan tidak boleh kosong.";
                    }
                    return null;
                  },
                ),
              ),

              // === Education Start Date ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _startController,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: "Tanggal Mulai Pendidikan",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    errorMaxLines: 4,
                  ),
                  onTap: () async {
                    DateTime? dt = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime(2100),
                    );

                    if (dt != null) {
                      setState(() {
                        _educationStarted = dt;
                        _educationStartedStr = dt.toIso8601String().split(
                          'T',
                        )[0];
                        _startController.text = _educationStartedStr;
                      });
                    }
                  },
                  validator: (String? value) {
                    if (_educationStarted == null) {
                      return "Tanggal mulai pendidikan tidak boleh kosong.";
                    }

                    if (_educationStarted!.isAfter(DateTime.now())) {
                      return "Tidak bisa memasukkan tanggal pendidikan di masa depan.";
                    }
                    return null;
                  },
                ),
              ),

              // === Education End Date ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _endController,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: "Tanggal Selesai Pendidikan",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    errorMaxLines: 4,
                    suffix: IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        setState(() {
                          _educationEnded = null;
                          _educationEndedStr = "";
                          _endController.clear();
                        });
                      },
                    ),
                  ),
                  onTap: () async {
                    DateTime? dt = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime(2100),
                    );

                    if (dt != null) {
                      setState(() {
                        _educationEnded = dt;
                        _educationEndedStr = dt.toIso8601String().split('T')[0];
                        _endController.text = _educationEndedStr;
                      });
                    }
                  },
                  validator: (String? value) {
                    if (_educationStarted != null &&
                        _educationEnded != null &&
                        _educationEnded!.isBefore(_educationStarted!)) {
                      return "Tanggal selesai pendidikan tidak bisa mendahului tanggal mulai pendidikan.";
                    }
                    return null;
                  },
                ),
              ),

              // === Education Category ===
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "Kategori Pendidikan",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                  initialValue: _category,
                  items: _categories
                      .map(
                        (category) => DropdownMenuItem(
                          value: category,
                          child: Text(category),
                        ),
                      )
                      .toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _category = newValue!;
                    });
                  },
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Lambang Pendidikan"),
                    if (_imageBytes != null)
                      Image.memory(
                        _imageBytes!,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      )
                    else
                      const Text("Belum memasukkan foto"),

                    ElevatedButton.icon(
                      onPressed: () async {
                        final image = await _picker.pickImage(
                          source: ImageSource.gallery,
                        );
                        if (image == null) return;
                        final bytes = await image.readAsBytes();
                        if (!mounted) return;

                        setState(() {
                          _imageFile = image;
                          _imageBytes = bytes;
                        });
                      },
                      icon: const Icon(Icons.photo_library),
                      label: const Text("Pilih Foto"),
                    ),
                  ],
                ),
              ),

              Align(
                alignment: AlignmentGeometry.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.indigo),
                    ),
                    onPressed: _isSubmitting ? null : _submit,
                    child: const Text(
                      "Save",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
