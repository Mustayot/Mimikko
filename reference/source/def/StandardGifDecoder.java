/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ln
 * 原始类名 : StandardGifDecoder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ln.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.Log;
import def.GifDecoder;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Arrays;
import java.util.Iterator;

/* compiled from: StandardGifDecoder.java */
/* loaded from: classes3.dex */
public class StandardGifDecoder implements GifDecoder {
    private static final String TAG = "ln";
    private static final int awF = 255;
    private static final int axc = 4096;
    private static final int axd = -1;
    private static final int axe = -1;
    private static final int axf = 4;

    @ColorInt
    private static final int axg = 0;
    private byte[] awY;
    private ByteBuffer awZ;
    private lk axa;

    @ColorInt
    private int[] axh;

    @ColorInt
    private final int[] axi;
    private final li.a axj;
    private ll axk;
    private short[] axl;
    private byte[] axm;
    private byte[] axn;
    private byte[] axo;

    @ColorInt
    private int[] axp;
    private int axq;
    private Bitmap axr;
    private boolean axs;
    private int axt;
    private int axu;
    private int axv;

    @Nullable
    private Boolean axw;

    @NonNull
    private Bitmap.Config axx;
    private int status;

    public ln(@NonNull li.a aVar, lk lkVar, ByteBuffer byteBuffer) {
        this(aVar, lkVar, byteBuffer, 1);
    }

    public ln(@NonNull li.a aVar, lk lkVar, ByteBuffer byteBuffer, int i) {
        this(aVar);
        a(lkVar, byteBuffer, i);
    }

    public ln(@NonNull li.a aVar) {
        this.axi = new int[256];
        this.axx = Bitmap.Config.ARGB_8888;
        this.axj = aVar;
        this.axa = new GifHeader();
    }

    @Override // def.li
    public int getWidth() {
        return this.axa.width;
    }

    @Override // def.li
    public int getHeight() {
        return this.axa.height;
    }

    @Override // def.li
    @NonNull
    public ByteBuffer getData() {
        return this.awZ;
    }

    @Override // def.li
    public int getStatus() {
        return this.status;
    }

    @Override // def.li
    public void advance() {
        this.axq = (this.axq + 1) % this.axa.awx;
    }

    @Override // def.li
    public int co(int i) {
        if (i < 0 || i >= this.axa.awx) {
            return -1;
        }
        return this.axa.awz.get(i).delay;
    }

    @Override // def.li
    public int wx() {
        if (this.axa.awx <= 0 || this.axq < 0) {
            return 0;
        }
        return co(this.axq);
    }

    @Override // def.li
    public int getFrameCount() {
        return this.axa.awx;
    }

    @Override // def.li
    public int wy() {
        return this.axq;
    }

    @Override // def.li
    public void wz() {
        this.axq = -1;
    }

    @Override // def.li
    @Deprecated
    public int wA() {
        if (this.axa.awE == -1) {
            return 1;
        }
        return this.axa.awE;
    }

    @Override // def.li
    public int wB() {
        return this.axa.awE;
    }

    @Override // def.li
    public int wC() {
        if (this.axa.awE == -1) {
            return 1;
        }
        if (this.axa.awE == 0) {
            return 0;
        }
        return this.axa.awE + 1;
    }

    @Override // def.li
    public int wD() {
        return this.awZ.limit() + this.axo.length + (this.axp.length * 4);
    }

