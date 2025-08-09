import 'package:app_web/views/side_bar_screens/widgets/banner_list_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UploadBannerScreen extends StatefulWidget {
  static const String id = 'bannner-screen';

  const UploadBannerScreen({super.key});

  @override
  State<UploadBannerScreen> createState() => _UploadBannerScreenState();
}

class _UploadBannerScreenState extends State<UploadBannerScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final SupabaseClient supabase = Supabase.instance.client;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  dynamic _image;
  String? fileName;

  pickImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );

    if (result != null) {
      setState(() {
        _image = result.files.first.bytes;
        fileName = result.files.first.name;
      });
    }
  }

  Future<String?> uploadCategoryToSupabase(_image) async {
    try {
      final storageResponse = await supabase.storage
          .from('ecomstore')
          .uploadBinary('banners/$fileName', _image);

      if (storageResponse.isEmpty) {
        print("Upload failed");
        return null;
      }

      final String publicURL = supabase.storage
          .from('ecomstore')
          .getPublicUrl('banners/$fileName');

      return publicURL;
    } catch (e) {
      print('Upload error: $e');
      return null;
    }
  }

  Future<void> uploadCategoryToFirestore(_image) async {
    if (_image != null) {
      EasyLoading.show();
      String? imageUrl = await uploadCategoryToSupabase(_image);
      await _firestore.collection('banners').doc(fileName).set({
        'image': imageUrl,
      }).whenComplete(() {
        EasyLoading.dismiss();
        _image = null;
      });
    } else{
      EasyLoading.dismiss();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              alignment: Alignment.topLeft,
              child: Text(
                'Banners',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Divider(color: Colors.grey),
          Row(
            children: [
              Column(
                children: [
                  Container(
                    height: 140,
                    width: 150,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade500,
                      border: Border.all(color: Colors.grey.shade800),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: _image != null
                          ? Image.memory(_image)
                          : Text(
                        'Upload Image',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      onPressed: () {
                        pickImage();
                      },
                      child: Text(
                        'Upload Image',
                        style: TextStyle(color: Colors.purple),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 30),
              TextButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Colors.white),
                  side: WidgetStateProperty.all(
                    BorderSide(color: Colors.blue.shade900),
                  ),
                ),
                onPressed: () {
                  uploadCategoryToFirestore(_image);
                },
                child: Text('Save', style: TextStyle(color: Colors.purple)),
              ),
            ],
          ),
          BannerListWidget(),
        ],
      ),
    );
  }
}

