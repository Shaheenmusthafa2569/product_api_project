import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:product_api_project/product_model.dart';
import 'package:product_api_project/product_service.dart';

class MyproductScreen extends StatefulWidget {
  const MyproductScreen({super.key});

  @override
  State<MyproductScreen> createState() => _MyproductScreenState();
}

class _MyproductScreenState extends State<MyproductScreen> {
  List<ProductModel> productList = []; // Cleaned up naming consistency
  bool isLoading = true;

  final ApiService api = ApiService();

  Future<void> fetchProducts() async {
    try {
      final fetchedProducts = await api.getProducts();
      setState(() {
        productList = fetchedProducts;
        isLoading = false;
      });
    } catch (e) {
      print(e);
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Changed to false to prevent the list items from sliding awkwardly under the transparent app bar
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(
          255,
          255,
          207,
          252,
        ).withOpacity(0.7),
        elevation: 0,
        scrolledUnderElevation:
            0, // Prevents Flutter from adding an automatic gray shadow when scrolling
        centerTitle: true,

        // The magic for the "Glassmorphism" blurred background effect
        flexibleSpace: ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(color: Colors.transparent),
          ),
        ),

        // Left Side: Subtle context icon
        leading: IconButton(
          icon: const Icon(
            Icons.grid_view_rounded,
            color: Color.fromARGB(255, 140, 30, 120),
            size: 22,
          ),
          onPressed: () {},
        ),

        // Center: Clean, high-end typography
        title: Text(
          "LuxePink",
          style: TextStyle(
            fontFamily:
                'Playfair Display', // If you use a custom font, otherwise standard look works great too
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
            fontSize: 24,
            color: const Color.fromARGB(255, 140, 30, 120),
            letterSpacing: 1.5,
          ),
        ),

        // Right Side: Functional shopping/notification buttons to look like a real app
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.shopping_bag_outlined,
                  color: Color.fromARGB(255, 140, 30, 120),
                  size: 24,
                ),
                onPressed: () {},
              ),
              // Tiny indicator dot showing there's something in the cart
              Positioned(
                right: 12,
                top: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(
                      255,
                      13,
                      166,
                      21,
                    ), // Matching your green discount badge color
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 4),
        ],
      ),
      backgroundColor: const Color.fromARGB(255, 255, 207, 252),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: Color.fromARGB(255, 207, 68, 184),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              itemCount: productList.length,
              itemBuilder: (context, index) {
                final currentProduct = productList[index];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color.fromARGB(
                            255,
                            207,
                            68,
                            184,
                          ).withOpacity(0.12),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),  
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image Container with Subtle Background tint
                        Container(
                          height: 220,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(
                              255,
                              242,
                              170,
                              237,
                            ).withOpacity(0.2),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                            child: Image.network(
                              currentProduct.thumbnail,
                              fit: BoxFit
                                  .cover, // Changed to cover for a premium edge-to-edge look
                              errorBuilder: (context, error, stackTrace) =>
                                  const Center(
                                    child: Icon(
                                      Icons.broken_image,
                                      size: 40,
                                      color: Colors.grey,
                                    ),
                                  ),
                            ),
                          ),
                        ),

                        // Text & Details Section
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Category Tag
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    255,
                                    242,
                                    170,
                                    237,
                                  ).withOpacity(0.4),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  currentProduct.category.toUpperCase(),
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Color.fromARGB(255, 130, 30, 110),
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),

                              // Title
                              Text(
                                currentProduct.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                  height: 1.2,
                                ),
                              ),
                              const SizedBox(height: 6),

                              // Description
                              Text(
                                currentProduct.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade600,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 14),

                              // Divider to isolate pricing clean layout
                              Divider(color: Colors.grey.shade100, height: 1),
                              const SizedBox(height: 12),

                              // Price & Discount row
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.baseline,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      const Text(
                                        "\$",
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Color.fromARGB(
                                            255,
                                            207,
                                            68,
                                            184,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        currentProduct.price.toString(),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 22,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),

                                  // Styled Badge for Discount
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color.fromARGB(
                                        255,
                                        220,
                                        247,
                                        222,
                                      ),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      "${currentProduct.discountPercentage.toString()}% OFF",
                                      style: const TextStyle(
                                        color: Color.fromARGB(255, 13, 136, 21),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
