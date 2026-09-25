package uk.co.craigabbott.a11yprobe;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;

public class MainActivity extends Activity {
  @Override protected void onCreate(Bundle savedInstanceState) {
    super.onCreate(savedInstanceState);
    setContentView(R.layout.main);

    // Q1: does setClassName(Spinner) make TalkBack say "drop-down list"?
    findViewById(R.id.spinnerLike).setAccessibilityDelegate(new View.AccessibilityDelegate() {
      @Override public void onInitializeAccessibilityNodeInfo(View host, AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(host, info);
        info.setClassName("android.widget.Spinner");
      }
    });

    // Q2: does setCanOpenPopup(true) produce any announcement?
    findViewById(R.id.popupLike).setAccessibilityDelegate(new View.AccessibilityDelegate() {
      @Override public void onInitializeAccessibilityNodeInfo(View host, AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(host, info);
        info.setCanOpenPopup(true);
      }
    });

    // Q3: when is a pane title announced? One pane is static, one appears on demand.
    findViewById(R.id.staticPane).setAccessibilityPaneTitle("Static pane");
    final View dynamicPane = findViewById(R.id.dynamicPane);
    dynamicPane.setAccessibilityPaneTitle("Dynamic pane");
    findViewById(R.id.showPane).setOnClickListener(v -> dynamicPane.setVisibility(View.VISIBLE));

    // Q4: does a non-focusable ViewGroup with a contentDescription announce anything on entry?
    // (left as plain XML: contentDescription set, not screenReaderFocusable)
  }
}
