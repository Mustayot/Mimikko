package org.mimikko.launcher;

import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.PagerSnapHelper;
import android.support.v7.widget.RecyclerView;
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

    PreparationCarousel(Context context) {
        super(context);
        setOrientation(VERTICAL);
        setMinimumHeight(dp(184));

        RecyclerView pages = new RecyclerView(context);
        LinearLayoutManager layout = new LinearLayoutManager(context, RecyclerView.HORIZONTAL, false);
        pages.setLayoutManager(layout);
        // az + ZQ: 6 dp from each edge, a single 6 dp gap between adjacent cards.
        // The snap helper counts margins as part of a page. Share the padding with them.
        int gap = dp(6);
        int left = gap / 2;
        int right = gap - left;
        pages.setPadding(gap - left, gap, gap - right, gap);
        pages.setClipToPadding(false);
        pages.setAdapter(new Cards(left, right));
        LayoutParams preview = new LayoutParams(LayoutParams.MATCH_PARENT, 0, 1);
        preview.bottomMargin = dp(8);
        addView(pages, preview);

        Dots dots = new Dots(context);
        LayoutParams indicator = new LayoutParams(LayoutParams.MATCH_PARENT, dp(16), Gravity.CENTER);
        indicator.setMargins(dp(8), 0, dp(8), dp(8));
        addView(dots, indicator);

        PagerSnapHelper snap = new PagerSnapHelper();
        snap.attachToRecyclerView(pages);
        pages.addOnScrollListener(new RecyclerView.OnScrollListener() {
            private void update() {
                if (!isAttachedToWindow()) return;
                View visible = snap.findSnapView(layout);
                if (visible == null) return;
                int current = pages.getChildAdapterPosition(visible);
                if (current != RecyclerView.NO_POSITION) dots.select(current);
            }

            @Override public void onScrollStateChanged(RecyclerView view, int state) {
                if (state == RecyclerView.SCROLL_STATE_IDLE) update();
            }

            @Override public void onScrolled(RecyclerView view, int dx, int dy) {
                if (view.getScrollState() == RecyclerView.SCROLL_STATE_IDLE) update();
            }
        });
    }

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

    private static final class Card extends RecyclerView.ViewHolder {
        final ImageView image;

        Card(ImageView image) {
            super(image);
            this.image = image;
        }
    }

    private static final class Cards extends RecyclerView.Adapter<Card> {
        final int left;
        final int right;

        Cards(int left, int right) {
            this.left = left;
            this.right = right;
        }

        @Override public Card onCreateViewHolder(ViewGroup parent, int type) {
            ImageView image = new ImageView(parent.getContext());
            image.setScaleType(ImageView.ScaleType.FIT_CENTER);
            image.setBackgroundResource(R.drawable.preparation_card_panel);
            RecyclerView.LayoutParams params = new RecyclerView.LayoutParams(
                    LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT);
            params.setMargins(left, 0, right, 0);
            image.setLayoutParams(params);
            return new Card(image);
        }

        @Override public void onBindViewHolder(Card holder, int position) {
            holder.image.setImageResource(CARDS[position]);
            holder.image.setContentDescription(holder.image.getResources().getString(
                    R.string.preparation_feature_position, position + 1, CARDS.length));
        }

        @Override public void onViewRecycled(Card holder) {
            holder.image.setImageDrawable(null);
            super.onViewRecycled(holder);
        }

        @Override public int getItemCount() { return CARDS.length; }
    }

    // L3 CircleIndicator defaults: ql oval, animator/r, reversed by the outgoing interpolator.
    private static final class Dots extends LinearLayout {
        private int selected = -1;
        private final ObjectAnimator grow;
        private final ObjectAnimator shrink;

        Dots(Context context) {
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
            select(0);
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
