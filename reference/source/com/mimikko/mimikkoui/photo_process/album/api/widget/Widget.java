package com.mimikko.mimikkoui.photo_process.album.api.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.os.Parcel;
import android.os.Parcelable;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.support.annotation.StringRes;
import android.support.v4.content.ContextCompat;
import android.text.TextUtils;
import def.bbg;
import def.bcv;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* loaded from: classes2.dex */
public class Widget implements Parcelable {
    public static final Parcelable.Creator<Widget> CREATOR = new Parcelable.Creator<Widget>() { // from class: com.mimikko.mimikkoui.photo_process.album.api.widget.Widget.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: A, reason: merged with bridge method [inline-methods] */
        public Widget createFromParcel(Parcel parcel) {
            return new Widget(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: mI, reason: merged with bridge method [inline-methods] */
        public Widget[] newArray(int i) {
            return new Widget[i];
        }
    };
    public static final int cEo = 1;
    public static final int cEp = 2;
    private String cDJ;

    @ColorInt
    private int cEq;

    @ColorInt
    private int cEr;

    @ColorInt
    private int cEs;
    private ColorStateList cEt;
    private ColorStateList cEu;
    private ButtonStyle cEv;
    private Context mContext;
    private int mStyle;

    @Retention(RetentionPolicy.SOURCE)
    /* loaded from: classes.dex */
    public @interface b {
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public static a fh(Context context) {
        return new a(context, 2);
    }

    public static a fi(Context context) {
        return new a(context, 1);
    }

    private Widget(a aVar) {
        int i;
        int i2;
        int i3;
        ColorStateList colorStateList;
        ColorStateList colorStateList2;
        this.mContext = aVar.mContext;
        this.mStyle = aVar.mStyle;
        if (aVar.cEq == 0) {
            i = ContextCompat.getColor(this.mContext, bbg.e.album_ColorPrimaryDark);
        } else {
            i = aVar.cEq;
        }
        this.cEq = i;
        if (aVar.cEr == 0) {
            i2 = ContextCompat.getColor(this.mContext, bbg.e.album_ColorPrimary);
        } else {
            i2 = aVar.cEr;
        }
        this.cEr = i2;
        if (aVar.cEs == 0) {
            i3 = ContextCompat.getColor(this.mContext, bbg.e.album_ColorPrimaryBlack);
        } else {
            i3 = aVar.cEs;
        }
        this.cEs = i3;
        this.cDJ = TextUtils.isEmpty(aVar.cDJ) ? this.mContext.getString(bbg.n.album_title) : aVar.cDJ;
        if (aVar.cEt == null) {
            colorStateList = bcv.bG(ContextCompat.getColor(this.mContext, bbg.e.album_WhiteGray), ContextCompat.getColor(this.mContext, bbg.e.album_ColorPrimary));
        } else {
            colorStateList = aVar.cEt;
        }
        this.cEt = colorStateList;
        if (aVar.cEu == null) {
            colorStateList2 = bcv.bG(ContextCompat.getColor(this.mContext, bbg.e.album_WhiteGray), ContextCompat.getColor(this.mContext, bbg.e.album_ColorPrimary));
        } else {
            colorStateList2 = aVar.cEu;
        }
        this.cEu = colorStateList2;
        this.cEv = aVar.cEv == null ? ButtonStyle.fk(this.mContext).aqx() : aVar.cEv;
    }

    public int getStyle() {
        return this.mStyle;
    }

    @ColorInt
    public int getStatusBarColor() {
        return this.cEq;
    }

    @ColorInt
    public int aqq() {
        return this.cEr;
    }

    @ColorInt
    public int getNavigationBarColor() {
        return this.cEs;
    }

    public String getTitle() {
        return this.cDJ;
    }

    public void hr(@NonNull String str) {
        this.cDJ = str;
    }

    public ColorStateList aqr() {
        return this.cEt;
    }

    public ColorStateList aqs() {
        return this.cEu;
    }

    public ButtonStyle aqt() {
        return this.cEv;
    }

    protected Widget(Parcel parcel) {
        this.mStyle = parcel.readInt();
        this.cEq = parcel.readInt();
        this.cEr = parcel.readInt();
        this.cEs = parcel.readInt();
        this.cDJ = parcel.readString();
        this.cEt = (ColorStateList) parcel.readParcelable(ColorStateList.class.getClassLoader());
        this.cEu = (ColorStateList) parcel.readParcelable(ColorStateList.class.getClassLoader());
        this.cEv = (ButtonStyle) parcel.readParcelable(ButtonStyle.class.getClassLoader());
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.mStyle);
        parcel.writeInt(this.cEq);
        parcel.writeInt(this.cEr);
        parcel.writeInt(this.cEs);
        parcel.writeString(this.cDJ);
        parcel.writeParcelable(this.cEt, i);
        parcel.writeParcelable(this.cEu, i);
        parcel.writeParcelable(this.cEv, i);
    }

    public static class a {
        private String cDJ;

        @ColorInt
        private int cEq;

        @ColorInt
        private int cEr;

        @ColorInt
        private int cEs;
        private ColorStateList cEt;
        private ColorStateList cEu;
        private ButtonStyle cEv;
        private Context mContext;
        private int mStyle;

        private a(Context context, int i) {
            this.mContext = context;
            this.mStyle = i;
        }

        public a mJ(@ColorInt int i) {
            this.cEq = i;
            return this;
        }

        public a mK(@ColorInt int i) {
            this.cEr = i;
            return this;
        }

        public a mL(@ColorInt int i) {
            this.cEs = i;
            return this;
        }

        public a mM(@StringRes int i) {
            return hs(this.mContext.getString(i));
        }

        public a hs(String str) {
            this.cDJ = str;
            return this;
        }

        public a bC(@ColorInt int i, @ColorInt int i2) {
            this.cEt = bcv.bG(i, i2);
            return this;
        }

        public a bD(@ColorInt int i, @ColorInt int i2) {
            this.cEu = bcv.bG(i, i2);
            return this;
        }

        public a a(@NonNull ButtonStyle buttonStyle) {
            this.cEv = buttonStyle;
            return this;
        }

        public Widget aqu() {
            return new Widget(this);
        }
    }

    public static class ButtonStyle implements Parcelable {
        public static final Parcelable.Creator<ButtonStyle> CREATOR = new Parcelable.Creator<ButtonStyle>() { // from class: com.mimikko.mimikkoui.photo_process.album.api.widget.Widget.ButtonStyle.1
            @Override // android.os.Parcelable.Creator
            /* renamed from: B, reason: merged with bridge method [inline-methods] */
            public ButtonStyle createFromParcel(Parcel parcel) {
                return new ButtonStyle(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* renamed from: mN, reason: merged with bridge method [inline-methods] */
            public ButtonStyle[] newArray(int i) {
                return new ButtonStyle[i];
            }
        };
        private int cEw;
        private ColorStateList cEx;
        private Context mContext;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public static a fk(@NonNull Context context) {
            return new a(context, 2);
        }

        public static a fl(@NonNull Context context) {
            return new a(context, 1);
        }

        private ButtonStyle(a aVar) {
            ColorStateList colorStateList;
            this.mContext = aVar.mContext;
            this.cEw = aVar.cEw;
            if (aVar.cEx == null) {
                colorStateList = bcv.bG(ContextCompat.getColor(this.mContext, bbg.e.album_ColorPrimary), ContextCompat.getColor(this.mContext, bbg.e.album_ColorPrimaryDark));
            } else {
                colorStateList = aVar.cEx;
            }
            this.cEx = colorStateList;
        }

        public int aqv() {
            return this.cEw;
        }

        public ColorStateList aqw() {
            return this.cEx;
        }

        protected ButtonStyle(Parcel parcel) {
            this.cEw = parcel.readInt();
            this.cEx = (ColorStateList) parcel.readParcelable(ColorStateList.class.getClassLoader());
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeInt(this.cEw);
            parcel.writeParcelable(this.cEx, i);
        }

        public static class a {
            private int cEw;
            private ColorStateList cEx;
            private Context mContext;

            private a(@NonNull Context context, int i) {
                this.mContext = context;
                this.cEw = i;
            }

            public a bE(@ColorInt int i, @ColorInt int i2) {
                this.cEx = bcv.bG(i, i2);
                return this;
            }

            public ButtonStyle aqx() {
                return new ButtonStyle(this);
            }
        }
    }

    public static Widget fj(Context context) {
        return fh(context).mJ(ContextCompat.getColor(context, bbg.e.album_ColorPrimaryDark)).mK(ContextCompat.getColor(context, bbg.e.album_ColorPrimary)).mL(ContextCompat.getColor(context, bbg.e.album_ColorPrimaryBlack)).bC(ContextCompat.getColor(context, bbg.e.album_WhiteGray), ContextCompat.getColor(context, bbg.e.album_ColorPrimary)).bD(ContextCompat.getColor(context, bbg.e.album_WhiteGray), ContextCompat.getColor(context, bbg.e.album_ColorPrimary)).a(ButtonStyle.fk(context).bE(ContextCompat.getColor(context, bbg.e.album_ColorPrimary), ContextCompat.getColor(context, bbg.e.album_ColorPrimaryDark)).aqx()).aqu();
    }
}
