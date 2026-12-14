# cabangunay_mobprog

A new Flutter project.
Lab Activity 0: discussion
# Lab Activity 0: Discussion

## Lab Activity 0A: Flutter Installation
Setting up the Flutter development environment required configuring path variables and ensuring SDK dependencies were recognized globally. The main challenge involved correctly appending `C:\flutter\bin` to the Windows System Path variables and resolving missing Android SDK components and command-line tools. Running `flutter doctor -v` allowed systematic verification of the toolchain, ensuring that all platform licenses were accepted before initializing projects.

## Lab Activity 0B: Flutter Project Instantiation
Instantiating the initial Flutter application (`cabangunay_mobprog`) demonstrated the framework's cross-platform capabilities. While targeting local desktop builds requires specific platform C++ toolchains, targeting Chrome (web) provided a seamless web execution environment without extra native overhead. Configuring project templates and managing device targets in VS Code reinforced best practices for cross-platform project setups.

# Lab Activity 1: File Structuring | Design Pattern

### Lab Activity 1: Discussion
Integrating images dynamically into `newsfeed_card.dart` is achieved by utilizing a boolean flag parameter (`hasImage`). When `hasImage` is set to true, a conditional check evaluates the state and renders a placeholder widget for the media area. If false, it defaults to a minimal vertical spacing box, keeping the component fully reusable and adaptable for both text-only posts and media posts.

# Lab Activity 2A: List Widgets | Enhancements

### Lab Activity 2A: Discussion
Going through Lab Activity 2 started with getting the environment and dependencies sorted before building out the list views, and along the way I ran into a few real roadblocks—like a non-nullable `fontFamily` error in `CustomText`, running `flutter run` outside the `cabangunay_mobprog` project folder, and player photos getting cropped so their heads were cut off on the feed. Once those were fixed and I switched the feed and notifications over to `ListView.builder` and `ListView.separated`, putting together the 10 NBA player posts and 20 matching notifications felt much cleaner and easier to manage. Customizing the app as *BOJIRO* with my chosen color palette in `constants.dart`, dynamic `AppBar` titles, a 3-tab bottom bar (`Home`, `Notifications`, `Profile`), and top-aligned image framing pulled the whole activity together into a finished build I felt good about pushing.

# Lab Activity 3A — Layout Widgets & Profile Screen
In Lab Activity 3A, I integrated reusable custom widgets (`CustomText`, `CustomButton`, `CustomInformation`, and `PostCard`) and layout widgets (`Stack`, `TabBar`, `TabBarView`, and `GridView`) into `profile_screen.dart` and `home_screen.dart` to build the BOJIRO profile screen, resolving a `TabBarView` bottom overflow by increasing the container height to `2450.h`, fixing `Asset not found` for `doom_wp.jpg` by removing spaces and performing a full `flutter run` restart, bypassing/updating the Android Gradle Plugin (`9.1.1`) build check, and keeping the top app bar set to `BOJIRO` on the Profile tab.

# Lab Activity 4A - Interactive Widgets
In Lab Activity 4A, I built `DetailScreen` (`detail_screen.dart`) as a stateful screen that displays full post and notification details along with a toggleable like counter, and connected both `PostCard` (`post_card.dart`) and `CustomInformation` (`custom_info.dart`) to navigate to it using `Navigator.push` and `MaterialPageRoute` while passing runtime arguments (`userName`, `postContent`, `date`, `numOfLikes`, `imageUrl`, and `profileImageUrl`) through its default constructor. I also updated `CustomInformation` to render notification images with a person icon fallback when no image is provided, kept `PostCard`'s Like and Comment actions independent from card navigation, aligned `NotificationScreen` (`notification_screen.dart`) and `ProfileScreen` (`profile_screen.dart`) with the updated widget parameters (`atProfile: true` and `CustomButton` constructors), and compared `MaterialPageRoute` navigation and default constructors against named routes and named constructors.