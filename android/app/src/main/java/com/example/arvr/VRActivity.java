package com.example.arvr;

import android.os.Bundle;
import androidx.appcompat.app.AppCompatActivity;
import com.google.cardboard.sdk.VrView;

public class VRActivity extends AppCompatActivity {

    private VrView vrView;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        vrView = new VrView(this);
        vrView.setStereoModeEnabled(true);
        vrView.setTransitionViewEnabled(true);

        setContentView(vrView);
    }

    @Override
    protected void onResume() {
        super.onResume();
        vrView.resumeRendering();
    }

    @Override
    protected void onPause() {
        super.onPause();
        vrView.pauseRendering();
    }
}
