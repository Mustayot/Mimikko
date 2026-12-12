package com.mimikko.mimikkoui.task.ui;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.view.PagerAdapter;
import android.support.v4.view.ViewPager;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import com.mimikko.mimikkoui.task.d;
import com.mimikko.mimikkoui.task.ui.BrowseMaskLayout;
import def.bgl;
import def.bhm;
import java.util.ArrayList;
import java.util.List;
import me.relex.circleindicator.CircleIndicator;

/* loaded from: classes2.dex */
public class BrowseMaskLayout extends FrameLayout {
    private static final String TAG = "BrowseMaskLayout";
    private ViewPager bYc;
    private com.mimikko.mimikkoui.task.c cPM;
    private TextView cPN;
    private TextView cPO;
    private TextView cPP;
    private CircleIndicator cPQ;
    b cPR;
    protected a cPS;

    public interface a {
        void asP();

        void ny(int i);

        void nz(int i);
    }

    public BrowseMaskLayout(@NonNull Context context) {
        this(context, null);
    }

    public BrowseMaskLayout(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public BrowseMaskLayout(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        cB(context);
    }

    private void cB(Context context) {
        View inflate = LayoutInflater.from(context).inflate(d.k.layout_task_browse, (ViewGroup) this, false);
        this.bYc = (ViewPager) inflate.findViewById(d.i.viewpager_task_browse);
        this.cPN = (TextView) inflate.findViewById(d.i.tv_back);
        this.cPO = (TextView) inflate.findViewById(d.i.tv_step);
        this.cPP = (TextView) inflate.findViewById(d.i.tv_max);
        this.cPQ = (CircleIndicator) inflate.findViewById(d.i.viewpager_indicator);
        this.bYc.addOnPageChangeListener(new ViewPager.OnPageChangeListener() { // from class: com.mimikko.mimikkoui.task.ui.BrowseMaskLayout.1
            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i, float f, int i2) {
                bgl.d(BrowseMaskLayout.TAG, " onPageScrolled = " + i);
            }

            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                bgl.d(BrowseMaskLayout.TAG, " onPageSelected = " + i);
                if (BrowseMaskLayout.this.cPS != null) {
                    BrowseMaskLayout.this.cPS.nz(i);
                }
            }

            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i) {
                bgl.d(BrowseMaskLayout.TAG, " onPageScrollStateChanged = " + i);
            }
        });
        this.cPN.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$BrowseMaskLayout$_rdA92THcE7z11Dygi8fZo36Azg
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                BrowseMaskLayout.this.bk(view);
            }
        });
        View view = new View(context);
        view.setBackgroundResource(d.f.guide_task_status_bar_color);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2);
        layoutParams.width = -1;
        layoutParams.height = bhm.fn(context);
        addView(view, layoutParams);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -1);
        layoutParams2.topMargin = bhm.fn(context);
        addView(inflate, layoutParams2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bk(View view) {
        if (this.cPS != null) {
            this.cPS.asP();
        }
    }

    public void setMask(com.mimikko.mimikkoui.task.c cVar) {
        this.cPM = cVar;
    }

    public void setDrawable(@NonNull List<Drawable> list) {
        if (this.cPR == null) {
            this.cPR = new b(getContext(), list);
            this.bYc.setAdapter(this.cPR);
            setViewPagetPosition(0);
            this.cPQ.setViewPager(this.bYc);
        }
    }

    public void setViewPagetPosition(int i) {
        this.bYc.setCurrentItem(i, true);
    }

    public void setStep(String str) {
        this.cPO.setText(str);
    }

    public void setMaxStep(String str) {
        this.cPP.setText(str);
    }

    public void setOnTaskBrowseEventListener(a aVar) {
        this.cPS = aVar;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        com.mimikko.mimikkoui.task.b.asG().a(this.cPM);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        com.mimikko.mimikkoui.task.b.asG().b(this.cPM);
    }

    /* JADX INFO: Access modifiers changed from: private */
    class b extends PagerAdapter {
        private List<View> cCI = new ArrayList();

        @Override // android.support.v4.view.PagerAdapter
        public boolean isViewFromObject(@NonNull View view, @NonNull Object obj) {
            return view == obj;
        }

        public b(Context context, List<Drawable> list) {
            this.cCI.clear();
            for (final int i = 0; i < list.size(); i++) {
                ImageView imageView = new ImageView(context);
                imageView.setBackground(list.get(i));
                imageView.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$BrowseMaskLayout$b$EGEc-8eFDEzq0x4gb7cBOyARjXA
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        BrowseMaskLayout.b.this.e(i, view);
                    }
                });
                this.cCI.add(imageView);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void e(int i, View view) {
            if (BrowseMaskLayout.this.cPS != null) {
                BrowseMaskLayout.this.cPS.ny(i);
            }
        }

        @Override // android.support.v4.view.PagerAdapter
        public int getCount() {
            return this.cCI.size();
        }

        @Override // android.support.v4.view.PagerAdapter
        @NonNull
        public Object instantiateItem(@NonNull ViewGroup viewGroup, int i) {
            viewGroup.addView(this.cCI.get(i), -1, -1);
            return this.cCI.get(i);
        }

        @Override // android.support.v4.view.PagerAdapter
        public void destroyItem(@NonNull ViewGroup viewGroup, int i, @NonNull Object obj) {
            viewGroup.removeView(this.cCI.get(i));
        }
    }
}
