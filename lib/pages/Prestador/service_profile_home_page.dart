import 'package:flutter/material.dart';
import 'package:get/get.dart'; // For .tr extension on strings
import 'package:weego/pages/Prestador/review/review.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class ServiceProfileHomePage extends StatefulWidget {
  const ServiceProfileHomePage({super.key});

  @override
  State<ServiceProfileHomePage> createState() => _ServiceProfileHomePageState();
}

class _ServiceProfileHomePageState extends State<ServiceProfileHomePage> {
  final String userName = "Joaquín"; // Could be dynamic
  final Color cardColor = AppColors.black;
  final Color greetingColor = AppColors.primary;

  final List<String> imageUrls = List.filled(
    8,
    'https://cdn.pixabay.com/photo/2018/06/02/16/35/korea-3448689_640.jpg',
  );

  String selectedTab = "Most recent";

 String selectedMainService = 'Home and Maintenance';
  String selectedSubService = 'Residential Painting';

  // Example data map
  final Map<String, List<String>> subServices = {
    'Home and Maintenance': [
      'Residential Painting',
      'Plumbing',
      'Electrical Installations',
      'Minor Repairs'
    ],
    'Cleaning and Disinfection': [
      'House Cleaning',
      'Office Cleaning',
      'Deep Cleaning'
    ]
  };


final Map<String, Map<String, dynamic>> serviceDetails = {
  'Residential Painting': {
    'price': '\$250 - 600 MXN',
    'description': 'Professional indoor and outdoor painting with premium materials. Guaranteed clean and precise work.',
    'images': [
      'https://images.unsplash.com/photo-1586788044398-f1d76e5a3c56',
      'https://images.unsplash.com/photo-1503387762-592deb58ef4e',
      'https://images.unsplash.com/photo-1600573472592-7c6d4a8e9cc2'
    ],
    'reviews': [
      Review(
        name: "Ana Martínez",
        rating: 5,
        category: "Residential Painting",
        reviewText: "Excellent finish and very punctual. My living room looks brand new!",
        date: DateTime(2025, 8, 1),
      ),
      Review(
        name: "Luis Torres",
        rating: 4,
        category: "Residential Painting",
        reviewText: "Great quality work but took one extra day to finish.",
        date: DateTime(2025, 7, 20),
      ),
    ],
  },
  'Plumbing': {
    'price': '\$300 - 800 MXN',
    'description': 'Reliable plumbing repairs and installations with quick response time.',
    'images': [
      'https://images.unsplash.com/photo-1620891549027-45c527a0a990',
      'https://images.unsplash.com/photo-1581578731548-c64695cc6955',
    ],
    'reviews': [
      Review(
        name: "María López",
        rating: 5,
        category: "Plumbing",
        reviewText: "Fixed my sink leak in less than an hour. Very friendly and professional.",
        date: DateTime(2025, 7, 10),
      ),
    ],
  },
  'Electrical Installations': {
    'price': '\$400 - 1000 MXN',
    'description': 'Certified electrician for safe wiring, lighting, and appliance installation.',
    'images': [
      'https://images.unsplash.com/photo-1581093588401-5d5c3138d3d1',
      'https://images.unsplash.com/photo-1506629082955-511b1aa562c8',
    ],
    'reviews': [
      Review(
        name: "Carlos Fernández",
        rating: 5,
        category: "Electrical Installations",
        reviewText: "Installed new kitchen lights perfectly. Very safe and neat job.",
        date: DateTime(2025, 6, 28),
      ),
    ],
  },
  'Minor Repairs': {
    'price': '\$150 - 500 MXN',
    'description': 'Quick fixes for shelves, doors, curtains, and general home maintenance.',
    'images': [
      'https://images.unsplash.com/photo-1581091870622-3d1f0568d1d5',
      'https://images.unsplash.com/photo-1556911073-52527ac437f5',
    ],
    'reviews': [
      Review(
        name: "Sofía Rojas",
        rating: 5,
        category: "Minor Repairs",
        reviewText: "Hung my curtains and fixed my closet door. Looks perfect!",
        date: DateTime(2025, 5, 12),
      ),
    ],
  },
};



final Map<String, Widget> serviceIcons = {
  'Home and Maintenance': Icon(Icons.home, size: 40, color: Colors.black),
  'Cleaning and Disinfection': Icon(Icons.cleaning_services, size: 40, color: Colors.black),
};




