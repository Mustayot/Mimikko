package org.mimikko.launcher;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.PagerSnapHelper;
import android.support.v7.widget.RecyclerView;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;

import com.android.launcher3.R;

import java.util.function.IntConsumer;

/** M144 bundled preview only. Never exposes or mutates assistant preparation state. */
final class PreparationCarousel extends LinearLayout {
    private static final int[] CARDS = {
            R.drawable.preparation_card_1, R.drawable.preparation_card_2,
            R.drawable.preparation_card_3, R.drawable.preparation_card_4,
            R.drawable.preparation_card_5, R.drawable.preparation_card_6,
            R.drawable.preparation_card_7
    };

    PreparationCarousel(Context context, int initial, IntConsumer onSelection) {
        super(context);
        setOrientation(VERTICAL);
        setMinimumHeight(dp(184));

        RecyclerView pages = new RecyclerView(context);
        LinearLayoutManager layout = new LinearLayoutManager(context, RecyclerView.HORIZONTAL, false);
        pages.setLayoutManager(layout);
        pages.setPadding(dp(6), dp(6), dp(6), dp(6));
        pages.setClipToPadding(false);
        pages.setAdapter(new Cards());
        LayoutParams preview = new LayoutParams(LayoutParams.MATCH_PARENT, 0, 1);
        preview.bottomMargin = dp(8);
        addView(pages, preview);

        int first = Math.max(0, Math.min(CARDS.length - 1, initial));
        Dots dots = new Dots(context, first);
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
                if (current == RecyclerView.NO_POSITION || current == dots.selected) return;
                dots.selected = current;
                dots.invalidate();
                onSelection.accept(current);
            }

            @Override public void onScrollStateChanged(RecyclerView view, int state) {
                if (state == RecyclerView.SCROLL_STATE_IDLE) update();
            }

            @Override public void onScrolled(RecyclerView view, int dx, int dy) {
                if (view.getScrollState() == RecyclerView.SCROLL_STATE_IDLE) update();
            }
        });
        pages.scrollToPosition(first);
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

    private final class Cards extends RecyclerView.Adapter<Card> {
        @Override public Card onCreateViewHolder(ViewGroup parent, int type) {
            ImageView image = new ImageView(parent.getContext());
            image.setScaleType(ImageView.ScaleType.FIT_CENTER);
            image.setBackgroundResource(R.drawable.preparation_card_panel);
            RecyclerView.LayoutParams params = new RecyclerView.LayoutParams(
                    LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT);
            params.setMargins(dp(3), 0, dp(3), 0);
            image.setLayoutParams(params);
            return new Card(image);
        }

        @Override public void onBindViewHolder(Card holder, int position) {
            holder.image.setImageResource(CARDS[position]);
            holder.image.setContentDescription(getResources().getString(
                    R.string.preparation_feature_position, position + 1, CARDS.length));
        }

        @Override public void onViewRecycled(Card holder) {
            holder.image.setImageDrawable(null);
            super.onViewRecycled(holder);
        }

        @Override public int getItemCount() { return CARDS.length; }
    }

    private final class Dots extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final int stride = dp(15); // 5 dp dot, 5 dp margin on each side.
        private final float radius = dp(5) / 2f;
        int selected;

        Dots(Context context, int selected) {
            super(context);
            this.selected = selected;
            paint.setColor(Color.WHITE);
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        }

        @Override protected void onDraw(Canvas canvas) {
            float middle = getWidth() / 2f;
            float y = getHeight() / 2f;
            for (int i = 0; i < CARDS.length; i++) {
                boolean active = i == selected;
                paint.setAlpha(active ? 255 : 127);
                canvas.drawCircle(middle + (i - (CARDS.length - 1) / 2f) * stride, y,
                        active ? radius : radius * 0.8f, paint);
            }
        }
    }
}
