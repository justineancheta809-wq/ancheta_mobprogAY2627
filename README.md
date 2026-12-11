# Justine Marlon Ancheta
# INF 241 - MWA
# 2024-1003277


Laboratory 2 Discussion

For this activity I made a notification screen. First I created notification.dart in the widgets folder, which is the widget for one notification (it shows the name, the post and the description). Then I created notification_screen.dart in the screens folder, and I put the notification widget inside it. I also edited home_screen.dart so the body changes when I tap Home or Notifications in the bottom navigation bar.

For the newsfeed, I made a list of 10 posts. Each post has its own name, date, number of likes, and if it has an image or not. Some posts have no image, some have a picture, and some only show the placeholder. I used ListView.builder so I don't need to write NewsFeedCard ten times. The same goes for the notification screen, I made a list of 20 notifications and showed them using ListView.builder with a Divider.

Laboratory 3 Discussion

For this activity I added a profile screen. First I renamed newsfeed_card.dart to post_card.dart and notification.dart to custom_info.dart (and also the class names, PostCard and CustomInformation), and I updated the files that use them. Then I created profile_screen.dart in the screens folder and custom_button.dart in the widgets folder. In home_screen.dart I added the ProfileScreen to the list of screens, so the Profile icon in the bottom navigation bar now opens the profile and the AppBar title changes to my name.

The profile screen has a cover photo, profile picture, my name, the number of followers and following, the Follow and Message buttons (CustomButton), and a TabBar with 3 tabs (Posts, About, Photos) that use DefaultTabController and TabBarView. I reused the widgets I already made (CustomText, PostCard, CustomInformation) so I did not write the same code again.

Enhancements:
1. I changed the profile name to my name. The pictures can come from the assets folder or from the internet: I made a small function imageProviderOf() in constants.dart. If the path starts with http it uses NetworkImage, if not it uses AssetImage. It is only a function, not a widget, so the widgets folder still has only custom_button.dart, custom_info.dart, custom_text.dart and post_card.dart.
2. I changed the number of followers and following to 256 and 180. They are saved in variables so they are easy to change.
3. For the wall posts I reused PostCard in the Posts tab, with a text post, a post with a network image and a post with an asset image.
4. For the About tab I used CustomInformation. It can show an icon or an image (name, studies, section and interests).
5. For the Photos tab I used GridView.count with 2 columns and put a mix of asset and network photos.

Challenges: (1) After renaming the files, the old names were still used in other files, so I used find and replace and checked newsfeed_screen.dart and notification_screen.dart. (2) The lab sheet uses CustomFont, but my project has CustomText, so I used CustomText. (3) The GridView and TabBarView are inside a scroll view, so they need a fixed height (SizedBox) and primary: false, or else the screen shows an error.

Laboratory 4 Discussion

For this activity I made a detail screen. I created detail_screen.dart in the screens folder (DetailScreen). It shows the picture of the post, the profile picture, the name, the date, the post content and the Like, Comment and Share buttons. The values are passed to it using its constructor (userName, postContent, date, numOfLikes, imageUrl and profileImageUrl). If imageUrl is empty no image is shown, and if profileImageUrl is empty a person icon is shown instead. The pictures can come from the assets folder or from the internet (using imageProviderOf() in constants.dart).

I also revised custom_info.dart (the class name stays CustomInformation). It now has more values (icon, profileImageUrl, atProfile, date, imageUrl and numOfLikes). I wrapped the row inside an InkWell, so when a notification is pressed it uses Navigator.push to open the DetailScreen and sends the values of that notification. The atProfile value is used so the items in the profile screen will not open the detail screen. I updated notification_screen.dart to send the new values (date, numOfLikes, postContent and the images) to CustomInformation. I added a postContent value so the DetailScreen shows the text of the post and not the notification message like 'liked your post'.

Enhancements:
1. PostCard is now clickable, same as the notification. I added an InkWell and Navigator.push in post_card.dart that opens DetailScreen with the values of the post. I also added atProfile, so the posts inside the profile screen are not clickable.
2. The notification icon is now an image. If a notification has a profileImageUrl it shows the picture (from assets or from the internet), and if there is no image it shows the person icon.
3. The number of likes in the DetailScreen increases when the Like button is pressed. To do this I changed DetailScreen to a StatefulWidget and saved the likes in a variable, then I used setState to add 1 every time the button is pressed.

Challenges: (1) The lab sheet uses CustomFont, but my project has CustomText, so I used CustomText. (2) The sheet imports constants.dart using the package name of its project, so I used a relative import (../constants.dart). (3) The likes number cannot change inside a StatelessWidget, so I needed a StatefulWidget and setState for the third enhancement. (4) I kept the widgets folder to only 4 files like the lab sheet, so the image checking (asset or network) is a function in constants.dart and not a separate widget.
