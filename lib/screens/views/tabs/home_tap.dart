import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:movies_app/common/gen/assets.gen.dart';
import 'package:movies_app/network/network_services.dart';
import 'package:movies_app/screens/views/details_screen/details_screen.dart';
import 'package:movies_app/screens/widgets/cardItem.dart';

import 'package:movies_app/models/List_movies.dart';

class HomeTap extends StatefulWidget {
  const HomeTap({super.key});

  @override
  State<HomeTap> createState() => _HomeTapState();
}

class _HomeTapState extends State<HomeTap> {
  int currentIndex = 0;
  late Future<ListMovies?> moviesFuture;
  PageController pageController = PageController(viewportFraction: .70);

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    moviesFuture = NetworkServices.getListMovies("3D");
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return FutureBuilder<ListMovies?>(
      future: moviesFuture,
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (asyncSnapshot.hasError) {
          return Center(child: Text(asyncSnapshot.error.toString()));
        }
        ListMovies? resourcesModel = asyncSnapshot.data;
        if (resourcesModel == null ||
            resourcesModel.data == null ||
            resourcesModel.data!.movies!.isEmpty) {
          return Center(child: Text("somthing  went wrong \n try again later"));
        }
        List<Movies> movies = resourcesModel.data!.movies!;
        return Stack(
          children: [
            Positioned.fill(
              child: CachedNetworkImage(
                imageUrl: movies[currentIndex].largeCoverImage ?? "",
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.broken_image),
              ),
            ),

            Positioned.fill(
              child: Container(color: Colors.black.withValues(alpha: .7)),
            ),

            ListView(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).padding.bottom +
                    kBottomNavigationBarHeight +
                    16,
              ),
              children: [
                Image.asset(Assets.images.availableNow.path),

                SizedBox(
                  height: 350,
                  child: PageView.builder(
                    scrollDirection: Axis.horizontal,
                    controller: pageController,

                    itemCount: movies.length,

                    onPageChanged: (index) {
                      setState(() {
                        currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            DetailsScreen.routeName,
                            arguments: movies[index].id,
                          );
                        },

                        child: MovieCard(movie: movies[index]),
                      );
                    },
                  ),
                ),

                Image.asset(Assets.images.watchNow.path),

                ListTile(
                  contentPadding: EdgeInsets.symmetric(vertical: 0),
                  title: Text("Action", style: theme.textTheme.titleSmall),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "See More ",
                        style: theme.textTheme.titleSmall!.copyWith(
                          color: theme.hoverColor,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.arrow_forward_rounded,
                          color: theme.hoverColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(10),

                SizedBox(
                  height: 220,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child:CachedNetworkImage(
                imageUrl:movies[index].largeCoverImage ?? "",
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.broken_image),
              ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return Gap(20);
                    },
                    itemCount: movies.length,
                  ),
                ),
                Gap(40),
              ],
            ),
          ],
        );
      },
    );
  }
}
