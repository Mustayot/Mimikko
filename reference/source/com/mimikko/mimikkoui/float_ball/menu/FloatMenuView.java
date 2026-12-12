package com.mimikko.mimikkoui.float_ball.menu;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Resources;
import android.graphics.Point;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.widget.DefaultItemAnimator;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import com.mimikko.mimikkoui.float_ball.d;
import com.mimikko.mimikkoui.float_ball.f;
import com.mimikko.mimikkoui.float_ball.menu.a;
import def.bgl;
import def.bhk;
import def.bhs;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes2.dex */
public class FloatMenuView extends FrameLayout {
    private static final String TAG = "FloatWindowView";
    public static final boolean chy;
    private WindowManager.LayoutParams bVP;
    private Point cgk;
    private FrameLayout chA;
    private com.mimikko.mimikkoui.float_ball.menu.a chB;
    private List<b> chC;
    private a chD;
    private boolean chE;
    private int chF;
    private int chG;
    private FrameLayout chz;
    private boolean mEnabled;
    private RecyclerView mRecyclerView;

    static {
        chy = Build.VERSION.SDK_INT >= 21;
    }

    public FloatMenuView(@NonNull Context context, boolean z) {
        super(context);
        this.chC = new ArrayList(4);
        this.chD = new a();
        this.mEnabled = z;
        cB(context);
    }

    public FloatMenuView(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        super(context, attributeSet);
        this.chC = new ArrayList(4);
        this.chD = new a();
        cB(context);
    }

    public FloatMenuView(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.chC = new ArrayList(4);
        this.chD = new a();
        cB(context);
    }

