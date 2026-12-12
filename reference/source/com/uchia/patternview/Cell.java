package com.uchia.patternview;

import android.os.Parcel;
import android.os.Parcelable;
import def.boa;
import def.bzf;
import def.bzs;
import def.caw;
import def.cka;
import def.ckb;
import java.util.Arrays;
import kotlin.s;

/* compiled from: Cell.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0016\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004\u0018\u0000 .2\u00020\u0001:\u0002./B?\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b\u0012\b\b\u0002\u0010\t\u001a\u00020\b¢\u0006\u0002\u0010\nB\u000f\b\u0016\u0012\u0006\u0010\u000b\u001a\u00020\f¢\u0006\u0002\u0010\rB\u0005¢\u0006\u0002\u0010\u000eJ\b\u0010$\u001a\u00020\u0003H\u0016J\u0013\u0010%\u001a\u00020\b2\b\u0010&\u001a\u0004\u0018\u00010'H\u0096\u0002J\u0006\u0010(\u001a\u00020)J\b\u0010*\u001a\u00020)H\u0016J\u0018\u0010+\u001a\u00020,2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010-\u001a\u00020\u0003H\u0016R\u001c\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0011\u0010\u0012\"\u0004\b\u0013\u0010\u0014R\u001a\u0010\u0004\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0015\u0010\u0016\"\u0004\b\u0017\u0010\u0018R\u001a\u0010\u0007\u001a\u00020\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0019\u0010\u001a\"\u0004\b\u001b\u0010\u001cR\u001a\u0010\t\u001a\u00020\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\u001a\"\u0004\b\u001d\u0010\u001cR\u001a\u0010\u0005\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001e\u0010\u0016\"\u0004\b\u001f\u0010\u0018R\u001a\u0010\u0006\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b \u0010\u0016\"\u0004\b!\u0010\u0018R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\"\u0010\u0016\"\u0004\b#\u0010\u0018¨\u00060"}, aMD = {"Lcom/uchia/patternview/Cell;", "Landroid/os/Parcelable;", "row", "", "column", "offsetX", "offsetY", "dontHit", "", "isSelected", "(IIIIZZ)V", "parcel", "Landroid/os/Parcel;", "(Landroid/os/Parcel;)V", "()V", "clickEvent", "Lcom/uchia/patternview/Cell$ClickListener;", "getClickEvent", "()Lcom/uchia/patternview/Cell$ClickListener;", "setClickEvent", "(Lcom/uchia/patternview/Cell$ClickListener;)V", "getColumn", "()I", "setColumn", "(I)V", "getDontHit", "()Z", "setDontHit", "(Z)V", "setSelected", "getOffsetX", "setOffsetX", "getOffsetY", "setOffsetY", "getRow", "setRow", "describeContents", "equals", "obj", "", "getId", "", "toString", "writeToParcel", "", "flags", "CREATOR", "ClickListener", "patternview_release"}, k = 1)
/* loaded from: classes2.dex */
public final class Cell implements Parcelable {
    public static final a CREATOR = new a(null);
    private boolean cCk;
    private int column;

    @ckb
    private b dAq;
    private int dAr;
    private int dAs;
    private boolean dAt;
    private int row;

