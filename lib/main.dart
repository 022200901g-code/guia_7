import 'package:flutter/material.dart';
import 'services/api_service.dart';
import 'user_details.dart'; // Nueva pantalla para mostrar detalles

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Consumo API - Usuarios',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> usuarios = [];
  List<dynamic> usuariosFiltrados = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarUsuarios();
  }

  Future<void> _cargarUsuarios() async {
    try {
      final data = await ApiService.fetchUsuarios();
      setState(() {
        usuarios = data;
        usuariosFiltrados = data;
        cargando = false;
      });
    } catch (e) {
      print('❌ Error: $e');
    }
  }

  void _filtrarUsuarios(String texto) {
    setState(() {
      usuariosFiltrados = usuarios.where((user) {
        final nombre = user['name'].toString().toLowerCase();
        return nombre.contains(texto.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Usuarios')),
      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    decoration: const InputDecoration(
                      labelText: 'Filtrar por nombre',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: _filtrarUsuarios,
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: usuariosFiltrados.length,
                    itemBuilder: (context, index) {
                      final user = usuariosFiltrados[index];
                      return ListTile(
                        leading: CircleAvatar(child: Text(user['name'][0])),
                        title: Text(user['name']),
                        subtitle: Text(user['email']),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => UserDetailsPage(user: user),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
