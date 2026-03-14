 import 'dart:io';
import 'package:flutter/material.dart';

class VideoDiagnostic extends StatelessWidget {
  final String videoUrl;

  const VideoDiagnostic({Key? key, required this.videoUrl}) : super(key: key);

  Future<Map<String, dynamic>> diagnoseVideoUrl() async {
    print('🔍 Starting video URL diagnosis...');
    final result = <String, dynamic>{};
    
    try {
      final uri = Uri.parse(videoUrl);
      result['url'] = videoUrl;
      result['scheme'] = uri.scheme;
      result['host'] = uri.host;
      result['port'] = uri.port;
      result['path'] = uri.path;
      
      // Check if using HTTP (cleartext)
      result['isCleartext'] = uri.scheme == 'http';
      
      // Test connection
      final stopwatch = Stopwatch()..start();
      final client = HttpClient();
      client.badCertificateCallback = (cert, host, port) => true;
      
      try {
        final request = await client.getUrl(uri);
        request.headers.set('Range', 'bytes=0-0'); // Just check first byte
        final response = await request.close();
        stopwatch.stop();
        
        result['statusCode'] = response.statusCode;
        result['responseTime'] = stopwatch.elapsedMilliseconds;
        result['headers'] = response.headers;
        result['isReachable'] = response.statusCode == 200 || 
                                 response.statusCode == 206;
        
        if (response.statusCode == 200 || response.statusCode == 206) {
          result['message'] = '✅ Video is reachable';
        } else {
          result['message'] = '❌ HTTP Error: ${response.statusCode}';
        }
      } catch (e) {
        stopwatch.stop();
        result['isReachable'] = false;
        result['error'] = e.toString();
        result['message'] = '❌ Connection failed: $e';
      } finally {
        client.close();
      }
      
      // Add recommendation for network_security_config.xml
      if (result['isCleartext'] == true) {
        result['recommendation'] = '''
⚠️ Using HTTP (cleartext). Add this to your network_security_config.xml:

<domain includeSubdomains="true">${uri.host}</domain>

Also ensure AndroidManifest.xml has:
android:networkSecurityConfig="@xml/network_security_config"
''';
      }
      
    } catch (e) {
      result['error'] = e.toString();
      result['message'] = '❌ Invalid URL format';
    }
    
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: diagnoseVideoUrl(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Diagnosing video URL...'),
                ],
              ),
            ),
          );
        }

        if (snapshot.hasError) {
          return Card(
            color: Colors.red[50],
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('❌ Diagnosis Failed',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('${snapshot.error}'),
                ],
              ),
            ),
          );
        }

        final data = snapshot.data!;
        
        return Card(
          margin: EdgeInsets.all(8),
          color: data['isReachable'] == true ? Colors.green[50] : Colors.red[50],
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('📹 Video URL Diagnosis',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Divider(),
                _buildInfoRow('URL', data['url']),
                _buildInfoRow('Scheme', data['scheme']),
                _buildInfoRow('Host', data['host']),
                _buildInfoRow('Port', '${data['port']}'),
                _buildInfoRow('Path', data['path']),
                _buildInfoRow('Status', '${data['message']}'),
                if (data.containsKey('statusCode'))
                  _buildInfoRow('HTTP Status', '${data['statusCode']}'),
                if (data.containsKey('responseTime'))
                  _buildInfoRow('Response Time', '${data['responseTime']}ms'),
                
                if (data.containsKey('recommendation'))
                  Padding(
                    padding: EdgeInsets.only(top: 16),
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.amber[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.amber),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('📋 Recommended Fix:',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text(data['recommendation']),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text('$label:', style: TextStyle(fontWeight: FontWeight.w500)),
          ),
          Expanded(
            child: Text(
              value.toString(),
              style: TextStyle(fontFamily: 'monospace', fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}