import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import '../services/graphql_service.dart';

class GraphQLScreen extends StatelessWidget {

  GraphQLScreen({super.key});

  final String query = """
  query {
    Page(page:1, perPage:10){
      media(type:ANIME){
        title{
          romaji
        }
        averageScore
      }
    }
  }
  """;

  @override
  Widget build(BuildContext context) {

    return GraphQLProvider(

      client: GraphQLService.client,

      child: Scaffold(

        appBar: AppBar(
          title: const Text("Anime GraphQL"),
        ),

        body: Query(

          options: QueryOptions(
            document: gql(query),
          ),

          builder: (result,{fetchMore,refetch}){

            if(result.isLoading){
              return const Center(child: CircularProgressIndicator());
            }

            if(result.hasException){
              return const Center(child: Text("Error GraphQL"));
            }

            List animeList = result.data!["Page"]["media"];

            return ListView.builder(

              itemCount: animeList.length,

              itemBuilder: (context,index){

                final anime = animeList[index];

                return ListTile(

                  title: Text(anime["title"]["romaji"]),

                  subtitle: Text(
                    "Score: ${anime["averageScore"] ?? "N/A"}"
                  ),

                );

              },

            );

          },

        ),

      ),

    );

  }

}