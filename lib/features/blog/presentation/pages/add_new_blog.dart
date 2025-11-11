import 'dart:io';

import 'package:carl_blog/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:carl_blog/core/common/widgets/loader.dart';
import 'package:carl_blog/core/constants/constants.dart';
import 'package:carl_blog/core/theme/app_pallete.dart';
import 'package:carl_blog/core/utils/picker.dart';
import 'package:carl_blog/core/utils/show_snackbar.dart';
import 'package:carl_blog/features/blog/presentation/bloc/blog_bloc.dart';
import 'package:carl_blog/features/blog/presentation/pages/blog_home.dart';
import 'package:carl_blog/features/blog/presentation/widgets/blog_editor.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddNewBlog extends StatefulWidget {
  const AddNewBlog({super.key});

  @override
  State<AddNewBlog> createState() => _AddNewBlogState();
}

class _AddNewBlogState extends State<AddNewBlog> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // to add the seleced topics
  List<String> selectedTopics = [];
  // to store the selected image
  File? image;

  // get the selected image file
  void selectImage() async {
    // call the pick image function from the picker util
    File? img = await pickImage();
    if (img != null) {
      setState(() {
        image = img;
      });
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  void _uploadBlog() {
    print('Uploading blog...');
    // i want the user to at least select one topic and there is an image
    if (formKey.currentState!.validate() &&
        selectedTopics.isNotEmpty &&
        image != null) {
      // get the posterId from the cubit
      final posterId =
          (context.read<AppUserCubit>().state as AppUserLoggedIn).user.id;

      context.read<BlogBloc>().add(
        BlogUploadEvent(
          posterId: posterId,
          title: titleController.text.trim(),
          content: contentController.text.trim(),
          image: image!,
          topics: selectedTopics,
        ),
      );
    } else {
      showSnackBar(context, 'Please fill all fields and select an image');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add New Blog'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              _uploadBlog();
            },
            icon: Icon(Icons.done),
          ),
        ],
      ),
      body: BlocConsumer<BlogBloc, BlogState>(
        listener: (context, state) {
          if (state is BlogError) {
            showSnackBar(context, state.message);
          } else if (state is BlogSuccess) {
            showSnackBar(context, 'Blog uploaded successfully');
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => BlogHome()),
              (route) => false,
            );
          }
        },
        builder: (context, state) {
          if (state is BlogLoading) {
            return Loader();
          } else {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      // i am display an image(which can still be selected incase of a change) or a dotted border container to select image
                      image != null
                          ? GestureDetector(
                              // incase there has to be a change of image
                              onTap: () => selectImage(),
                              child: SizedBox(
                                height: 150,
                                width: double.infinity,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.file(
                                    image!,
                                    fit: BoxFit
                                        .cover, // to cover the entire box width
                                  ),
                                ),
                              ),
                            )
                          : GestureDetector(
                              onTap: () => selectImage(),
                              child: DottedBorder(
                                options: RoundedRectDottedBorderOptions(
                                  radius: Radius.circular(10),
                                  dashPattern: [10, 6],
                                  strokeCap: StrokeCap.round,
                                  color: Colors.grey,
                                  strokeWidth: 2,
                                  padding: EdgeInsets.all(3),
                                  borderPadding: EdgeInsets.all(3),
                                ),
                                child: SizedBox(
                                  height: 150,
                                  width: double.infinity,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.folder_open, size: 40),
                                      SizedBox(height: 15),
                                      Text(
                                        'Select your image',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                      SizedBox(height: 20),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children:
                              Constants.topics
                                  .map(
                                    (e) => Padding(
                                      padding: EdgeInsets.all(5.0),
                                      child: GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            if (selectedTopics.contains(e)) {
                                              selectedTopics.remove(e);
                                            } else {
                                              selectedTopics.add(e);
                                            }
                                          });
                                        },
                                        child: Chip(
                                          label: Text(e),
                                          // check if the topic is selected
                                          // if it is, change the background color
                                          backgroundColor:
                                              selectedTopics.contains(e)
                                              ? AppPallete.gradient2
                                              : null,
                                          side: selectedTopics.contains(e)
                                              ? null
                                              : BorderSide(
                                                  color: AppPallete.borderColor,
                                                ),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                        ),
                      ),
                      SizedBox(height: 10),
                      BlogEditor(
                        controller: titleController,
                        hintText: 'Blog Title',
                      ),
                      SizedBox(height: 10),
                      BlogEditor(
                        controller: contentController,
                        hintText: 'Blog Content',
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
