import 'package:bank_application/Modules/Home%20Module/Style/my_button_home.dart';
import 'package:bank_application/Modules/Home%20Module/Style/my_text_field_home.dart';
import 'package:bank_application/Modules/Home%20Module/ViewModels/client_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CreateClientScreen extends StatefulWidget {
  const CreateClientScreen({super.key});

  @override
  State<CreateClientScreen> createState() => _CreateClientScreenState();
}

class _CreateClientScreenState extends State<CreateClientScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final productTypeController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    productTypeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ClientViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green.shade400,
        title: const Text(
          "Crear Nuevo Cliente",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Datos del Cliente",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            MyTextFieldHome(
              controller: nameController,
              obscureText: false,
              labelText: "Nombre",
            ),

            MyTextFieldHome(
              controller: emailController,
              obscureText: false,
              labelText: "Email",
            ),

            const SizedBox(height: 20),

            // BOTÓN CREAR CLIENTE
            MyButtonHome(
              onTap: viewModel.isLoading
                  ? null
                  : () async {
                      final success = await viewModel.createClient(
                        nameController.text.trim(),
                        emailController.text.trim(),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(viewModel.message),
                          backgroundColor:
                              success ? Colors.green : Colors.redAccent,
                        ),
                      );
                    },
              text: viewModel.isLoading ? "Procesando..." : "Crear Cliente",
              color: Colors.green.shade400,
            ),

            const Divider(height: 40),

            const Text("Crear Producto",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            MyTextFieldHome(
              controller: productTypeController,
              obscureText: false,
              labelText: "Tipo de Producto",
            ),

            const SizedBox(height: 20),

            // BOTÓN CREAR PRODUCTO
            MyButtonHome(
              onTap: viewModel.isLoading
                  ? null
                  : () async {
                      // IMPORTANTE: Esto debería venir de un cliente creado real
                      // por ahora simulamos porque tu API aún no lo envía.
                      const tempClientId = "temp-id-123";

                      final success = await viewModel.createProductForClient(
                        tempClientId,
                        productTypeController.text.trim(),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(viewModel.message),
                          backgroundColor:
                              success ? Colors.green : Colors.redAccent,
                        ),
                      );
                    },
              text: viewModel.isLoading ? "Procesando..." : "Crear Producto",
              color: Colors.green.shade400,
            ),
          ],
        ),
      ),
    );
  }
}
