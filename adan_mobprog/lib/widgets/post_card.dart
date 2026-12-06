import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;

  // Image variables
  final String? imageUrl;
  final String? profileImageUrl;
  final String? assetImage;
  final String? profileAssetImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imageUrl,
    this.profileImageUrl,
    this.assetImage,
    this.profileAssetImage,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int likes;
  bool isLiked = false;
  bool showComments = false;
  final TextEditingController commentController = TextEditingController();
  final List<String> comments = [];

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  // Like functionality
  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  void addComment(String value) {
    final comment = value.trim();
    if (comment.isEmpty) return;
    setState(() {
      comments.add(comment);
      showComments = true;
      commentController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10.w),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // USER PROFILE AND INFORMATION
            Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: Colors.grey.shade300,

                  backgroundImage:
                      widget.profileAssetImage?.trim().isNotEmpty == true
                          ? AssetImage(
                              widget.profileAssetImage!,
                            )
                          : widget.profileImageUrl?.trim().isNotEmpty == true
                              ? NetworkImage(
                                  widget.profileImageUrl!,
                                )
                              : null,

                  child: widget.profileAssetImage?.trim().isNotEmpty != true &&
                          widget.profileImageUrl?.trim().isNotEmpty != true
                      ? const Icon(
                          Icons.person,
                          color: Colors.black,
                        )
                      : null,
                ),

                SizedBox(width: 10.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: 15.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),

                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),

                          SizedBox(width: 5.w),

                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: 15.sp,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Icon(
                  Icons.more_horiz,
                  color: Colors.black,
                  size: 25.sp,
                ),
              ],
            ),

            SizedBox(height: 10.h),

            // POST CONTENT
            CustomText(
              text: widget.postContent,
              fontSize: 13.sp,
              color: Colors.black,
            ),

            // POST IMAGE
            if (widget.hasImage ||
                widget.assetImage?.trim().isNotEmpty == true ||
                widget.imageUrl?.trim().isNotEmpty == true) ...[
              SizedBox(height: 10.h),

              SizedBox(
                width: double.infinity,
                height: 250.h,

                child: widget.assetImage?.trim().isNotEmpty == true
                    ? Image.asset(
                        widget.assetImage!,
                        fit: BoxFit.cover,
                        errorBuilder:
                            (context, error, stackTrace) {
                          return const Center(
                            child: Icon(
                              Icons.broken_image,
                              size: 40,
                            ),
                          );
                        },
                      )
                    : widget.imageUrl?.trim().isNotEmpty == true
                        ? Image.network(
                            widget.imageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (context, error, stackTrace) {
                              return const Placeholder();
                            },
                          )
                        : const Placeholder(),
              ),
            ],

            SizedBox(height: 10.h),

            // LIKE COUNT
            Row(
              children: [
                Icon(
                  Icons.thumb_up,
                  color: FB_DARK_PRIMARY,
                  size: 18.sp,
                ),

                SizedBox(width: 5.w),

                CustomText(
                  text: likes.toString(),
                  fontSize: 12.sp,
                  color: FB_DARK_PRIMARY,
                ),
              ],
            ),

            const Divider(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [

                // LIKE BUTTON
                TextButton.icon(
                  onPressed: toggleLike,

                  icon: Icon(
                    isLiked
                        ? Icons.thumb_up
                        : Icons.thumb_up_alt_outlined,
                    color: isLiked
                        ? FB_PRIMARY
                        : FB_DARK_PRIMARY,
                  ),

                  label: Text(
                    'Like',
                    style: TextStyle(
                      color: isLiked
                          ? FB_PRIMARY
                          : FB_DARK_PRIMARY,
                    ),
                  ),
                ),

                // COMMENT BUTTON
                TextButton.icon(
                  onPressed: () {},

                  icon: const Icon(
                    Icons.comment_outlined,
                    color: FB_DARK_PRIMARY,
                  ),

                  label: const Text(
                    'Comment',
                    style: TextStyle(
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ),

                // SHARE BUTTON
                TextButton.icon(
                  onPressed: () {},

                  icon: const Icon(
                    Icons.share_outlined,
                    color: FB_DARK_PRIMARY,
                  ),

                  label: const Text(
                    'Share',
                    style: TextStyle(
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ),
              ],
            ),

            // COMMENTS FUNCTIONALITY
            Row(
              children: [
                Icon(Icons.person, color: Colors.black87, size: 20.sp),
                SizedBox(width: 10.w),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.fromLTRB(10.w, 0, 0, 0),
                    alignment: Alignment.centerLeft,
                    height: 25.h,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(Radius.circular(10.r)),
                    ),
                    child: TextField(
                      controller: commentController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: addComment,
                      decoration: InputDecoration(
                        hintText: 'Write a comment...',
                        hintStyle: TextStyle(
                          fontSize: 11.sp,
                          color: Colors.grey,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () => setState(() => showComments = !showComments),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  minimumSize: Size(0, 30.h),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  showComments ? 'Hide comments' : 'View comments',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            if (showComments)
              for (final comment in comments)
                Padding(
                  padding: EdgeInsets.only(left: 8.w, bottom: 6.h),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.person, size: 18.sp, color: Colors.grey),
                      SizedBox(width: 6.w),
                      Expanded(
                        child: Text(comment, style: TextStyle(fontSize: 12.sp)),
                      ),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
