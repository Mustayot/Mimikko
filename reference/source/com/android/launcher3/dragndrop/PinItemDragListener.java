package com.android.launcher3.dragndrop;

import android.annotation.TargetApi;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.view.DragEvent;
import android.view.View;
import android.widget.RemoteViews;
import com.android.launcher3.Launcher;
import com.android.launcher3.LauncherAppWidgetProviderInfo;
import com.android.launcher3.aa;
import com.android.launcher3.bf;
import com.android.launcher3.widget.WidgetAddFlowHandler;
import def.hl;

@TargetApi(26)
/* loaded from: classes.dex */
public class PinItemDragListener extends a implements Parcelable {
    public static final Parcelable.Creator<PinItemDragListener> CREATOR = new Parcelable.Creator<PinItemDragListener>() { // from class: com.android.launcher3.dragndrop.PinItemDragListener.2
        @Override // android.os.Parcelable.Creator
        /* renamed from: g, reason: merged with bridge method [inline-methods] */
        public PinItemDragListener createFromParcel(Parcel parcel) {
            return new PinItemDragListener(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: bb, reason: merged with bridge method [inline-methods] */
        public PinItemDragListener[] newArray(int i) {
            return new PinItemDragListener[i];
        }
    };
    public static final String Uz = "pin_item_drag_listener";
    private final LauncherApps.PinItemRequest Ur;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public PinItemDragListener(LauncherApps.PinItemRequest pinItemRequest, Rect rect, int i, int i2) {
        super(rect, i, i2);
        this.Ur = pinItemRequest;
    }

    private PinItemDragListener(Parcel parcel) {
        super(parcel);
        this.Ur = (LauncherApps.PinItemRequest) LauncherApps.PinItemRequest.CREATOR.createFromParcel(parcel);
    }

    @Override // com.android.launcher3.dragndrop.a, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        this.Ur.writeToParcel(parcel, i);
    }

    @Override // com.android.launcher3.dragndrop.a
    protected boolean a(DragEvent dragEvent) {
        if (this.Ur.isValid()) {
            return super.a(dragEvent);
        }
        return false;
    }

    @Override // com.android.launcher3.dragndrop.a
    protected com.android.launcher3.widget.c ph() {
        Object obj;
        if (this.Ur.getRequestType() == 1) {
            obj = new com.android.launcher3.widget.a(new h(this.Ur, this.pD));
        } else {
            LauncherAppWidgetProviderInfo a = LauncherAppWidgetProviderInfo.a(this.pD, this.Ur.getAppWidgetProviderInfo(this.pD));
            final PinWidgetFlowHandler pinWidgetFlowHandler = new PinWidgetFlowHandler(a, this.Ur);
            obj = new com.android.launcher3.widget.b(a) { // from class: com.android.launcher3.dragndrop.PinItemDragListener.1
                @Override // com.android.launcher3.widget.b
                public WidgetAddFlowHandler pG() {
                    return pinWidgetFlowHandler;
                }
            };
        }
        View view = new View(this.pD);
        view.setTag(obj);
        com.android.launcher3.widget.c cVar = new com.android.launcher3.widget.c(view);
        if (this.Ur.getRequestType() == 2) {
            cVar.setPreview(a(this.Ur));
        }
        return cVar;
    }

    @Override // def.he.a
    public void a(View view, aa aaVar, hl.f fVar, hl.f fVar2) {
        fVar2.containerType = 10;
    }

    public static RemoteViews a(LauncherApps.PinItemRequest pinItemRequest) {
        Bundle extras = pinItemRequest.getExtras();
        if (extras == null || !(extras.get("appWidgetPreview") instanceof RemoteViews)) {
            return null;
        }
        return (RemoteViews) extras.get("appWidgetPreview");
    }

    public static boolean a(Launcher launcher, Intent intent) {
        if (!bf.Jq || intent == null || !"android.intent.action.MAIN".equals(intent.getAction())) {
            return false;
        }
        Parcelable parcelableExtra = intent.getParcelableExtra("pin_item_drag_listener");
        if (!(parcelableExtra instanceof PinItemDragListener)) {
            return false;
        }
        PinItemDragListener pinItemDragListener = (PinItemDragListener) parcelableExtra;
        pinItemDragListener.e(launcher);
        launcher.jq().setOnDragListener(pinItemDragListener);
        return true;
    }
}
