import 'package:flutter/material.dart';
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Order',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      debugShowCheckedModeBanner: false,
      home: OrderPage(),
    );
  }
}

// Order class
class Order {
  String item;
  String itemName;
  double price;
  String currency;
  int quantity;

  Order({
    required this.item,
    required this.itemName,
    required this.price,
    required this.currency,
    required this.quantity,
  });

  // Factory constructor to create Order from JSON
  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      item: json['Item'],
      itemName: json['ItemName'],
      price: json['Price'].toDouble(),
      currency: json['Currency'],
      quantity: json['Quantity'],
    );
  }

  // Convert Order to JSON
  Map<String, dynamic> toJson() {
    return {
      'Item': item,
      'ItemName': itemName,
      'Price': price,
      'Currency': currency,
      'Quantity': quantity,
    };
  }
}

class OrderPage extends StatefulWidget {
  @override
  _OrderPageState createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  List<Order> orders = [];
  List<Order> filteredOrders = [];

  // Controllers for form inputs
  final TextEditingController itemController = TextEditingController();
  final TextEditingController itemNameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController currencyController = TextEditingController(text: 'USD');
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadOrders();
  }

  // Load orders from JSON string
  void loadOrders() {
    String jsonString = '[{"Item": "A1000","ItemName": "Iphone 15","Price": 1200,"Currency": "USD","Quantity":1},{"Item": "A1001","ItemName": "Iphone 16","Price": 1500,"Currency": "USD","Quantity":1}]';

    List<dynamic> jsonList = json.decode(jsonString);
    setState(() {
      orders = jsonList.map((json) => Order.fromJson(json)).toList();
      filteredOrders = List.from(orders);
    });
  }

  // Add new order
  void addOrder() {
    if (itemController.text.isEmpty ||
        itemNameController.text.isEmpty ||
        priceController.text.isEmpty ||
        quantityController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill all fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Order newOrder = Order(
      item: itemController.text,
      itemName: itemNameController.text,
      price: double.parse(priceController.text),
      currency: currencyController.text,
      quantity: int.parse(quantityController.text),
    );

    setState(() {
      orders.add(newOrder);
      filteredOrders = List.from(orders);
    });

    // Clear form
    itemController.clear();
    itemNameController.clear();
    priceController.clear();
    quantityController.clear();
    currencyController.text = 'USD';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order added successfully!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  // Search orders by ItemName
  void searchOrders(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredOrders = List.from(orders);
      } else {
        filteredOrders = orders
            .where((order) =>
                order.itemName.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  // Delete order
  void deleteOrder(int index) {
    setState(() {
      Order orderToRemove = filteredOrders[index];
      orders.remove(orderToRemove);
      filteredOrders.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order deleted successfully!'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Order', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Add Order Form
            Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Item', style: TextStyle(fontWeight: FontWeight.w500)),
                              SizedBox(height: 8),
                              TextField(
                                controller: itemController,
                                decoration: InputDecoration(
                                  hintText: 'Item',
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Item Name', style: TextStyle(fontWeight: FontWeight.w500)),
                              SizedBox(height: 8),
                              TextField(
                                controller: itemNameController,
                                decoration: InputDecoration(
                                  hintText: 'Item Name',
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Price', style: TextStyle(fontWeight: FontWeight.w500)),
                              SizedBox(height: 8),
                              TextField(
                                controller: priceController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: 'Price',
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Quantity', style: TextStyle(fontWeight: FontWeight.w500)),
                              SizedBox(height: 8),
                              TextField(
                                controller: quantityController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: 'Quantity',
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Currency', style: TextStyle(fontWeight: FontWeight.w500)),
                              SizedBox(height: 8),
                              TextField(
                                controller: currencyController,
                                decoration: InputDecoration(
                                  hintText: 'USD',
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: addOrder,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrange,
                          padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                        ),
                        child: Text('Add Item to Cart', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),

            // Search Bar
            TextField(
              controller: searchController,
              onChanged: searchOrders,
              decoration: InputDecoration(
                labelText: 'Search by Item Name',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            SizedBox(height: 24),

            // Orders Table
            Card(
              elevation: 4,
              child: Column(
                children: [
                  Container(
                    color: Colors.deepOrange,
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    child: Row(
                      children: [
                        Expanded(flex: 1, child: Text('Id', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        Expanded(flex: 2, child: Text('Item', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        Expanded(flex: 2, child: Text('Item Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        Expanded(flex: 1, child: Text('Quantity', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        Expanded(flex: 1, child: Text('Price', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        Expanded(flex: 1, child: Text('Currency', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        Expanded(flex: 1, child: Text('', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                      ],
                    ),
                  ),
                  filteredOrders.isEmpty
                      ? Padding(
                          padding: EdgeInsets.all(32),
                          child: Text(
                            'No orders found',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: filteredOrders.length,
                          itemBuilder: (context, index) {
                            Order order = filteredOrders[index];
                            return Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: Colors.grey[300]!),
                                ),
                              ),
                              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                              child: Row(
                                children: [
                                  Expanded(flex: 1, child: Text('${index + 1}')),
                                  Expanded(flex: 2, child: Text(order.item)),
                                  Expanded(flex: 2, child: Text(order.itemName)),
                                  Expanded(flex: 1, child: Text('${order.quantity}')),
                                  Expanded(flex: 1, child: Text('${order.price.toStringAsFixed(0)}')),
                                  Expanded(flex: 1, child: Text(order.currency)),
                                  Expanded(
                                    flex: 1,
                                    child: IconButton(
                                      icon: Icon(Icons.delete, color: Colors.blue[300]),
                                      onPressed: () => deleteOrder(index),
                                      tooltip: 'Delete order',
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    itemController.dispose();
    itemNameController.dispose();
    priceController.dispose();
    quantityController.dispose();
    currencyController.dispose();
    searchController.dispose();
    super.dispose();
  }
}
