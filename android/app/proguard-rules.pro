# Flutter rules are inserted by the flutter tool from https://storage.googleapis.com/flutter_infra_release/flutter/master/android/app/src/main/proguard/flutter.pro
# It is recommended to not edit this file manually, as it will be overwritten by the flutter tool.
-dontwarn io.flutter.embedding.**
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugin.common.** { *; }
-keep class io.flutter.plugin.platform.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.app.** { *; }
-keep class io.flutter.embedding.engine.plugins.** { *; }
-keep class io.flutter.** { *; }
# -keep class com.your.package.name.** { *; }

# image_picker rules
-keep class com.luck.picture.lib.** { *; }
-dontwarn com.yalantis.ucrop**
-keep class com.yalantis.ucrop** { *; }
-keep interface com.yalantis.ucrop** { *; }