  @override
  Widget build(BuildContext context) {


    final details = serviceDetails[selectedSubService];


    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.black,
        leading: Icon(
          Icons.arrow_back_ios_new,
          color: AppColors.primary,
        ),
        actions: [
          Icon(
            Icons.edit,
            color: AppColors.primary,
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with avatar and greeting
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Row(
                  children: [
                    const SizedBox(width: 16),
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.transparent,
                      backgroundImage: NetworkImage(
                        "https://tse3.mm.bing.net/th/id/OIP.kN8tEO6_wPf1PMEofLrdTgHaGh?cb=thfvnext&rs=1&pid=ImgDetMain&o=7&rm=3",
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: commonText(
                        '${"Hello".tr} $userName!',
                        size: 24,
                        color: greetingColor,
                        isBold: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),

      
            // Padding(
            //   padding: const EdgeInsets.all(16.0),
            //   child: SingleChildScrollView(
            //     scrollDirection: Axis.horizontal,
            //     child: Row(
            //       children: [
            //         _buildServiceOption(Icons.home, 'Home and Maintenance'.tr),
            //         const SizedBox(width: 16),
            //         _buildServiceOption(
            //           Icons.cleaning_services,
            //           'Cleaning and Disinfection'.tr,
            //         ),
            //         const SizedBox(width: 16),
            //         _buildAddServiceButton(),
            //       ],
            //     ),
            //   ),
            // ),
            // Divider(color: AppColors.black, height: 8),
            // Padding(
            //   padding: const EdgeInsets.symmetric(vertical: 4.0),
            //   child: SingleChildScrollView(
            //     scrollDirection: Axis.horizontal,
            //     child: Row(
            //       children: [
            //         commonText('Residential Painting'.tr),
            //         const SizedBox(width: 24),
            //         commonText('Plumbing'.tr),
            //         const SizedBox(width: 24),
            //         commonText('Electrical Installations'.tr),
            //         const SizedBox(width: 24),
            //         commonText('Minor Repairs'.tr),
            //       ],
            //     ),
            //   ),
            // ),
/// MAIN SERVICE TABS
Padding(
  padding: const EdgeInsets.only(top: 16.0,left: 16,right: 16,bottom: 1),
  child: Center(
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ...subServices.keys.map((service) {
            final bool isSelected = selectedMainService == service; // define here
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedMainService = service;
                  selectedSubService = subServices[service]!.first;
                });
              },
              child: Container(
                margin: const EdgeInsets.only(right: 16),
                child: _buildServiceOption(
                  serviceIcons[service]!, // safe fallback
                  service.tr,
                  isSelected: isSelected,
                ),
              ),
            );
          }).toList(),
          GestureDetector(
            onTap: () {
              // TODO: Handle Add Service
            },
            child: _buildAddServiceButton(),
          ),
        ],
      ),
    ),
  ),
),

Divider(color: AppColors.black, height: 0),

