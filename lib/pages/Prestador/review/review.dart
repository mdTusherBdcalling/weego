// Define a Review model class to structure your data
import 'package:flutter/material.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';




class ReviewsWidget extends StatefulWidget {
  final List<Review> reviews; // Pass reviews as input
  ReviewsWidget({required this.reviews});

  @override
  _ReviewsWidgetState createState() => _ReviewsWidgetState();
}

class _ReviewsWidgetState extends State<ReviewsWidget> {
  String selectedTab = "Más recientes";

  List<String> tabs = [
    "Más recientes",
    "Mejor calificados",
    "Con fotos",
    "Pintura reciente"
  ];

  List<Review> filteredReviews = [];

  @override
  void initState() {
    super.initState();
    _filterReviews(); // Initial filter
  }

  void _filterReviews() {
    List<Review> result;

    switch (selectedTab) {
      case "Más recientes":
        // Assuming reviews have a date field, sort by newest
        result = List.from(widget.reviews)
          ..sort((a, b) => b.date.compareTo(a.date));
        break;

      case "Mejor calificados":
        result = widget.reviews.where((r) => r.rating >= 4).toList()
          ..sort((a, b) => b.rating.compareTo(a.rating));
        break;

      case "Pintura reciente":
        result = widget.reviews
            .where((r) =>
                r.category.toLowerCase().contains("pintura")) // filter by category name
            .toList();
        break;

      default:
        result = widget.reviews;
    }

    setState(() {
      filteredReviews = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: tabs.map((tab) => _buildSelectableTab(tab)).toList(),
          ),
        ),
        SizedBox(height: 16),
        filteredReviews.isEmpty
            ? Text("No reviews found", style: TextStyle(fontSize: 16))
            : SizedBox(
                height: 250,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: filteredReviews
                      .map((review) => ReviewCard(review: review))
                      .toList(),
                ),
              ),
      ],
    );
  }

  Widget _buildSelectableTab(String label) {
    final isSelected = selectedTab == label;
    return GestureDetector(
      onTap: () {
        if (selectedTab != label) {
          setState(() {
            selectedTab = label;
          });
          _filterReviews();
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 8),
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.boarderButtonLight,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: AppColors.primary, width: 2),
        ),
        child: commonText(
          label,
          size: 14,
          color:  Colors.black,
        ),
      ),
    );
  }
}








class Review {
  final String name;
  final int rating;
  final String category;
  final String reviewText;
  final DateTime date;


  Review({
    required this.name,
    required this.rating,
    required this.category,
    required this.reviewText,
    required this.date,

  });
}

// Updated ReviewCard to accept Review object
class ReviewCard extends StatelessWidget {
  final Review review;

  ReviewCard({required this.review});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      width: 260,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Card(
          color: Colors.blue.shade50,
          margin: EdgeInsets.symmetric(vertical: 8.0),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.blue[300],
                      child: Icon(Icons.person, color: Colors.black),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          commonText(review.name, size: 16, isBold: true, maxline: 1),
                          Row(
                            children: List.generate(
                              review.rating,
                              (index) => Icon(Icons.star, color: Colors.blue, size: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                commonText(review.category, size: 18, maxline: 1),
                SizedBox(height: 8),
                commonText(review.reviewText, size: 14, maxline: 5),
                SizedBox(height: 8),
     
              ],
            ),
          ),
        ),
      ),
    );
  }
}

