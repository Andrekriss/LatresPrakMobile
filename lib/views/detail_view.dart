import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; 
import 'package:url_launcher/url_launcher.dart'; 

import '../controllers/space_controller.dart';
import '../models/space_data_model.dart';

class DetailView extends StatefulWidget {
  final String endpoint; 
  final int id;          

  const DetailView({
    super.key,
    required this.endpoint,
    required this.id,
  });

  @override
  State<DetailView> createState() => _DetailViewState();
}

class _DetailViewState extends State<DetailView> {
  final SpaceController _spaceController = SpaceController();
  late Future<SpaceData> _futureDetail;

  @override
  void initState() {
    super.initState();
    _futureDetail = _spaceController.fetchDetail(widget.endpoint, widget.id);
  }

  Future<void> _launchURL(String? url) async {
    if (url == null) return;
    final Uri uri = Uri.parse(url);
    
    try {
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        throw Exception('Could not launch $url');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal membuka link: $e')),
      );
    }
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return "";
    try {
      return DateFormat('MMMM dd, yyyy').format(DateTime.parse(dateStr));
    } catch (e) {
      return dateStr;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SpaceData>(
      future: _futureDetail,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            appBar: AppBar(title: const Text("Loading...")),
            body: const Center(child: CircularProgressIndicator()),
          );
        } 
        else if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: const Text("Error")),
            body: Center(child: Text("Error: ${snapshot.error}")),
          );
        }

        final data = snapshot.data!;
        
        return Scaffold(
          appBar: AppBar(
            title: const Text("Detail"),
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar Utama
                if (data.imageUrl != null)
                  Image.network(
                    data.imageUrl!,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, _, __) => const SizedBox(
                      height: 200,
                      child: Center(child: Icon(Icons.broken_image, size: 50)),
                    ),
                  ),

                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.title,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      
                      const SizedBox(height: 8),
                      
                      Row(
                        children: [
                          Icon(Icons.source, size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            data.newsSite ?? "Unknown Source",
                            style: TextStyle(color: Colors.grey[800], fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(width: 16),
                          Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            _formatDate(data.publishedAt),
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 16),
                      const Divider(), 
                      const SizedBox(height: 16),

                      Text(
                        data.summary ?? "No summary available.",
                        style: const TextStyle(fontSize: 16, height: 1.6),
                        textAlign: TextAlign.justify, 
                      ),
                      
                      const SizedBox(height: 80), 
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _launchURL(data.url),
            label: const Text("See More"),
            icon: const Icon(Icons.open_in_browser),
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
          ),
        );
      },
    );
  }
}