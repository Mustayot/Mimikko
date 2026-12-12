package com.android.launcher3.util;

import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.UserHandle;
import com.android.launcher3.widget.WidgetAddFlowHandler;

/* loaded from: classes.dex */
public class PendingRequestArgs extends com.android.launcher3.aa implements Parcelable {
    public static final Parcelable.Creator<PendingRequestArgs> CREATOR = new Parcelable.Creator<PendingRequestArgs>() { // from class: com.android.launcher3.util.PendingRequestArgs.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: k, reason: merged with bridge method [inline-methods] */
        public PendingRequestArgs createFromParcel(Parcel parcel) {
            return new PendingRequestArgs(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: bI, reason: merged with bridge method [inline-methods] */
        public PendingRequestArgs[] newArray(int i) {
            return new PendingRequestArgs[i];
        }
    };
    private static final int TYPE_NONE = 0;
    private static final int amU = 1;
    private static final int amV = 2;
    private final int amW;
    private final int amX;
    private final Parcelable amY;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public PendingRequestArgs(com.android.launcher3.aa aaVar) {
        this.amW = 0;
        this.amX = 0;
        this.amY = null;
        c(aaVar);
    }

    private PendingRequestArgs(int i, int i2, Parcelable parcelable) {
        this.amW = i;
        this.amX = i2;
        this.amY = parcelable;
    }

    public PendingRequestArgs(Parcel parcel) {
        a((ContentValues) ContentValues.CREATOR.createFromParcel(parcel));
        this.yl = (UserHandle) parcel.readParcelable(null);
        this.amW = parcel.readInt();
        this.amX = parcel.readInt();
        this.amY = parcel.readParcelable(null);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        ContentValues contentValues = new ContentValues();
        b(new d(contentValues, (Context) null));
        contentValues.writeToParcel(parcel, i);
        parcel.writeParcelable(this.yl, i);
        parcel.writeInt(this.amW);
        parcel.writeInt(this.amX);
        parcel.writeParcelable(this.amY, i);
    }

    public WidgetAddFlowHandler sW() {
        if (this.amX == 2) {
            return (WidgetAddFlowHandler) this.amY;
        }
        return null;
    }

    public int sX() {
        if (this.amX == 2) {
            return this.amW;
        }
        return 0;
    }

    public Intent sY() {
        if (this.amX == 1) {
            return (Intent) this.amY;
        }
        return null;
    }

    public int getRequestCode() {
        if (this.amX == 1) {
            return this.amW;
        }
        return 0;
    }

    public static PendingRequestArgs a(int i, WidgetAddFlowHandler widgetAddFlowHandler, com.android.launcher3.aa aaVar) {
        PendingRequestArgs pendingRequestArgs = new PendingRequestArgs(i, 2, widgetAddFlowHandler);
        pendingRequestArgs.c(aaVar);
        return pendingRequestArgs;
    }

    public static PendingRequestArgs a(int i, Intent intent, com.android.launcher3.aa aaVar) {
        PendingRequestArgs pendingRequestArgs = new PendingRequestArgs(i, 1, intent);
        pendingRequestArgs.c(aaVar);
        return pendingRequestArgs;
    }
}
