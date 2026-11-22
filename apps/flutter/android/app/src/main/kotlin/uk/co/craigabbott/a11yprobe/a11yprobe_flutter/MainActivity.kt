package uk.co.craigabbott.a11yprobe.a11yprobe_flutter

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    // One screen can be opened directly by starting the app with the extra "entry" set to its name.
    // The Dart side asks for it over this channel when it starts.
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "a11yprobe/launch").setMethodCallHandler { call, result ->
            when (call.method) {
                "entry" -> result.success(intent.getStringExtra("entry"))
                else -> result.notImplemented()
            }
        }
    }
}
