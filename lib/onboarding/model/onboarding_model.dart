class OnboardingModel {
  String imagePath;
  String mainText;
  String secText;
  OnboardingModel({
    required this.imagePath,
    required this.mainText,
    required this.secText,
  });
}

List<OnboardingModel> models = [
  OnboardingModel(
    imagePath: "assets/onboarding/onboarding_1.png",
    mainText: "Find Events That Inspire You",
    secText: "Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.",
  ),
  OnboardingModel(
    imagePath: "assets/onboarding/onboarding_2.png",
    mainText: "Effortless Event Planning",
    secText: "Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.",
  ),
  OnboardingModel(
    imagePath: "assets/onboarding/onboarding_3.png",
    mainText: "Connect with Friends & Share Moments",
    secText: "Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.",
  ),
];