    @Override // def.li
    @Nullable
    public synchronized Bitmap wE() {
        if (this.axa.awx <= 0 || this.axq < 0) {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Unable to decode frame, frameCount=" + this.axa.awx + ", framePointer=" + this.axq);
            }
            this.status = 1;
        }
        if (this.status != 1 && this.status != 2) {
            this.status = 0;
            if (this.awY == null) {
                this.awY = this.axj.cp(255);
            }
            lj ljVar = this.axa.awz.get(this.axq);
            int i = this.axq - 1;
            lj ljVar2 = i >= 0 ? this.axa.awz.get(i) : null;
            this.axh = ljVar.awt != null ? ljVar.awt : this.axa.aww;
            if (this.axh == null) {
                if (Log.isLoggable(TAG, 3)) {
                    Log.d(TAG, "No valid color table found for frame #" + this.axq);
                }
                this.status = 1;
                return null;
            }
            if (ljVar.awp) {
                System.arraycopy(this.axh, 0, this.axi, 0, this.axh.length);
                this.axh = this.axi;
                this.axh[ljVar.awr] = 0;
            }
            return a(ljVar, ljVar2);
        }
        if (Log.isLoggable(TAG, 3)) {
            Log.d(TAG, "Unable to decode frame, status=" + this.status);
        }
        return null;
    }

    @Override // def.li
    public int a(@Nullable InputStream inputStream, int i) {
        if (inputStream != null) {
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(i > 0 ? i + 4096 : 16384);
                byte[] bArr = new byte[16384];
                while (true) {
                    int read = inputStream.read(bArr, 0, bArr.length);
                    if (read == -1) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr, 0, read);
                }
                byteArrayOutputStream.flush();
                read(byteArrayOutputStream.toByteArray());
            } catch (IOException e) {
                Log.w(TAG, "Error reading data from stream", e);
            }
        } else {
            this.status = 2;
        }
        if (inputStream != null) {
            try {
                inputStream.close();
            } catch (IOException e2) {
                Log.w(TAG, "Error closing stream", e2);
            }
        }
        return this.status;
    }

    @Override // def.li
    public void clear() {
        this.axa = null;
        if (this.axo != null) {
            this.axj.q(this.axo);
        }
        if (this.axp != null) {
            this.axj.g(this.axp);
        }
        if (this.axr != null) {
            this.axj.m(this.axr);
        }
        this.axr = null;
        this.awZ = null;
        this.axw = null;
        if (this.awY != null) {
            this.axj.q(this.awY);
        }
    }

    @Override // def.li
    public synchronized void a(@NonNull lk lkVar, @NonNull byte[] bArr) {
        a(lkVar, ByteBuffer.wrap(bArr));
    }

    @Override // def.li
    public synchronized void a(@NonNull lk lkVar, @NonNull ByteBuffer byteBuffer) {
        a(lkVar, byteBuffer, 1);
    }

    @Override // def.li
    public synchronized void a(@NonNull lk lkVar, @NonNull ByteBuffer byteBuffer, int i) {
        if (i <= 0) {
            throw new IllegalArgumentException("Sample size must be >=0, not: " + i);
        }
        int highestOneBit = Integer.highestOneBit(i);
        this.status = 0;
        this.axa = lkVar;
        this.axq = -1;
        this.awZ = byteBuffer.asReadOnlyBuffer();
        this.awZ.position(0);
        this.awZ.order(ByteOrder.LITTLE_ENDIAN);
        this.axs = false;
        Iterator<lj> it = lkVar.awz.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            } else if (it.next().awq == 3) {
                this.axs = true;
                break;
            }
        }
        this.axt = highestOneBit;
        this.axv = lkVar.width / highestOneBit;
        this.axu = lkVar.height / highestOneBit;
        this.axo = this.axj.cp(lkVar.width * lkVar.height);
        this.axp = this.axj.cq(this.axv * this.axu);
    }

    @NonNull
    private ll wR() {
        if (this.axk == null) {
            this.axk = new GifHeaderParser();
        }
        return this.axk;
    }

    @Override // def.li
    public synchronized int read(@Nullable byte[] bArr) {
        this.axa = wR().r(bArr).wG();
        if (bArr != null) {
            a(this.axa, bArr);
        }
        return this.status;
    }

    @Override // def.li
    public void a(@NonNull Bitmap.Config config) {
        if (config != Bitmap.Config.ARGB_8888 && config != Bitmap.Config.RGB_565) {
            throw new IllegalArgumentException("Unsupported format: " + config + ", must be one of " + Bitmap.Config.ARGB_8888 + " or " + Bitmap.Config.RGB_565);
        }
        this.axx = config;
    }

    private Bitmap a(lj ljVar, lj ljVar2) {
        int[] iArr = this.axp;
        int i = 0;
        if (ljVar2 == null) {
            if (this.axr != null) {
                this.axj.m(this.axr);
            }
            this.axr = null;
            Arrays.fill(iArr, 0);
        }
        if (ljVar2 != null && ljVar2.awq == 3 && this.axr == null) {
            Arrays.fill(iArr, 0);
        }
        if (ljVar2 != null && ljVar2.awq > 0) {
            if (ljVar2.awq == 2) {
                if (!ljVar.awp) {
                    int i2 = this.axa.bgColor;
                    if (ljVar.awt == null || this.axa.awC != ljVar.awr) {
                        i = i2;
                    }
                } else if (this.axq == 0) {
                    this.axw = true;
                }
                int i3 = ljVar2.awn / this.axt;
                int i4 = ljVar2.awl / this.axt;
                int i5 = ljVar2.awm / this.axt;
                int i6 = (i4 * this.axv) + (ljVar2.awk / this.axt);
                int i7 = (i3 * this.axv) + i6;
                while (i6 < i7) {
                    int i8 = i6 + i5;
                    for (int i9 = i6; i9 < i8; i9++) {
                        iArr[i9] = i;
                    }
                    i6 += this.axv;
                }
            } else if (ljVar2.awq == 3 && this.axr != null) {
                this.axr.getPixels(iArr, 0, this.axv, 0, 0, this.axv, this.axu);
            }
        }
        c(ljVar);
        if (ljVar.awo || this.axt != 1) {
            b(ljVar);
        } else {
            a(ljVar);
        }
        if (this.axs && (ljVar.awq == 0 || ljVar.awq == 1)) {
            if (this.axr == null) {
                this.axr = wT();
            }
            this.axr.setPixels(iArr, 0, this.axv, 0, 0, this.axv, this.axu);
        }
        Bitmap wT = wT();
        wT.setPixels(iArr, 0, this.axv, 0, 0, this.axv, this.axu);
        return wT;
    }

    private void a(lj ljVar) {
        lj ljVar2 = ljVar;
        int[] iArr = this.axp;
        int i = ljVar2.awn;
        int i2 = ljVar2.awl;
        int i3 = ljVar2.awm;
        int i4 = ljVar2.awk;
        boolean z = this.axq == 0;
        int i5 = this.axv;
        byte[] bArr = this.axo;
        int[] iArr2 = this.axh;
        int i6 = 0;
        byte b = -1;
        while (i6 < i) {
            int i7 = (i6 + i2) * i5;
            int i8 = i7 + i4;
            int i9 = i8 + i3;
            int i10 = i7 + i5;
            if (i10 < i9) {
                i9 = i10;
            }
            byte b2 = b;
            int i11 = ljVar2.awm * i6;
            int i12 = i8;
            while (i12 < i9) {
                byte b3 = bArr[i11];
                int i13 = i;
                int i14 = b3 & com.liulishuo.filedownloader.model.b.bAr;
                if (i14 != b2) {
                    int i15 = iArr2[i14];
                    if (i15 != 0) {
                        iArr[i12] = i15;
                    } else {
                        b2 = b3;
                    }
                }
                i11++;
                i12++;
                i = i13;
            }
            i6++;
            b = b2;
            ljVar2 = ljVar;
        }
        this.axw = Boolean.valueOf(this.axw == null && z && b != -1);
    }

    private void b(lj ljVar) {
        int i;
        int i2;
        int i3;
        int[] iArr = this.axp;
        int i4 = ljVar.awn / this.axt;
        int i5 = ljVar.awl / this.axt;
        int i6 = ljVar.awm / this.axt;
        int i7 = ljVar.awk / this.axt;
        boolean z = this.axq == 0;
        int i8 = this.axt;
        int i9 = this.axv;
        int i10 = this.axu;
        byte[] bArr = this.axo;
        int[] iArr2 = this.axh;
        Boolean bool = this.axw;
        int i11 = 0;
        int i12 = 0;
        int i13 = 1;
        int i14 = 8;
        while (i12 < i4) {
            if (ljVar.awo) {
                if (i11 >= i4) {
                    i13++;
                    switch (i13) {
                        case 2:
                            i11 = 4;
                            break;
                        case 3:
                            i11 = 2;
                            i14 = 4;
                            break;
                        case 4:
                            i11 = 1;
                            i14 = 2;
                            break;
                    }
                }
                i = i11 + i14;
            } else {
                i = i11;
                i11 = i12;
            }
            int i15 = i11 + i5;
            int i16 = i4;
            boolean z2 = i8 == 1;
            if (i15 < i10) {
                int i17 = i15 * i9;
                int i18 = i17 + i7;
                i2 = i5;
                int i19 = i18 + i6;
                int i20 = i17 + i9;
                if (i20 < i19) {
                    i19 = i20;
                }
                i3 = i6;
                int i21 = i12 * i8 * ljVar.awm;
                if (z2) {
                    for (int i22 = i18; i22 < i19; i22++) {
                        int i23 = iArr2[bArr[i21] & com.liulishuo.filedownloader.model.b.bAr];
                        if (i23 != 0) {
                            iArr[i22] = i23;
                        } else if (z && bool == null) {
                            bool = true;
                        }
                        i21 += i8;
                    }
                } else {
                    int i24 = ((i19 - i18) * i8) + i21;
                    int i25 = i18;
                    while (i25 < i19) {
                        int i26 = i19;
                        int j = j(i21, i24, ljVar.awm);
                        if (j != 0) {
                            iArr[i25] = j;
                        } else if (z && bool == null) {
                            bool = true;
                            i21 += i8;
                            i25++;
                            i19 = i26;
                        }
                        i21 += i8;
                        i25++;
                        i19 = i26;
                    }
                }
            } else {
                i2 = i5;
                i3 = i6;
            }
            i12++;
            i11 = i;
            i4 = i16;
            i5 = i2;
            i6 = i3;
        }
        if (this.axw == null) {
            this.axw = Boolean.valueOf(bool == null ? false : bool.booleanValue());
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:28:0x0069, code lost:
    
        return 0;
     */
    @ColorInt
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private int j(int i, int i2, int i3) {
        int i4 = 0;
        int i5 = 0;
        int i6 = 0;
        int i7 = 0;
        int i8 = 0;
        for (int i9 = i; i9 < this.axt + i && i9 < this.axo.length && i9 < i2; i9++) {
            int i10 = this.axh[this.axo[i9] & com.liulishuo.filedownloader.model.b.bAr];
            if (i10 != 0) {
                i4 += (i10 >> 24) & 255;
                i5 += (i10 >> 16) & 255;
                i6 += (i10 >> 8) & 255;
                i7 += i10 & 255;
                i8++;
            }
        }
        int i11 = i + i3;
        for (int i12 = i11; i12 < this.axt + i11 && i12 < this.axo.length && i12 < i2; i12++) {
            int i13 = this.axh[this.axo[i12] & com.liulishuo.filedownloader.model.b.bAr];
            if (i13 != 0) {
                i4 += (i13 >> 24) & 255;
                i5 += (i13 >> 16) & 255;
                i6 += (i13 >> 8) & 255;
                i7 += i13 & 255;
                i8++;
            }
        }
        return ((i4 / i8) << 24) | ((i5 / i8) << 16) | ((i6 / i8) << 8) | (i7 / i8);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v10 */
    /* JADX WARN: Type inference failed for: r4v11 */
    /* JADX WARN: Type inference failed for: r4v16, types: [short] */
    /* JADX WARN: Type inference failed for: r4v19 */
    /* JADX WARN: Type inference failed for: r4v9 */
    private void c(lj ljVar) {
        int i;
        short s;
        ln lnVar = this;
        if (ljVar != null) {
            lnVar.awZ.position(ljVar.aws);
        }
        int i2 = ljVar == null ? lnVar.axa.width * lnVar.axa.height : ljVar.awn * ljVar.awm;
        if (lnVar.axo == null || lnVar.axo.length < i2) {
            lnVar.axo = lnVar.axj.cp(i2);
        }
        byte[] bArr = lnVar.axo;
        if (lnVar.axl == null) {
            lnVar.axl = new short[4096];
        }
        short[] sArr = lnVar.axl;
        if (lnVar.axm == null) {
            lnVar.axm = new byte[4096];
        }
        byte[] bArr2 = lnVar.axm;
        if (lnVar.axn == null) {
            lnVar.axn = new byte[4097];
        }
        byte[] bArr3 = lnVar.axn;
        int readByte = readByte();
        int i3 = 1 << readByte;
        int i4 = i3 + 1;
        int i5 = i3 + 2;
        int i6 = readByte + 1;
        int i7 = (1 << i6) - 1;
        int i8 = 0;
        for (int i9 = 0; i9 < i3; i9++) {
            sArr[i9] = 0;
            bArr2[i9] = (byte) i9;
        }
        byte[] bArr4 = lnVar.awY;
        int i10 = i6;
        int i11 = i5;
        int i12 = i7;
        int i13 = 0;
        int i14 = 0;
        int i15 = 0;
        int i16 = 0;
        int i17 = 0;
        int i18 = -1;
        int i19 = 0;
        int i20 = 0;
        while (true) {
            if (i8 >= i2) {
                break;
            }
            if (i13 == 0) {
                i13 = wS();
                if (i13 <= 0) {
                    lnVar.status = 3;
                    break;
                }
                i17 = 0;
            }
            i16 += (bArr4[i17] & com.liulishuo.filedownloader.model.b.bAr) << i15;
            i17++;
            i13--;
            int i21 = i15 + 8;
            int i22 = i18;
            int i23 = i19;
            int i24 = i11;
            int i25 = i14;
            int i26 = i8;
            int i27 = i10;
            while (true) {
                if (i21 < i27) {
                    i11 = i24;
                    i18 = i22;
                    i10 = i27;
                    i8 = i26;
                    i14 = i25;
                    i19 = i23;
                    i15 = i21;
                    lnVar = this;
                    break;
                }
                int i28 = i16 & i12;
                i16 >>= i27;
                i21 -= i27;
                if (i28 == i3) {
                    i27 = i6;
                    i24 = i5;
                    i12 = i7;
                    i22 = -1;
                } else {
                    if (i28 == i4) {
                        i18 = i22;
                        i10 = i27;
                        i8 = i26;
                        i14 = i25;
                        i11 = i24;
                        i19 = i23;
                        i15 = i21;
                        break;
                    }
                    if (i22 == -1) {
                        bArr[i25] = bArr2[i28];
                        i25++;
                        i26++;
                        i22 = i28;
                        i23 = i22;
                    } else {
                        int i29 = i24;
                        if (i28 >= i29) {
                            i = i21;
                            bArr3[i20] = (byte) i23;
                            i20++;
                            s = i22;
                        } else {
                            i = i21;
                            s = i28;
                        }
                        while (s >= i3) {
                            bArr3[i20] = bArr2[s];
                            i20++;
                            s = sArr[s];
                        }
                        int i30 = bArr2[s] & com.liulishuo.filedownloader.model.b.bAr;
                        int i31 = i6;
                        byte b = (byte) i30;
                        bArr[i25] = b;
                        i25++;
                        i26++;
                        while (i20 > 0) {
                            i20--;
                            bArr[i25] = bArr3[i20];
                            i25++;
                            i26++;
                        }
                        if (i29 < 4096) {
                            sArr[i29] = (short) i22;
                            bArr2[i29] = b;
                            i29++;
                            if ((i29 & i12) == 0 && i29 < 4096) {
                                i27++;
                                i12 += i29;
                            }
                        }
                        i24 = i29;
                        i22 = i28;
                        i21 = i;
                        i6 = i31;
                        i23 = i30;
                    }
                    lnVar = this;
                }
            }
        }
        Arrays.fill(bArr, i14, i2, (byte) 0);
    }

    private int readByte() {
        return this.awZ.get() & com.liulishuo.filedownloader.model.b.bAr;
    }

    private int wS() {
        int readByte = readByte();
        if (readByte <= 0) {
            return readByte;
        }
        this.awZ.get(this.awY, 0, Math.min(readByte, this.awZ.remaining()));
        return readByte;
    }

    private Bitmap wT() {
        Bitmap a = this.axj.a(this.axv, this.axu, (this.axw == null || this.axw.booleanValue()) ? Bitmap.Config.ARGB_8888 : this.axx);
        a.setHasAlpha(true);
        return a;
    }
}
