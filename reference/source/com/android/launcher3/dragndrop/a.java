package com.android.launcher3.dragndrop;

import android.content.ClipDescription;
import android.content.Intent;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.os.Parcel;
import android.os.SystemClock;
import android.util.Log;
import android.view.DragEvent;
import android.view.View;
import com.android.launcher3.DeleteDropTarget;
import com.android.launcher3.Launcher;
import com.android.launcher3.ba;
import com.android.launcher3.dragndrop.d;
import com.android.launcher3.folder.Folder;
import com.android.launcher3.l;
import com.android.launcher3.m;
import java.util.UUID;

/* compiled from: BaseItemDragListener.java */
/* loaded from: classes.dex */
public abstract class a implements View.OnDragListener, d.a, l {
    private static final String TAG = "BaseItemDragListener";
    private static final String Uy = "com.android.launcher3.drag_and_drop/";
    public static final String Uz = "pin_item_drag_listener";
    private final Rect UA;
    private final int UB;
    private final int UC;
    private long UD;
    private final String mId;
    protected Launcher pD;
    private b zS;

    @Override // com.android.launcher3.l
    public float getIntrinsicIconScaleFactor() {
        return 1.0f;
    }

    @Override // com.android.launcher3.l
    public boolean ip() {
        return false;
    }

    @Override // com.android.launcher3.l
    public boolean iq() {
        return false;
    }

    protected abstract com.android.launcher3.widget.c ph();

    public a(Rect rect, int i, int i2) {
        this.UA = rect;
        this.UB = i;
        this.UC = i2;
        this.mId = UUID.randomUUID().toString();
    }

    protected a(Parcel parcel) {
        this.UA = (Rect) Rect.CREATOR.createFromParcel(parcel);
        this.UB = parcel.readInt();
        this.UC = parcel.readInt();
        this.mId = parcel.readString();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    public void writeToParcel(Parcel parcel, int i) {
        this.UA.writeToParcel(parcel, i);
        parcel.writeInt(this.UB);
        parcel.writeInt(this.UC);
        parcel.writeString(this.mId);
    }

    public String getMimeType() {
        return Uy + this.mId;
    }

    public void e(Launcher launcher) {
        this.pD = launcher;
        this.zS = launcher.jC();
    }

    @Override // android.view.View.OnDragListener
    public boolean onDrag(View view, DragEvent dragEvent) {
        if (this.pD == null || this.zS == null) {
            pi();
            return false;
        }
        if (dragEvent.getAction() == 1) {
            if (a(dragEvent)) {
                return true;
            }
            pi();
            return false;
        }
        return this.zS.a(this.UD, dragEvent);
    }

    protected boolean a(DragEvent dragEvent) {
        ClipDescription clipDescription = dragEvent.getClipDescription();
        if (clipDescription == null || !clipDescription.hasMimeType(getMimeType())) {
            Log.e(TAG, "Someone started a dragAndDrop before us.");
            return false;
        }
        Point point = new Point((int) dragEvent.getX(), (int) dragEvent.getY());
        d dVar = new d();
        dVar.VM = point;
        dVar.VN = this;
        ph().a(new Rect(this.UA), this.UB, this.UC, point, this, dVar);
        this.UD = SystemClock.uptimeMillis();
        return true;
    }

    @Override // com.android.launcher3.dragndrop.d.a
    public boolean d(double d) {
        return !this.pD.jF();
    }

    @Override // com.android.launcher3.dragndrop.d.a
    public void i(m.a aVar) {
        this.pD.jq().setAlpha(1.0f);
        aVar.wk.setColor(this.pD.getResources().getColor(ba.f.delete_target_hover_tint));
    }

    @Override // com.android.launcher3.dragndrop.d.a
    public void a(m.a aVar, boolean z) {
        if (z) {
            aVar.wk.setColor(0);
        }
    }

    @Override // com.android.launcher3.l
    public void a(View view, m.a aVar, boolean z, boolean z2) {
        if (z || !z2 || (view != this.pD.jt() && !(view instanceof DeleteDropTarget) && !(view instanceof Folder))) {
            this.pD.a(true, 500, (Runnable) null);
        }
        if (!z2) {
            aVar.wq = false;
        }
        pi();
    }

    private void pi() {
        if (this.pD != null) {
            Intent intent = new Intent(this.pD.getIntent());
            intent.removeExtra("pin_item_drag_listener");
            this.pD.setIntent(intent);
        }
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.android.launcher3.dragndrop.a.1
            @Override // java.lang.Runnable
            public void run() {
                a.this.removeListener();
            }
        });
    }

    public void removeListener() {
        if (this.pD != null) {
            this.pD.jq().setOnDragListener(null);
        }
    }
}
