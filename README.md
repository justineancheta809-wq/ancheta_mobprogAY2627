# Justine Marlon Ancheta
# INF 241 - MWA
# 2024-1003277


Laboratory 2 Discussion

For this activity I made a notification screen. First I created notification.dart in the widgets folder, which is the widget for one notification (it shows the name, the post and the description). Then I created notification_screen.dart in the screens folder, and I put the notification widget inside it. I also edited home_screen.dart so the body changes when I tap Home or Notifications in the bottom navigation bar.

For the newsfeed, I made a list of 10 posts. Each post has its own name, date, number of likes, and if it has an image or not. Some posts have no image, some have a picture, and some only show the placeholder. I used ListView.builder so I don't need to write NewsFeedCard ten times. The same goes for the notification screen, I made a list of 20 notifications and showed them using ListView.builder with a Divider.

Laboratory 3 Discussion

For this activity I added a profile screen. First I renamed newsfeed_card.dart to post_card.dart and notification.dart to custom_info.dart (and also the class names, PostCard and CustomInformation), and I updated the files that use them. Then I created profile_screen.dart in the screens folder and custom_button.dart in the widgets folder. In home_screen.dart I added the ProfileScreen to the list of screens, so the Profile icon in the bottom navigation bar now opens the profile and the AppBar title changes to my name.

Laboratory 4 Discussion

For this activity I made a detail screen. I created detail_screen.dart in the screens folder (DetailScreen). It shows the picture of the post, the profile picture, the name, the date, the post content and the Like, Comment and Share buttons. The values are passed to it using its constructor (userName, postContent, date, numOfLikes, imageUrl and profileImageUrl). If imageUrl is empty no image is shown, and if profileImageUrl is empty a person icon is shown instead. The pictures can come from the assets folder or from the internet (using imageProviderOf() in constants.dart).
