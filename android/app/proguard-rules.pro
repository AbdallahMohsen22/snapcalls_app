# Keep BouncyCastle classes
-dontwarn org.bouncycastle.**
-keep class org.bouncycastle.** { *; }

# Keep Conscrypt
-dontwarn org.conscrypt.**
-keep class org.conscrypt.** { *; }

# Keep OpenJSSE
-dontwarn org.openjsse.**
-keep class org.openjsse.** { *; }
