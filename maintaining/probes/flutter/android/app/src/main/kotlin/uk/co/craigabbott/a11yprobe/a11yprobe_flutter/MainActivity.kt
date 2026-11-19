package uk.co.craigabbott.a11yprobe.a11yprobe_flutter

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    // The recorder opens one entry directly by starting the app with the extra "entry" set to its name.
    // The extra "guidance" set to true as well opens that entry's Guidance screen on top of it, so it can be
    // checked without a tap. The Dart side asks for both over this channel when it starts.
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "a11yprobe/launch").setMethodCallHandler { call, result ->
            when (call.method) {
                "entry" -> result.success(intent.getStringExtra("entry"))
                "guidance" -> result.success(intent.getBooleanExtra("guidance", false))
                else -> result.notImplemented()
            }
        }
    }
}
