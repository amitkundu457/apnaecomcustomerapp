import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../Controller/Customer_Provider/HelpSportProvider/CallSportProvider.dart';
import '../Utils/DefaultColor.dart';

class CustomerHelp_Screen extends StatefulWidget {
  const CustomerHelp_Screen({super.key});

  @override
  State<CustomerHelp_Screen> createState() => _CustomerHelp_ScreenState();
}

class _CustomerHelp_ScreenState extends State<CustomerHelp_Screen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CallSupportProvider>(context, listen: false).fetchCallSupportNumber();
    });
  }


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(

      appBar: AppBar(
        leading: IconButton(color: Colors.white,onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios_new),),
        title: Text(
          "Customer Support",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: DefaultColor.mainColor,
        elevation: 0,
      ),
      body: Consumer<CallSupportProvider>(
        builder: (context, callSupportProvider, child) {
          if (callSupportProvider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
            children: [
              // buildTile("Chat Support", 0, width),
              buildTile("Call Support", 1, width, onTap: _showCallSupportDialog), // ✅ HIGHLIGHT
              // buildTile("FAQs & Policies", 2, width, children: [
              //   buildSubItem("Access delivery", width),
              //   buildSubItem("Cancellation", width),
              //   buildSubItem("Refund", width),
              // ]),
              // buildTile("Submit Compliance", 3, width),
            ],
          );
        },
      ),
    );
  }

  Widget buildTile(String title, int index, double width, {List<Widget>? children, Function? onTap}) {
    final isExpandable = children != null && children.isNotEmpty;

    if (isExpandable) {
      return Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: Colors.grey[400],
          borderRadius: BorderRadius.circular(7),
        ),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(horizontal: width * 0.04),
          title: Text(title, style: TextStyle(fontSize: width * 0.045)),
          trailing: Icon(Icons.expand_more, color: Colors.grey),
          backgroundColor: Colors.grey[200],
          collapsedBackgroundColor: Colors.grey[200],
          childrenPadding: EdgeInsets.zero,
          maintainState: true,
          collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
          children: children!,
        ),
      );
    } else {
      return Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(7),
        ),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: width * 0.04),
          title: Text(title, style: TextStyle(fontSize: width * 0.045)),
          trailing: Icon(Icons.chevron_right, color: Colors.grey),
          onTap: () => onTap?.call(),
        ),
      );
    }
  }

  Widget buildSubItem(String title, double width) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.symmetric(horizontal: width * 0.06, vertical: 12),
      child: Text(title, style: TextStyle(fontSize: width * 0.04)),
    );
  }

  void _showCallSupportDialog() {
    final callSupportProvider = Provider.of<CallSupportProvider>(context, listen: false);
    final number = callSupportProvider.callSupportNumber;

    if (number.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Support number not available at the moment.")),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Call Support"),
        content: Text("Would you like to call $number?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              final Uri launchUri = Uri(scheme: 'tel', path: number);
              if (await canLaunchUrl(launchUri)) {
                await launchUrl(launchUri);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Could not launch dialer")),
                );
              }
            },
            child: Text("Call"),
          ),
        ],
      ),
    );
  }

  void _makePhoneCall(String phoneNumber) async {
    final url = 'tel:$phoneNumber';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not launch phone call.')),
      );
    }
  }
}
