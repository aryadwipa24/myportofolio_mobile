import "package:flutter/material.dart";
import 'package:myportofolio_mobile/screens/menu.dart';
import 'package:myportofolio_mobile/screens/project_form.dart';
import 'package:myportofolio_mobile/screens/education_form.dart';
import 'package:myportofolio_mobile/screens/project_list_screen.dart';
import 'package:myportofolio_mobile/screens/education_list_screen.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';

class ItemCard extends StatelessWidget {
  final ItemHomepage item;

  const ItemCard(this.item, {super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      // Menggunakan warna sekunder dari skema tema aplikasi.
      color: item.color,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        // Aksi ketika kartu ditekan oleh pengguna.
        onTap: () async {
          // Menampilkan SnackBar dengan pesan interaktif.
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text("Kamu telah menekan tombol ${item.name}!"),
              ),
            );

          if (item.name == "Tambah Proyek") {
            final loggedIn = await ensureLoggedIn(context);
            if (!context.mounted) return;

            if (loggedIn) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProjectForm()),
              );
            }
          }

          if (item.name == "Lihat Proyek") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProjectListScreen()),
            );
          }

          if (item.name == "Tambah Educations") {
            final loggedIn = await ensureLoggedIn(context);
            if (!context.mounted) return;

            if (loggedIn) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EducationForm()),
              );
            }
          }

          if (item.name == "Lihat Educations") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => EducationListScreen()),
            );
          }

          if (item.name == "Login") {
            await ensureLoggedIn(context);
          }

          if (item.name == "Logout") {
            await context.read<AuthState>().logout();

            if (!context.mounted) return;

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Logout berhasil')),
            );
          }
        },
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, color: Colors.white, size: 30.0),
                const Padding(padding: EdgeInsets.all(3)),
                Text(
                  item.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
