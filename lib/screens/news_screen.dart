import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/model/NewsResponse.dart';
import 'package:news_app/screens/detail_screen.dart';

import '../utils/helper.dart';

class NewsScreen extends StatefulWidget {
  final String category;
  const NewsScreen({super.key, required this.category});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late Future<List<Articles>?> futureListArticle;

  @override
  void initState() {
    super.initState();
    futureListArticle = getNews();
  }

  Future<List<Articles>?> getNews() async {
    final baseUrl = "https://newsapi.org/v2/";
    final endpoint = "top-headlines";
    final category = "sports";
    final apiKey = "ecf46e2ce45349c8b231619110fced02";
    final url = "$baseUrl$endpoint?category=$category&apiKey=$apiKey";

    try {
      final response = await http.get(Uri.parse(url));
      final json = NewsResponse.fromJson(jsonDecode(response.body));

      if (response.statusCode == 200) {
        return json.articles;
      } else {
        throw json.message ?? "Error";
      }
    } catch (exc) {
      throw exc.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: FutureBuilder(
        future: futureListArticle,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(snapshot.error.toString()),
                  FilledButton(
                    onPressed: () {
                      setState(() {
                        futureListArticle = getNews();
                      });
                    },
                    child: Text("Refresh"),
                  ),
                ],
              ),
            );
          } else if (snapshot.hasData) {
            final listArticle = snapshot.data;
            if (listArticle == null || listArticle.isEmpty) {
              return Center(child: Text("Tidak ada data"));
            } else {
              return ListView.builder(
                itemCount: listArticle.length,
                itemBuilder: (context, index) {
                  final article = listArticle[index];
                  return cardNews(article);
                },
              );
            }
          }
          return SizedBox();
        },
      ),
    );
  }

  Widget cardNews(Articles article) {
    return GestureDetector(
      onTap: (){
        Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailScreen(articles: article))
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
                child: Container(
                  color: Colors.blueAccent,
                  width: 128,
                  child: Image.network(
                    fit: BoxFit.cover,
                    article.urlToImage ?? "",
                    errorBuilder: (context, error, stacktrace) {
                      return Icon(Icons.image_not_supported);
                    },
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Center(child: CircularProgressIndicator());
                    },
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    spacing: 8,
                    children: [
                      Text(
                        article.title ?? "No Title",
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(article.source?.name ?? "No Source"),
                          ),
                          Text(
                            Helper.formatDate(
                              article.publishedAt ?? "",
                              "d MMM y",
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
