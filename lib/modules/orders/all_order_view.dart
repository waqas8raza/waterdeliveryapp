import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/modules/home_view/widgets/app_order_widget.dart';
import 'package:waterdeliveryapp/widgets/profile_app_bar.dart';

class OrderView extends StatefulWidget {
  const OrderView({super.key});

  @override
  State<OrderView> createState() => _OrderViewState();
}

class _OrderViewState extends State<OrderView> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const ProfileAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white, // Background color behind buttons
                  borderRadius: BorderRadius.circular(30), // Rounded background
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 5,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: ToggleButtons(
                    isSelected: [_selectedIndex == 0, _selectedIndex == 1],
                    onPressed: (index) {
                      setState(() {
                        _selectedIndex = index;
                      });
                    },
                    borderRadius: BorderRadius.circular(30),
                    selectedColor: Colors.white,
                    fillColor: AppColors.buttonColor,
                    color: Colors.grey,
                    borderColor:
                        Colors.transparent, // No border between buttons
                    selectedBorderColor:
                        Colors.transparent, // No border on selection
                    constraints: const BoxConstraints(
                      minHeight: 40,
                      minWidth: 150, // Button width
                    ),
                    children: const [
                      Text('In Progress', style: TextStyle(fontSize: 14)),
                      Text('Completed', style: TextStyle(fontSize: 14)),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: _selectedIndex == 0
                  ? const AppOrderWidget(status: 'Pending')
                  : const AppOrderWidget(status: "Completed"),
            ),
          ],
        ),
      ),
    );
  }
}
