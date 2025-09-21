import 'package:components_application/models/user.dart';
import 'package:flutter/material.dart';


class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final List<User> _users = [
    User(
      name: "Juan Pérez",
      email: "juan.perez@example.com",
      address: "Av. Bolívar 123",
      phone: "76543210",
    ),
    User(
      name: "Maríana López",
      email: "mariana.lopez@example.com",
      address: "Calle Sucre 456",
      phone: "71234567",
    ),
    User(
      name: "Luis Gómez",
      email: "luis.gomez@example.com",
      address: "Av. América 789",
      phone: "70123456",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lista de Usuarios")),
      body: ListView.builder(
        itemCount: _users.length,
        itemBuilder: (ctx, index) {
          final user = _users[index];
          return ListTile(
            title: Text(user.name),
            subtitle: Text(user.email),
            onTap: () => _showUserDetails(user),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addUserDialog,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showUserDetails(User user) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(user.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("📧 Email: ${user.email}"),
            Text("🏠 Dirección: ${user.address}"),
            Text("📱 Teléfono: ${user.phone}"),
          ],
        ),
        actions: [
          TextButton(
            child: const Text("Cerrar"),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
        ],
      ),
    );
  }

  void _addUserDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final addressController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Nuevo Usuario"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: nameController, decoration: const InputDecoration(labelText: "Nombre")),
              TextField(controller: emailController, decoration: const InputDecoration(labelText: "Email")),
              TextField(controller: addressController, decoration: const InputDecoration(labelText: "Dirección")),
              TextField(controller: phoneController, decoration: const InputDecoration(labelText: "Teléfono")),
            ],
          ),
        ),
        actions: [
          TextButton(
            child: const Text("Cancelar"),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
          ElevatedButton(
            child: const Text("Guardar"),
            onPressed: () {
              setState(() {
                _users.add(
                  User(
                    name: nameController.text,
                    email: emailController.text,
                    address: addressController.text,
                    phone: phoneController.text,
                  ),
                );
              });
              Navigator.of(ctx).pop();
            },
          ),
        ],
      ),
    );
  }

  
}
