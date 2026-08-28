import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'dart:io';

import 'package:home_screen_ui/components/categories_tile.dart';
import 'package:home_screen_ui/components/product_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  File? profileImage;

  Future<void> pickImage() async {
    try {
      final ImagePicker picker = ImagePicker();

      final XFile? image = await picker.pickImage(source: ImageSource.gallery);

      if (image == null) {
        return;
      }

      setState(() {
        profileImage = File(image.path);
      });
    } catch (e) {
      debugPrint("Image Picker Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
            child: Column(
              children: [
                // ================= TOP SECTION =================

                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        pickImage();
                      },
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                          image: profileImage != null
                              ? DecorationImage(
                                  image: FileImage(profileImage!),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child: profileImage == null
                            ? const Icon(Icons.person, color: Colors.white)
                            : null,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Good Morning',
                          style: TextStyle(color: Colors.grey),
                        ),
                        const Text(
                          'HELLO ABUBAKAR !',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: Colors.black12),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.notifications_none_outlined),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: Colors.black12),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.shopping_bag_outlined),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // ================= SEARCH BAR =================
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: TextFormField(
                    decoration: const InputDecoration(
                      prefixIcon: Icon(
                        Icons.search_outlined,
                        color: Colors.grey,
                      ),
                      hintText: "Search for your medicine",
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // ================= OFFER BANNER =================
                Container(
                  height: 170,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 64, 186, 202),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.only(left: 7, right: 7),
                          decoration: BoxDecoration(
                            color: Colors.deepOrange,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'Up to 30% Off',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),

                        Row(
                          children: [
                            const Text(
                              'Get the Care and\n'
                              'products you need\n'
                              'all in one',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                              ),
                            ),

                            const Spacer(),

                            Image.asset(
                              "lib/images/donut1.png",
                              height: 70,
                              width: 150,
                            ),
                          ],
                        ),

                        const Spacer(),

                        Container(
                          padding: const EdgeInsets.all(5),
                          width: 100,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'Shop Now ->',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                // ================= CATEGORIES TITLE =================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Categories',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'See All',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                // ================= CATEGORIES =================
                SizedBox(
                  height: 115,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: const [
                      CategoriesTile(
                        imageUrl: 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=500',
                        name: 'Medicines',
                      ),

                      SizedBox(width: 10),

                      CategoriesTile(
                        imageUrl: 'https://images.unsplash.com/photo-1550572017-edd951b55104?w=500',
                        name: 'Vitamins',
                      ),

                      SizedBox(width: 10),

                      CategoriesTile(
                        imageUrl: 'https://images.unsplash.com/photo-1603398938378-e54eab446dde?w=500',
                        name: 'Healthcare',
                      ),

                      SizedBox(width: 10),

                      CategoriesTile(
                        imageUrl: 'https://images.unsplash.com/photo-1580281658628-5e6a1b1b8f1d?w=500',
                        name: 'First Aid',
                      ),

                      SizedBox(width: 10),

                      CategoriesTile(
                        imageUrl: 'https://images.unsplash.com/photo-1559757175-0eb30cd8c063?w=500',
                        name: 'Personal Care',
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10),

                // ================= POPULAR PRODUCTS =================
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Text(
                      'Popular Products',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 5),

                // ================= PRODUCTS GRID =================
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.70,
                  children: const [
                    ProductTile(
                      imageUrl: 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=600',
                      name: 'Paracetamol Tablets',
                      price: 'Rs. 250',
                    ),

                    ProductTile(
                      imageUrl: 'https://images.unsplash.com/photo-1550572017-edd951b55104?w=600',
                      name: 'Vitamin C Tablets',
                      price: 'Rs. 450',
                    ),

                    ProductTile(
                      imageUrl: 'https://images.unsplash.com/photo-1603398938378-e54eab446dde?w=600',
                      name: 'Multivitamin Capsules',
                      price: 'Rs. 650',
                    ),

                    ProductTile(
                      imageUrl: 'https://images.unsplash.com/photo-1580281658628-5e6a1b1b8f1d?w=600',
                      name: 'First Aid Kit',
                      price: 'Rs. 1,200',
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
}
