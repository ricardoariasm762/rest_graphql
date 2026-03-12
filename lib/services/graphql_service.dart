import 'package:flutter/foundation.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLService {

  static HttpLink httpLink = HttpLink(
    "https://graphql.anilist.co"
  );

  static ValueNotifier<GraphQLClient> client = ValueNotifier(

    GraphQLClient(
      link: httpLink,
      cache: GraphQLCache(),
    ),

  );

}