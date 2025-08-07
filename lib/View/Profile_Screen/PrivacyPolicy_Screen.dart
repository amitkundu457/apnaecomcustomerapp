import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';
import '../../Controller/ProfileProvider/PrivacyPolicyProvider.dart';
import '../Utils/DefaultColor.dart';

class Privacypolicy_Screen extends StatefulWidget {
  const Privacypolicy_Screen({Key? key}) : super(key: key);

  @override
  State<Privacypolicy_Screen> createState() => _Privacypolicy_ScreenState();
}

class _Privacypolicy_ScreenState extends State<Privacypolicy_Screen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      Provider.of<PrivacypolicyProvider>(context, listen: false).fetchTermsContent();
    });
  }

  List<Widget> _buildFormattedContent(String content) {
    final List<Widget> widgets = [];
    final lines = content.split('\n');

    for (var line in lines) {
      line = line.trim();
      if (line.isEmpty) continue;

      bool isHeader = RegExp(r'^[A-Z][a-zA-Z\s,&()]*$').hasMatch(line) &&
          line.length < 80 &&
          !line.contains('.');

      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            line,
            style: TextStyle(
              fontSize: isHeader ? 18 : 15,
              fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
              color: isHeader ? Colors.black : Colors.black87,
              height: 1.5,
            ),
          ),
        ),
      );
    }

    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios_new)),
        title: const Text('privacy policy'),
        backgroundColor: DefaultColor.mainColor,
        foregroundColor: Colors.white,
      ),
      body: Consumer<PrivacypolicyProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (provider.privacypolicy == null) {
            return const Center(child: Text("Failed to load content"));
          } else {
            return SingleChildScrollView(
              padding: const EdgeInsets.only(left:7,right:7),
              child: Html(
                data: provider.privacypolicy!,
                style: {
                  "body": Style(
                    fontSize: FontSize.medium,
                    margin: Margins.zero,        // ✅ remove default body margin
                    padding: HtmlPaddings.zero,  // ✅ remove default body padding
                  ),
                  "p": Style(
                    margin: Margins.zero,        // ✅ remove default <p> tag margin
                    padding: HtmlPaddings.zero,
                    fontSize: FontSize(15),
                  ),
                  "div": Style(
                    margin: Margins.zero,
                    padding: HtmlPaddings.zero,
                  ),
                },
              ),
            );
          }
        },
      ),
    );
  }
}
