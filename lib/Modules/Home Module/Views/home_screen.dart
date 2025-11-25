import 'package:bank_application/Modules/Home%20Module/Style/my_button_home.dart';
import 'package:bank_application/Modules/Home%20Module/Style/product_card.dart';
import 'package:bank_application/Modules/Home%20Module/ViewModels/bank_operation.dart';
import 'package:bank_application/Modules/Home%20Module/Views/client_form.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<BankOperationsViewModel>(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  "Bienvenido a TuBank!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(
                height: 50,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Column(
                      children: [
                        const Icon(
                          Icons.person_add,
                          color: Colors.white,
                          size: 40,
                        ),
                        MyButtonHome(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const CreateClientScreen(),
                              ),
                            );
                          },
                          text: "Crear Nuevo Cliente",
                          color: Colors.green.shade400,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 30),
                  Column(
                    children: [
                      const Icon(Icons.shopping_bag,
                          color: Colors.white, size: 40),
                      Center(
                        child: MyButtonHome(
                          onTap: () async {
                            // Aquí llamas al loadClientData
                            await viewModel
                                .loadClientData("cliente123"); // ← ID de prueba
                          },
                          text: "Consultar Productos Asociados",
                          color: Colors.blue.shade400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Builder(
                  builder: (_) {
                    // --------------------------
                    // Estado cargando
                    // --------------------------
                    if (viewModel.isLoading) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }

                    if (!viewModel.hasLoadedProducts) {
                      return const Center(
                        child: Text(
                          "Presiona el botón para consultar tus productos.",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      );
                    }

                    if (viewModel.errorMessage.isNotEmpty) {
                      return Center(
                        child: Text(
                          viewModel.errorMessage,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      );
                    }

                    if (viewModel.clientProducts.isEmpty) {
                      return const Center(
                        child: Text(
                          "No hay productos asociados.",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: viewModel.clientProducts.length,
                      itemBuilder: (context, index) {
                        final product = viewModel.clientProducts[index];
                        return ProductCard(product: product);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
