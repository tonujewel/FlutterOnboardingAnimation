# 🚀 Flutter Onboarding Animation UI

A modern and beautiful **Onboarding Flow** built with Flutter — featuring:
- Dynamic **full-circle page indicator**
- Animated **title, subtitle, and illustrations**
- Smooth **page transitions**
- Expanding **ripple effect** to navigate into the main app

Perfect for learning Flutter animations or integrating a stylish onboarding screen into your next app.

## 📱 Demo

| Onboarding Preview |  
|--------------------|
<video src="https://github.com/user-attachments/assets/5c509936-1768-412e-8887-804c639ec8d7" controls width="400"></video>



## 🧩 Features

✅ Full 360° Circular Page Indicator  
✅ Animated SVG illustrations  
✅ Smooth fade, slide, and scale transitions  
✅ Expanding ripple animation transition to home screen  

---

## 🛠️ Tech Stack

- **Framework:** Flutter  
- **Language:** Dart  
- **Animations:** Built using Flutter’s native `AnimationController`, `Tween`, and `CurvedAnimation`  
- **UI Assets:** SVGs (via `flutter_svg` package)  

 *Also you can use png as a UI Assets . follow below instruction*

## ⚙️ Setup Instructions

1. **Clone the repository**

   ```bash
   git clone https://github.com/tonujewel/FlutterOnboardingAnimation
   cd FlutterOnboardingAnimation
   flutter pub get

2. **Update color**
    
   ```bash
   // lib/src/core/color_manager.dart

   class ColorManager {
     static const Color primaryColor = Color(0xFFE50026);
    }

3. **Update data** 
    
   ```bash
   // lib/src/onboarding/data/onboarding_data.dart

   class OnboardingData {
   static final List<OnBoardModel> listData = [
    OnBoardModel(
      title: 'Bonus points',
      subTitle: "Multidimensional data collection for user assessment in the industry",
      imgPath: 'assets/svgs/step_one.svg',
    ),
    OnBoardModel(
      title: 'Have regulatory authority',
      subTitle: "Real-time trading data Background and social commentary",
      imgPath: 'assets/svgs/step_two.svg',
    ),
    OnBoardModel(
      title: 'Latest news',
      subTitle: "Multidimensional data collection for user assessment in the industry",
      imgPath: 'assets/svgs/step_three.svg',
    ),
   ];
   }



  ### If you want use png for illustration (UI Image)

  **Change SvgPicture.asset to Image.asset in OnboardingItemWidget**


   ```bash
     path // lib/src/onboarding/widgets/onboarding_item_widget.dart

     FadeTransition(
          opacity: _fadeImage,
          child: SlideTransition(
            position: _slideImage,
            child: Image.asset(data.imgPath, height: size.height * .5),
          ),
        ),
