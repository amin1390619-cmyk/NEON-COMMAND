# Preserve Android WebView JavaScript bridge.
-keep class com.neoncommand.app.MainActivity$NeonAuthBridge {
    @android.webkit.JavascriptInterface <methods>;
}

# Preserve JavaScript interface methods.
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

# --- پرداخت درون‌برنامه‌ای (احتیاط: جلوگیری از حذف/تغییر نام توسط R8) ---
-keep class com.android.vending.billing.** { *; }
-keep class com.neoncommand.app.PayBridge { *; }
-keep class com.neoncommand.app.StoreBilling* { *; }
-keepattributes *Annotation*,Signature,InnerClasses
