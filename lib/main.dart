import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/post_provider.dart';
import 'pages/home_page.dart';
import 'pages/emergency_resources_page.dart';
import 'pages/resource_items_page.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

// ================== DAY 4: JSON + API ==================
// Demonstrating API integration with Riverpod
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 4: JSON + API Demo',
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode
          ? ThemeData.dark(useMaterial3: true)
          : ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
              useMaterial3: true,
            ),
      // Named Routes for navigation
      initialRoute: '/',
      routes: {
        '/': (context) => const PostListPage(),
        '/day2-home': (context) => MyHomePage(
              title: 'DRYV Pampanga Flood Guide',
              isDarkMode: _isDarkMode,
              onThemeToggle: () {
                setState(() {
                  _isDarkMode = !_isDarkMode;
                });
              },
            ),
        '/emergency-resources': (context) => const EmergencyResourcesPage(),
      },
      onGenerateRoute: (settings) {
        // Handle dynamic routes for resource items
        if (settings.name!.startsWith('/resource/')) {
          final resourceName = settings.name!.split('/')[2];
          return MaterialPageRoute(
            builder: (context) => ResourceItemsPage(resourceName: resourceName),
          );
        }
        return null;
      },
    );
  }
}

// ================== API DATA PAGE ==================
class PostListPage extends ConsumerWidget {
  const PostListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncPosts = ref.watch(postsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts List (JSON API)'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            tooltip: 'Go to Day 2 Home',
            onPressed: () => Navigator.pushNamed(context, '/day2-home'),
          ),
        ],
      ),
      body: asyncPosts.when(
        data: (posts) => RefreshIndicator(
          onRefresh: () async {
            // Refresh the data by invalidating the provider
            ref.invalidate(postsProvider);
          },
          child: ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: Text(
                      post.id.toString(),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    post.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    post.body,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Text(
                    'User ${post.userId}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  onTap: () {
                    // Show detail dialog
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Post ${post.id}'),
                        content: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                post.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(post.body),
                              const SizedBox(height: 8),
                              Text(
                                'By User ${post.userId}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
        loading: () => const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Loading posts from API...'),
            ],
          ),
        ),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                'Error: $error',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  // Retry by invalidating the provider
                  ref.invalidate(postsProvider);
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Refresh the data
          ref.invalidate(postsProvider);
        },
        tooltip: 'Refresh Posts',
        child: const Icon(Icons.refresh),
      ),
    );
  }
}