    private void cB(Context context) {
        this.chA = new FrameLayout(context);
        this.chz = (FrameLayout) LayoutInflater.from(context).inflate(f.l.layout_float_window, (ViewGroup) this, false);
        this.mRecyclerView = (RecyclerView) this.chz.findViewById(f.i.rlv_float_window_item);
        this.chA.setBackgroundResource(f.h.bg_float_menu_out);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.gravity = 17;
        addView(this.chA, layoutParams);
        addView(this.chz);
        Resources resources = getResources();
        this.chC.add(new b(f.h.ic_float_menu_servant_60dp, resources.getString(f.m.float_ball_item_servant), 0));
        if (chy) {
            this.chC.add(new b(f.h.ic_float_menu_screenshot_60dp, resources.getString(f.m.float_ball_item_screenshot), 3));
        }
        this.chC.add(new b(f.h.ic_float_menu_voice_60dp, resources.getString(f.m.float_ball_item_voice), 2));
        this.chC.add(new b(f.h.ic_float_menu_memory_60dp, resources.getString(f.m.float_ball_item_memory), 1));
        this.mRecyclerView.setHasFixedSize(true);
        this.mRecyclerView.setItemAnimator(new DefaultItemAnimator());
        this.chB = new com.mimikko.mimikkoui.float_ball.menu.a(context, this.chC, this.mEnabled);
        this.mRecyclerView.setAdapter(this.chB);
        this.chB.a(new a.b() { // from class: com.mimikko.mimikkoui.float_ball.menu.-$$Lambda$FloatMenuView$rKptJXyCJbblg0mXJqVD54EWBOI
            @Override // com.mimikko.mimikkoui.float_ball.menu.a.b
            public final void onItemClick(b bVar, int i) {
                FloatMenuView.this.a(bVar, i);
            }
        });
        this.cgk = bhk.gj(context);
        this.chG = (int) (Math.min(this.cgk.x, this.cgk.y) * 0.7f);
        this.chF = this.chG - (resources.getDimensionPixelOffset(f.g.float_ball_menu_content_bg_offset) * 2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(b bVar, int i) {
        if (this.chE) {
            return;
        }
        d.agP().w(getContext(), bVar.getType());
        gd("click on name=" + bVar.getName());
    }

    public void setWindowParams(WindowManager.LayoutParams layoutParams) {
        this.bVP = layoutParams;
    }

    public void ahh() {
        int i = (this.cgk.x - this.chF) / 2;
        int i2 = (this.cgk.y - this.chF) / 2;
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.chz.getLayoutParams();
        layoutParams.gravity = 51;
        layoutParams.topMargin = i2;
        layoutParams.leftMargin = i;
        this.chz.setLayoutParams(layoutParams);
        int i3 = (this.chG - this.chF) / 2;
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) this.chA.getLayoutParams();
        layoutParams2.gravity = 51;
        layoutParams2.topMargin = i2 - i3;
        layoutParams2.leftMargin = i - i3;
        this.chA.setLayoutParams(layoutParams2);
    }

    @NonNull
    public Point getContentLocation() {
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.chz.getLayoutParams();
        return new Point(layoutParams.leftMargin, layoutParams.topMargin);
    }

    public void setTintColor(int i) {
        Drawable background;
        Drawable background2 = this.chA.getBackground();
        if (background2 != null) {
            this.chA.setBackground(bhs.c(background2, i));
        }
        if (this.chz == null || (background = this.chz.getBackground()) == null) {
            return;
        }
        this.chz.setBackground(bhs.c(background, i));
    }

    public View getBackgroundView() {
        return this.chA;
    }

    public ViewGroup getContent() {
        return this.chz;
    }

    public int getContentSize() {
        return this.chF;
    }

    public void setIsAnim(boolean z) {
        this.chE = z;
    }

    public void gd(String str) {
        bgl.d(TAG, "float dismiss action " + str);
        if (this.chE) {
            return;
        }
        d.agP().i(getContext(), true);
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        int mode = View.MeasureSpec.getMode(i);
        int mode2 = View.MeasureSpec.getMode(i2);
        int size = View.MeasureSpec.getSize(i);
        int size2 = View.MeasureSpec.getSize(i2);
        this.chG = Math.min(this.chG, Math.min(size, size2));
        int makeMeasureSpec = View.MeasureSpec.makeMeasureSpec(this.chG, 1073741824);
        this.chA.measure(makeMeasureSpec, makeMeasureSpec);
        this.chF = this.chG - (getResources().getDimensionPixelOffset(f.g.float_ball_menu_content_bg_offset) * 2);
        int makeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(this.chF, 1073741824);
        this.chz.measure(makeMeasureSpec2, makeMeasureSpec2);
        if (mode == Integer.MIN_VALUE) {
            size = this.chG;
        }
        if (mode2 == Integer.MIN_VALUE) {
            size2 = this.chG;
        }
        bgl.d(TAG, "onMeasure widthSize=" + size + ", heightSize=" + size2 + ", widthSpecMode=" + mode + ", heightSpecMode=" + mode2);
        setMeasuredDimension(size, size2);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!this.mEnabled) {
            return super.onTouchEvent(motionEvent);
        }
        int x = (int) motionEvent.getX();
        int y = (int) motionEvent.getY();
        if (motionEvent.getAction() == 0 && (x < this.chz.getLeft() || x >= this.chz.getLeft() + this.chz.getWidth() || y < this.chz.getTop() || y >= this.chz.getTop() + this.chz.getHeight())) {
            gd("onTouchEvent ACTION_DOWN");
            return true;
        }
        if (motionEvent.getAction() == 4) {
            gd("onTouchEvent ACTION_OUTSIDE");
            return true;
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        KeyEvent.DispatcherState keyDispatcherState;
        if (this.mEnabled && keyEvent.getKeyCode() == 4) {
            if (getKeyDispatcherState() == null) {
                return super.dispatchKeyEvent(keyEvent);
            }
            if (keyEvent.getAction() == 0 && keyEvent.getRepeatCount() == 0) {
                KeyEvent.DispatcherState keyDispatcherState2 = getKeyDispatcherState();
                if (keyDispatcherState2 != null) {
                    keyDispatcherState2.startTracking(keyEvent, this);
                }
                return true;
            }
            if (keyEvent.getAction() == 1 && (keyDispatcherState = getKeyDispatcherState()) != null && keyDispatcherState.isTracking(keyEvent) && !keyEvent.isCanceled()) {
                gd("dispatchKeyEvent ACTION_UP");
                return true;
            }
            return super.dispatchKeyEvent(keyEvent);
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.mEnabled) {
            getContext().registerReceiver(this.chD, new IntentFilter("android.intent.action.CLOSE_SYSTEM_DIALOGS"));
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (this.chD == null || !this.mEnabled) {
            return;
        }
        try {
            getContext().unregisterReceiver(this.chD);
            this.chD = null;
        } catch (IllegalArgumentException e) {
            e.printStackTrace();
        }
    }

    class a extends BroadcastReceiver {
        a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (TextUtils.equals("android.intent.action.CLOSE_SYSTEM_DIALOGS", intent.getAction())) {
                FloatMenuView.this.gd(" HomeBack " + intent.getStringExtra("reason"));
            }
        }
    }
}
