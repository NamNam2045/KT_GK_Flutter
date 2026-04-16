import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/article_view_model.dart';
import '../viewmodels/favorites_view_model.dart';
import '../widgets/article_card.dart';
import '../widgets/empty_state_widget.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Danh sách yêu thích')),
      body: Consumer2<ArticleViewModel, FavoritesViewModel>(
        builder: (context, articleVm, favoritesVm, _) {
          final favoriteArticles = favoritesVm.favoriteArticlesFrom(articleVm.articles);

          if (favoriteArticles.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.favorite_border_rounded,
              title: 'Chưa có bài viết yêu thích',
              subtitle: 'Hãy mở một bài viết và nhấn nút yêu thích để lưu lại.',
            );
          }

          return ListView.separated(
            padding: EdgeInsets.all(16),
            itemCount: favoriteArticles.length,
            separatorBuilder: (_, __) => SizedBox(height: 14),
            itemBuilder: (context, index) {
              final article = favoriteArticles[index];

              return ArticleCard(
                article: article,
                isFavorite: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(article: article),
                    ),
                  );
                },
                onFavoriteTap: () {
                  favoritesVm.toggleFavorite(article);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Đã bỏ khỏi danh sách yêu thích'),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
