import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as path;





class UploadResultPage extends StatefulWidget {
  const UploadResultPage({super.key});

  @override
  State<UploadResultPage> createState() => _UploadResultPageState();
}

class _UploadResultPageState extends State<UploadResultPage> {
  List<PlatformFile> selectedFiles = [];

  Future<void> pickFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.any,
      );

      if (result != null && result.files.isNotEmpty) {
        setState(() {
          selectedFiles = result.files;
        });
      } else {
        setState(() {
          selectedFiles = [];
        });
      }
    } catch (e) {
      print("Error picking files: $e");
    }
  }

  bool isImageFile(PlatformFile file) {
    final ext = path.extension(file.name).toLowerCase();
    return ['.jpg', '.jpeg', '.png', '.gif'].contains(ext);
  }

  Widget _buildFilePreview(PlatformFile file) {
    if (isImageFile(file) && file.path != null) {
      return Image.file(
        File(file.path!),
        height: 250,
        fit: BoxFit.cover,
      );
    } else {
      return const Text(
        'No preview available for this file type.',
        style: TextStyle(fontSize: 16),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container( color: Colors.black,
        width: double.infinity,
        height: double.infinity,
       
           
          
        
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Upload Result', 
                  style: TextStyle(
                    
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(221, 236, 233, 233),
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: pickFile,
                  icon: const Icon(Icons.upload_file),
                  label: const Text("Choose Files"),
                  style: ElevatedButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                    textStyle: const TextStyle(fontSize: 18),
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                if (selectedFiles.isNotEmpty)
                  ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: selectedFiles.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final file = selectedFiles[index];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            leading: isImageFile(file) && file.path != null
                                ? Image.file(
                                    File(file.path!),
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  )
                                : const Icon(Icons.insert_drive_file, size: 50),
                            title: Text(file.name),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.highlight_remove_sharp,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                setState(() {
                                  final removedFileName = file.name;
                                  selectedFiles.removeAt(index);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      duration: const Duration(seconds: 1),
                                      content: Text('File removed: $removedFileName'),
                                    ),
                                  );
                                });
                              },
                            ),
                          ),
                          
                        ],
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}