/// SUB SERVICE TABS
SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Row(
    children: subServices[selectedMainService]!.map((sub) {
      final isSelected = selectedSubService == sub;
      return GestureDetector(
        onTap: () {
          setState(() {
            selectedSubService = sub;
          });
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 100,
              height: 50,
              
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              decoration: BoxDecoration(
              
                borderRadius: BorderRadius.circular(6),
              ),
              child: Center(
                child: commonText(
                  sub.tr,
                  maxline: 2,
                  color:  AppColors.black,
                  textAlign: TextAlign.center
                ),
              ),
            ),
              SizedBox(height: 8,),
        if(isSelected)Container(height: 2,width: 100,color:Colors.black,)
   
          ],
        ),
      );
    }).toList(),
  ),
),



          
            Divider(color: AppColors.black,height: 0,),

            SizedBox(height: 8,),
           
              if (details != null) Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [


            Row(
              children: [
                Expanded(
                  flex: 4,
                  child: commonText(
                    'Hang pictures, assemble furniture, fix shelves, install curtains, adjust doors',
                    size: 14,
                  ),
                ),
                commonText(
                  '\$250-600 MXN\n${"per event".tr}',
                  size: 14,
                  textAlign: TextAlign.right,
                ),
              ],
            ),
SizedBox(height: 16,),
            StaggeredGrid.count(
              crossAxisCount: 6,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              children: List.generate(imageUrls.length, (index) {
                if (index == 0) {
                  return StaggeredGridTile.count(
                    crossAxisCellCount: 4,
                    mainAxisCellCount: 4,
                    child: CommonImage(
                      imagePath: imageUrls[index],
                      fit: BoxFit.cover,
                    ),
                  );
                }
                if (index == 1) {
                  return StaggeredGridTile.count(
                    crossAxisCellCount: 2,
                    mainAxisCellCount: 1,
                    child: CommonImage(
                      imagePath: imageUrls[index],
                      fit: BoxFit.cover,
                    ),
                  );
                }
                return StaggeredGridTile.count(
                  crossAxisCellCount: 1,
                  mainAxisCellCount: 1,
                  child: CommonImage(
                    imagePath: imageUrls[index],
                    fit: BoxFit.cover,
                  ),
                );
              }),
            ),

            const SizedBox(height: 8),

                  commonText("About me".tr, size: 16),
                  commonText(
                    "I am responsible, punctual, and committed to my work. My priority is to provide a safe, clean, and quality service. I have my own tools and verifiable references.",
                    maxline: 5,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            commonText("Experience: 10 years", maxline: 1),
                            commonText("Languages: Spanish", maxline: 1),
                            commonText("Own tools: Yes", maxline: 1),
                            commonText("Courses and/or certifications: Yes", maxline: 1),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            commonText("Availability:", size: 14),
                            commonText("Monday to Saturday 8:00 - 20:00", size: 12),
                           
                            commonText("Service area:", size: 14),
                            commonText("Benito Juárez Borough", size: 12),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Divider(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      commonText(
                        'Analysis',
                        size: 18,
                        textAlign: TextAlign.center,
                      ),
                      Row(
                        children: [
                          const Icon(Icons.visibility, size: 16),
                          commonText(
                            ' Only for you',
                            size: 14,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          commonTextWithIcon(
                            text: '75 ${"Service completed".tr}',
                            icon: Icons.group_sharp,
                            textSize: 12,
                            textColor: Colors.black,
                          ),
                          commonTextWithIcon(
                            text: '33 ${"Reviews".tr}',
                            icon: Icons.edit_sharp,
                            textSize: 12,
                            textColor: Colors.black,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          commonTextWithIcon(
                            text: '7 ${"Search appearances".tr}',
                            icon: Icons.search,
                            textSize: 12,
                            textColor: Colors.black,
                          ),
                          commonTextWithIcon(
                            text: '4.8 (75 services completed)',
                            icon: Icons.star_border_rounded,
                            textSize: 12,
                            textColor: Colors.black,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                  Divider(),

commonText("Reviews".tr,size: 16),
SizedBox(height: 6,),

                  ReviewsWidget(
                    reviews: [
  Review(
    name: "Cliente 1",
    rating: 5,
    category: "Reparaciones menores",
    reviewText: "Excelente servicio. Arregló todo rápido y bien.",
    date: DateTime(2025, 8, 1),

  ),
  Review(
    name: "Cliente 2",
    rating: 4,
    category: "Pintura reciente",
    reviewText: "Muy buen trabajo, aunque algo lento.",
    date: DateTime(2025, 7, 15),

  ),
  // Add more reviews...
],
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    height: 40,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: commonButton(
                              'Edit service'.tr,
                              onTap: () {
                                // TODO: Save changes
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: commonButton(
                              'Deactivate'.tr,
                              onTap: () {
                                Navigator.pop(context);
                              },
                              color: AppColors.black,
                              textColor: AppColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
         
         
          ],
        ),
      ),
    );
  }

  Widget _buildServiceOption(Widget icon, String label,{required bool isSelected}) {
    return SizedBox(
      width: 100,
      child: Column(
        children: [
          icon,
          const SizedBox(height: 8),
          commonText(
            label,
            size: 14,
            color: Colors.black,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8,),
          if(isSelected)Container(height: 2,width: 100,color:Colors.black,)
        ],
      ),
    );
  }

  Widget commonTextWithIcon({
    required String text,
    required IconData icon,
    required double textSize,
    required Color textColor,
    bool isBold = false,
    MainAxisAlignment alignment = MainAxisAlignment.start,
  }) {
    return Expanded(
      child: Row(
        mainAxisAlignment: alignment,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 5),
          Flexible(
            child: commonText(
              text,
              size: textSize,
              color: textColor,
              isBold: isBold,
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddServiceButton() {
    return InkWell(
      onTap: () {
        // Add service functionality here
      },
      child: Column(
        children: [
          const Icon(Icons.add_circle, size: 40, color: Colors.black),
          const SizedBox(height: 8),
          commonText(
            'Add service'.tr,
            size: 14,
            color: Colors.black,
          ),
        ],
      ),
    );
  }
}



