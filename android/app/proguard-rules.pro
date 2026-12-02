# Flutter 引擎
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Dart Plugin registrant(反射调用,必须保留)
-keep class com.zhuzhu66.hearai.** { *; }

# 避免 R8 误删插件用到的类
-dontwarn io.flutter.embedding.**
