package com.android.settings;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.ImageView;

import java.util.ArrayList;

//jzhk re-apply theme without recreating activity on ui mode change start
public final class ThemeSwitchFreeze {
    private static final long SOLO_HOLD_MS = 300;
    private static final long MAX_HOLD_MS = 800;

    private static final ArrayList<Entry> sEntries = new ArrayList<>();
    private static final Handler sHandler = new Handler(Looper.getMainLooper());
    private static final Runnable sSoloRelease = () -> release();
    private static final Runnable sMaxRelease = () -> release();

    private static final class Entry {
        final View decor;
        final ImageView overlay;
        boolean drawn;

        Entry(View decor, ImageView overlay) {
            this.decor = decor;
            this.overlay = overlay;
        }
    }

    private ThemeSwitchFreeze() {
    }

    public static void hold(Activity activity) {
        final View decor = activity.getWindow().getDecorView();
        if (decor.getWidth() <= 0 || decor.getHeight() <= 0
                || decor.getWindowVisibility() != View.VISIBLE) {
            return;
        }
        final Bitmap snapshot = capture(decor);
        if (snapshot == null) {
            return;
        }
        Entry entry = find(decor);
        if (entry == null) {
            final ImageView overlay = new ImageView(activity);
            overlay.setScaleType(ImageView.ScaleType.FIT_XY);
            overlay.setAlpha(0f);
            ((ViewGroup) decor).addView(overlay, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT));
            entry = new Entry(decor, overlay);
            sEntries.add(entry);
        }
        entry.drawn = false;
        entry.overlay.setImageBitmap(snapshot);
        entry.overlay.setAlpha(1f);

        sHandler.removeCallbacks(sSoloRelease);
        sHandler.removeCallbacks(sMaxRelease);
        sHandler.postDelayed(sMaxRelease, MAX_HOLD_MS);
        if (sEntries.size() == 1) {
            sHandler.postDelayed(sSoloRelease, SOLO_HOLD_MS);
        }
    }

    public static void awaitDraw(Activity activity) {
        final View decor = activity.getWindow().getDecorView();
        final Entry entry = find(decor);
        if (entry == null) {
            return;
        }
        decor.getViewTreeObserver().addOnPreDrawListener(new ViewTreeObserver.OnPreDrawListener() {
            @Override
            public boolean onPreDraw() {
                if (decor.getViewTreeObserver().isAlive()) {
                    decor.getViewTreeObserver().removeOnPreDrawListener(this);
                }
                if (!sEntries.contains(entry)) {
                    return true;
                }
                entry.drawn = true;
                releaseIfDrawn();
                return true;
            }
        });
    }

    private static void releaseIfDrawn() {
        for (Entry entry : sEntries) {
            if (!entry.drawn && entry.decor.getWindowVisibility() == View.VISIBLE) {
                return;
            }
        }
        release();
    }

    private static void release() {
        sHandler.removeCallbacks(sSoloRelease);
        sHandler.removeCallbacks(sMaxRelease);
        for (Entry entry : sEntries) {
            entry.overlay.setAlpha(0f);
            entry.overlay.setImageDrawable(null);
        }
        sEntries.clear();
    }

    public static int resolveNavigationBarColor(Activity activity) {
        final android.content.res.Resources.Theme theme = activity.getResources().newTheme();
        theme.applyStyle(activity.getThemeResId(), true);
        final android.util.TypedValue value = new android.util.TypedValue();
        if (theme.resolveAttribute(android.R.attr.navigationBarColor, value, true)) {
            final int color = value.resourceId != 0
                    ? activity.getResources().getColor(value.resourceId, theme)
                    : value.data;
            if (android.graphics.Color.alpha(color) != 0) {
                return color;
            }
        }
        final boolean night = (activity.getResources().getConfiguration().uiMode
                & android.content.res.Configuration.UI_MODE_NIGHT_MASK)
                == android.content.res.Configuration.UI_MODE_NIGHT_YES;
        return night ? android.graphics.Color.BLACK : android.graphics.Color.WHITE;
    }

    private static Entry find(View decor) {
        for (Entry entry : sEntries) {
            if (entry.decor == decor) {
                return entry;
            }
        }
        return null;
    }

    private static Bitmap capture(View decor) {
        try {
            final Bitmap bitmap = Bitmap.createBitmap(decor.getWidth(), decor.getHeight(),
                    Bitmap.Config.ARGB_8888);
            decor.draw(new Canvas(bitmap));
            return bitmap;
        } catch (Throwable e) {
            return null;
        }
    }
}
//jzhk re-apply theme without recreating activity on ui mode change end
