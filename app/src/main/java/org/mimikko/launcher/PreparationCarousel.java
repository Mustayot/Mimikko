package org.mimikko.launcher;

import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.support.v4.view.PagerAdapter;
import android.support.v4.view.ViewPager;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;

import com.android.launcher3.R;

/** M144 bundled preview only. Never exposes or mutates assistant preparation state. */
final class PreparationCarousel extends LinearLayout {
    private static final int[] CARDS = {
            R.drawable.preparation_card_1, R.drawable.preparation_card_2,
            R.drawable.preparation_card_3, R.drawable.preparation_card_4,
            R.drawable.preparation_card_5, R.drawable.preparation_card_6,
            R.drawable.preparation_card_7
    };

    private final ViewPager pages;

    PreparationCarousel(Context context, int restoredPage) {
        super(context);
        setOrientation(VERTICAL);
        setMinimumHeight(dp(184));

        pages = new ViewPager(context);
        int gap = dp(6);
        pages.setPadding(gap, gap, gap, gap);
        pages.setClipToPadding(false);
        pages.setPageMargin(gap);
        pages.setAdapter(new Cards());
        int initialPage = restoredPage >= 0 && restoredPage < CARDS.length ? restoredPage : 0;
        pages.setCurrentItem(initialPage, false);
        LayoutParams preview = new LayoutParams(LayoutParams.MATCH_PARENT, 0, 1);
        preview.bottomMargin = dp(8);
        addView(pages, preview);

        Dots dots = new Dots(context, initialPage);
        // LinearLayout's third constructor argument is weight. Only the pager expands in az.
        LayoutParams indicator = new LayoutParams(LayoutParams.MATCH_PARENT, dp(16));
        indicator.setMargins(dp(8), 0, dp(8), dp(8));
        addView(dots, indicator);

        // CircleIndicator follows the chosen destination, not the end of the scroll.
        pages.addOnPageChangeListener(new ViewPager.SimpleOnPageChangeListener() {
            @Override public void onPageSelected(int position) {
                dots.select(position);
            }
        });
    }

    int currentPage() { return pages.getCurrentItem(); }

    // The enclosing ScrollView first measures with unbounded height. Do not let a tall
    // unscaled card push the footer off screen; expand into the filled viewport instead.
    @Override protected void onMeasure(int widthSpec, int heightSpec) {
        if (MeasureSpec.getMode(heightSpec) == MeasureSpec.UNSPECIFIED) {
            heightSpec = MeasureSpec.makeMeasureSpec(getMinimumHeight(), MeasureSpec.EXACTLY);
        }
        super.onMeasure(widthSpec, heightSpec);
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    private static final class Cards extends PagerAdapter {
        @Override public int getCount() { return CARDS.length; }

        @Override public boolean isViewFromObject(View view, Object object) { return view == object; }

        @Override public Object instantiateItem(ViewGroup parent, int position) {
            ImageView image = new ImageView(parent.getContext());
            image.setScaleType(ImageView.ScaleType.FIT_CENTER);
            image.setBackgroundResource(R.drawable.preparation_card_panel);
            image.setImageResource(CARDS[position]);
            image.setContentDescription(image.getResources().getString(
                    R.string.preparation_feature_position, position + 1, CARDS.length));
            parent.addView(image);
            return image;
        }

        @Override public void destroyItem(ViewGroup parent, int position, Object object) {
            ImageView image = (ImageView) object;
            parent.removeView(image);
            image.setImageDrawable(null);
        }
    }

    // L3 CircleIndicator defaults: ql oval, animator/r, reversed by the outgoing interpolator.
    private static final class Dots extends LinearLayout {
        private int selected = -1;
        private final ObjectAnimator grow;
        private final ObjectAnimator shrink;

        Dots(Context context, int initialPage) {
            super(context);
            setGravity(Gravity.CENTER);
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            int size = Math.round(5f * getResources().getDisplayMetrics().density);
            for (int i = 0; i < CARDS.length; i++) {
                View dot = new View(context);
                GradientDrawable circle = new GradientDrawable();
                circle.setShape(GradientDrawable.OVAL);
                circle.setColor(Color.WHITE);
                dot.setBackground(circle);
                dot.setAlpha(.5f);
                LayoutParams params = new LayoutParams(size, size);
                params.setMargins(size, 0, size, 0);
                addView(dot, params);
            }
            grow = animator();
            shrink = animator();
            shrink.setInterpolator(fraction -> Math.abs(1f - fraction));
            select(initialPage);
        }

        private ObjectAnimator animator() {
            ObjectAnimator animation = new ObjectAnimator();
            animation.setValues(PropertyValuesHolder.ofFloat(View.ALPHA, .5f, 1f),
                    PropertyValuesHolder.ofFloat(View.SCALE_X, 1f, 1.8f),
                    PropertyValuesHolder.ofFloat(View.SCALE_Y, 1f, 1.8f));
            animation.setDuration(getResources().getInteger(android.R.integer.config_shortAnimTime));
            return animation;
        }

        void select(int position) {
            if (selected == position) return;
            finishAnimations();
            if (selected >= 0) {
                shrink.setTarget(getChildAt(selected));
                shrink.start();
            }
            selected = position;
            grow.setTarget(getChildAt(position));
            grow.start();
        }

        private void finishAnimations() {
            if (grow.isStarted()) grow.end();
            if (shrink.isStarted()) shrink.end();
        }

        @Override protected void onDetachedFromWindow() {
            finishAnimations();
            super.onDetachedFromWindow();
        }
    }
}