    /* compiled from: Cell.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\bf\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&¨\u0006\u0006"}, aMD = {"Lcom/uchia/patternview/Cell$ClickListener;", "", "click", "", "cell", "Lcom/uchia/patternview/Cell;", "patternview_release"}, k = 1)
    public interface b {
        void click(@cka Cell cell);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public Cell() {
    }

    public final void a(@ckb b bVar) {
        this.dAq = bVar;
    }

    @ckb
    public final b aEO() {
        return this.dAq;
    }

    public final int getRow() {
        return this.row;
    }

    public final void qk(int i) {
        this.row = i;
    }

    public final int aEP() {
        return this.column;
    }

    public final void ql(int i) {
        this.column = i;
    }

    public final void qm(int i) {
        this.dAr = i;
    }

    public final int qy() {
        return this.dAr;
    }

    public final void qn(int i) {
        this.dAs = i;
    }

    public final int qz() {
        return this.dAs;
    }

    public final boolean aEQ() {
        return this.dAt;
    }

    public final void fS(boolean z) {
        this.dAt = z;
    }

    public final boolean isSelected() {
        return this.cCk;
    }

    public final void setSelected(boolean z) {
        this.cCk = z;
    }

    public Cell(int i, int i2, int i3, int i4, boolean z, boolean z2) {
        this();
        boa.dBm.ci(i, i2);
        this.row = i;
        this.column = i2;
        this.dAr = i3;
        this.dAs = i4;
        this.dAt = z;
        this.cCk = z2;
    }

    public /* synthetic */ Cell(int i, int i2, int i3, int i4, boolean z, boolean z2, int i5, bzf bzfVar) {
        this(i, i2, (i5 & 4) != 0 ? 0 : i3, (i5 & 8) != 0 ? 0 : i4, (i5 & 16) != 0 ? false : z, (i5 & 32) != 0 ? false : z2);
    }

    @cka
    public final String getId() {
        caw cawVar = caw.dPJ;
        Object[] objArr = {Integer.valueOf(this.row)};
        String format = String.format("%03d", Arrays.copyOf(objArr, objArr.length));
        bzs.f(format, "java.lang.String.format(format, *args)");
        caw cawVar2 = caw.dPJ;
        Object[] objArr2 = {Integer.valueOf(this.column)};
        String format2 = String.format("%03d", Arrays.copyOf(objArr2, objArr2.length));
        bzs.f(format2, "java.lang.String.format(format, *args)");
        return "" + format + '-' + format2;
    }

    @cka
    public String toString() {
        return "(r= " + this.row + "  c= " + this.column + ')';
    }

    public boolean equals(@ckb Object obj) {
        if (!(obj instanceof Cell)) {
            return super.equals(obj);
        }
        Cell cell = (Cell) obj;
        return this.column == cell.column && this.row == cell.row;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(@cka Parcel parcel, int i) {
        bzs.j(parcel, "parcel");
        parcel.writeInt(this.row);
        parcel.writeInt(this.column);
        parcel.writeInt(this.dAr);
        parcel.writeInt(this.dAs);
        parcel.writeByte(this.dAt ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.cCk ? (byte) 1 : (byte) 0);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public Cell(@cka Parcel parcel) {
        this();
        bzs.j(parcel, "parcel");
        this.row = parcel.readInt();
        this.column = parcel.readInt();
        this.dAr = parcel.readInt();
        this.dAs = parcel.readInt();
        byte b2 = (byte) 0;
        this.dAt = parcel.readByte() != b2;
        this.cCk = parcel.readByte() != b2;
    }

    /* compiled from: Cell.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u001d\u0010\u0007\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0016¢\u0006\u0002\u0010\u000b¨\u0006\f"}, aMD = {"Lcom/uchia/patternview/Cell$CREATOR;", "Landroid/os/Parcelable$Creator;", "Lcom/uchia/patternview/Cell;", "()V", "createFromParcel", "parcel", "Landroid/os/Parcel;", "newArray", "", "size", "", "(I)[Lcom/uchia/patternview/Cell;", "patternview_release"}, k = 1)
    public static final class a implements Parcelable.Creator<Cell> {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }

        @Override // android.os.Parcelable.Creator
        @cka
        /* renamed from: L, reason: merged with bridge method [inline-methods] */
        public Cell createFromParcel(@cka Parcel parcel) {
            bzs.j(parcel, "parcel");
            return new Cell(parcel);
        }

        @Override // android.os.Parcelable.Creator
        @cka
        /* renamed from: qo, reason: merged with bridge method [inline-methods] */
        public Cell[] newArray(int i) {
            return new Cell[i];
        }
    }
}
