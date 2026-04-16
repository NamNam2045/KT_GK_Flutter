import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/article_view_model.dart';
import '../viewmodels/favorites_view_model.dart';
import '../widgets/article_card.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/error_message_widget.dart';
import 'detail_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _didFetch = false;
  String? _lastErrorShown;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didFetch) {
      _didFetch = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<ArticleViewModel>().fetchArticles();
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Danh sách tin tức'),
        actions: [
          IconButton(
            tooltip: 'Danh sách yêu thích',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FavoritesScreen()),
              );
            },
            icon: Icon(Icons.favorite_rounded),
          ),
        ],
      ),
      body: Consumer2<ArticleViewModel, FavoritesViewModel>(
        builder: (context, articleVm, favoritesVm, _) {
          if (articleVm.errorMessage != null &&
              articleVm.errorMessage != _lastErrorShown) {
            _lastErrorShown = articleVm.errorMessage;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(articleVm.errorMessage!)),
              );
            });
          }

          if (articleVm.isLoading && articleVm.articles.isEmpty) {
            return Center(child: CircularProgressIndicator());
          }

          if (articleVm.errorMessage != null && articleVm.articles.isEmpty) {
            return ErrorMessageWidget(
              message: articleVm.errorMessage!,
              onRetry: () => articleVm.fetchArticles(),
            );
          }

          final articles = articleVm.filteredArticles;

          return Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  controller: _searchController,
                  onChanged: articleVm.setSearchQuery,
                  decoration: InputDecoration(
                    hintText: 'Tìm kiếm bài báo theo tiêu đề...',
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: articleVm.searchQuery.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              articleVm.setSearchQuery('');
                            },
                            icon: Icon(Icons.clear),
                          )
                        : null,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: articleVm.refreshArticles,
                  child: articles.isEmpty
                      ? ListView(
                          physics: AlwaysScrollableScrollPhysics(),
                          children: [
                            SizedBox(height: 120),
                            EmptyStateWidget(
                              icon: Icons.search_off_rounded,
                              title: 'Không tìm thấy bài viết',
                              subtitle: 'Hãy thử từ khóa khác để tìm kiếm tin tức.',
                            ),
                          ],
                        )
                      : ListView.separated(
                          padding: EdgeInsets.all(16),
                          physics: AlwaysScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final article = articles[index];
                            final isFavorite = favoritesVm.isFavorite(article);

                            return ArticleCard(
                              article: article,
                              isFavorite: isFavorite,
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
                                final text = isFavorite
                                    ? 'Đã bỏ khỏi danh sách yêu thích'
                                    : 'Đã thêm vào danh sách yêu thích';
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(text)),
                                );
                              },
                            );
                          },
                          separatorBuilder: (_, __) => SizedBox(height: 14),
                          itemCount: articles.length,
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
