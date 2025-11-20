package com.centavizers
//package com.example.centavizers

import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugins.GeneratedPluginRegistrant

class MainActivity: FlutterFragmentActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        GeneratedPluginRegistrant.registerWith(flutterEngine)
    }
}

//package com.example.centavizers
//
////import io.flutter.embedding.android.FlutterActivity
////class MainActivity: FlutterActivity()
//import android.os.Bundle
//import io.flutter.embedding.android.FlutterFragmentActivity
//
//class MainActivity: FlutterFragmentActivity() {
//    // Additional configurations can go here if needed
//}
//
