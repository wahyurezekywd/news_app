import 'package:flutter/material.dart';
import 'package:news_app/model/NewsResponse.dart';
import 'package:news_app/screens/webview_screen.dart';
import 'package:news_app/utils/helper.dart';

class DetailScreen extends StatelessWidget {

  final Articles articles;
  const DetailScreen({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {

    final statusBarHeight = MediaQuery.of(context).padding.top;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                width: double.infinity,
                height: screenHeight / 3,
                color: Colors.blue,
                child: Image.network(
                  fit: BoxFit.fill,
                  articles.urlToImage ?? "",
                  errorBuilder: (context, error, stacktrace){
                    return Icon(Icons.image_not_supported);
                  },
                  loadingBuilder: (context, child, progress){
                    if (progress == null) return child;
                    return Center(child: CircularProgressIndicator());
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: statusBarHeight, left: 16),
                child: CircleAvatar(
                  child: IconButton(
                      onPressed: (){
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.arrow_back)
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Text(
                  articles.title ?? "No title",
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.bold
                  ),
                ),
                Text("${articles.source?.name} - ${Helper.formatDate(articles.publishedAt ?? "", 'd MMM y')}"),
                Text(
                  articles.content ?? "No content",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => WebviewScreen(url: articles.url ?? "https://idn.id"))
                    );
                  },
                  child: Text(
                    "Baca selengkapnya disini",
                    style: TextStyle(
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.blue,
                      fontStyle: FontStyle.italic,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );

  }
}
