# Keep BouncyCastle classes
-dontwarn org.bouncycastle.**
-keep class org.bouncycastle.** { *; }

# Keep Conscrypt
-dontwarn org.conscrypt.**
-keep class org.conscrypt.** { *; }

# Keep OpenJSSE
-dontwarn org.openjsse.**
-keep class org.openjsse.** { *; }

# Agora RTC engine - native/JNI bindings resolved by class name at runtime.
-keep class io.agora.** { *; }
-dontwarn io.agora.**

# Firebase Messaging / Crashlytics
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**
-keepattributes SourceFile,LineNumberTable
-keep public class * extends java.lang.Exception

# flutter_local_notifications - receivers/services invoked by the platform via reflection.
-keep class com.dexterous.** { *; }

# Retrofit / OkHttp - keep annotated service interfaces and generic signatures used
# for response deserialization.
-keepattributes Signature, InnerClasses, EnclosingMethod
-keepattributes RuntimeVisibleAnnotations, RuntimeVisibleParameterAnnotations
-keepclassmembers,allowshrinking,allowobfuscation interface * {
    @retrofit2.http.* <methods>;
}
-dontwarn retrofit2.**
-dontwarn okhttp3.**
-dontwarn okio.**

# json_serializable / freezed generated models - keep fromJson/toJson and fields so
# reflection-free but still name-dependent (de)serialization keeps working.
-keepclassmembers class * {
    *** fromJson(...);
    *** toJson();
}

# Google Play services / Maps
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**
