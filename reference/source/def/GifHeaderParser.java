/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ll
 * 原始类名 : GifHeaderParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ll.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.Log;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Arrays;

/* compiled from: GifHeaderParser.java */
/* loaded from: classes3.dex */
public class GifHeaderParser {
    private static final String TAG = "GifHeaderParser";
    private static final int awF = 255;
    private static final int awG = 44;
    private static final int awH = 33;
    private static final int awI = 59;
    private static final int awJ = 249;
    private static final int awK = 255;
    private static final int awL = 254;
    private static final int awM = 1;
    private static final int awN = 28;
    private static final int awO = 2;
    private static final int awP = 1;
    private static final int awQ = 128;
    private static final int awR = 64;
    private static final int awS = 7;
    private static final int awT = 128;
    private static final int awU = 7;
    static final int awV = 2;
    static final int awW = 10;
    private static final int awX = 256;
    private ByteBuffer awZ;
    private lk axa;
    private final byte[] awY = new byte[256];
    private int axb = 0;

    public ll e(@NonNull ByteBuffer byteBuffer) {
        reset();
        this.awZ = byteBuffer.asReadOnlyBuffer();
        this.awZ.position(0);
        this.awZ.order(ByteOrder.LITTLE_ENDIAN);
        return this;
    }

    public ll r(@Nullable byte[] bArr) {
        if (bArr != null) {
            e(ByteBuffer.wrap(bArr));
        } else {
            this.awZ = null;
            this.axa.status = 2;
        }
        return this;
    }

    public void clear() {
        this.awZ = null;
        this.axa = null;
    }

    private void reset() {
        this.awZ = null;
        Arrays.fill(this.awY, (byte) 0);
        this.axa = new GifHeader();
        this.axb = 0;
    }

    @NonNull
    public lk wG() {
        if (this.awZ == null) {
            throw new IllegalStateException("You must call setData() before parseHeader()");
        }
        if (wQ()) {
            return this.axa;
        }
        readHeader();
        if (!wQ()) {
            wH();
            if (this.axa.awx < 0) {
                this.axa.status = 1;
            }
        }
        return this.axa;
    }

    public boolean isAnimated() {
        readHeader();
        if (!wQ()) {
            cr(2);
        }
        return this.axa.awx > 1;
    }

    private void wH() {
        cr(Integer.MAX_VALUE);
    }

    private void cr(int i) {
        boolean z = false;
        while (!z && !wQ() && this.axa.awx <= i) {
            int read = read();
            if (read == 33) {
                int read2 = read();
                if (read2 != 1) {
                    if (read2 == awJ) {
                        this.axa.awy = new GifFrame();
                        wI();
                    } else {
                        switch (read2) {
                            case 254:
                                wN();
                                break;
                            case 255:
                                wO();
                                StringBuilder sb = new StringBuilder();
                                for (int i2 = 0; i2 < 11; i2++) {
                                    sb.append((char) this.awY[i2]);
                                }
                                if (sb.toString().equals("NETSCAPE2.0")) {
                                    wK();
                                    break;
                                } else {
                                    wN();
                                    break;
                                }
                            default:
                                wN();
                                break;
                        }
                    }
                } else {
                    wN();
                }
            } else if (read == 44) {
                if (this.axa.awy == null) {
                    this.axa.awy = new GifFrame();
                }
                wJ();
            } else if (read != 59) {
                this.axa.status = 1;
            } else {
                z = true;
            }
        }
    }

    private void wI() {
        read();
        int read = read();
        this.axa.awy.awq = (read & 28) >> 2;
        if (this.axa.awy.awq == 0) {
            this.axa.awy.awq = 1;
        }
        this.axa.awy.awp = (read & 1) != 0;
        int wP = wP();
        if (wP < 2) {
            wP = 10;
        }
        this.axa.awy.delay = wP * 10;
        this.axa.awy.awr = read();
        read();
    }

    private void wJ() {
        this.axa.awy.awk = wP();
        this.axa.awy.awl = wP();
        this.axa.awy.awm = wP();
        this.axa.awy.awn = wP();
        int read = read();
        boolean z = (read & 128) != 0;
        int pow = (int) Math.pow(2.0d, (read & 7) + 1);
        this.axa.awy.awo = (read & 64) != 0;
        if (z) {
            this.axa.awy.awt = cs(pow);
        } else {
            this.axa.awy.awt = null;
        }
        this.axa.awy.aws = this.awZ.position();
        wM();
        if (wQ()) {
            return;
        }
        this.axa.awx++;
        this.axa.awz.add(this.axa.awy);
    }

    private void wK() {
        do {
            wO();
            if (this.awY[0] == 1) {
                this.axa.awE = (this.awY[1] & com.liulishuo.filedownloader.model.b.bAr) | ((this.awY[2] & com.liulishuo.filedownloader.model.b.bAr) << 8);
            }
            if (this.axb <= 0) {
                return;
            }
        } while (!wQ());
    }

    private void readHeader() {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 6; i++) {
            sb.append((char) read());
        }
        if (!sb.toString().startsWith("GIF")) {
            this.axa.status = 1;
            return;
        }
        wL();
        if (!this.axa.awA || wQ()) {
            return;
        }
        this.axa.aww = cs(this.axa.awB);
        this.axa.bgColor = this.axa.aww[this.axa.awC];
    }

    private void wL() {
        this.axa.width = wP();
        this.axa.height = wP();
        this.axa.awA = (read() & 128) != 0;
        this.axa.awB = (int) Math.pow(2.0d, (r0 & 7) + 1);
        this.axa.awC = read();
        this.axa.awD = read();
    }

    @Nullable
    private int[] cs(int i) {
        int[] iArr;
        byte[] bArr = new byte[i * 3];
        try {
            this.awZ.get(bArr);
            iArr = new int[256];
            int i2 = 0;
            int i3 = 0;
            while (i2 < i) {
                int i4 = i3 + 1;
                try {
                    int i5 = i4 + 1;
                    int i6 = i5 + 1;
                    int i7 = i2 + 1;
                    iArr[i2] = ((bArr[i3] & com.liulishuo.filedownloader.model.b.bAr) << 16) | (-16777216) | ((bArr[i4] & com.liulishuo.filedownloader.model.b.bAr) << 8) | (bArr[i5] & com.liulishuo.filedownloader.model.b.bAr);
                    i3 = i6;
                    i2 = i7;
                } catch (BufferUnderflowException e) {
                    e = e;
                    if (Log.isLoggable(TAG, 3)) {
                        Log.d(TAG, "Format Error Reading Color Table", e);
                    }
                    this.axa.status = 1;
                    return iArr;
                }
            }
        } catch (BufferUnderflowException e2) {
            e = e2;
            iArr = null;
        }
        return iArr;
    }

    private void wM() {
        read();
        wN();
    }

    private void wN() {
        int read;
        do {
            read = read();
            this.awZ.position(Math.min(this.awZ.position() + read, this.awZ.limit()));
        } while (read > 0);
    }

    private void wO() {
        this.axb = read();
        if (this.axb > 0) {
            int i = 0;
            int i2 = 0;
            while (i < this.axb) {
                try {
                    i2 = this.axb - i;
                    this.awZ.get(this.awY, i, i2);
                    i += i2;
                } catch (Exception e) {
                    if (Log.isLoggable(TAG, 3)) {
                        Log.d(TAG, "Error Reading Block n: " + i + " count: " + i2 + " blockSize: " + this.axb, e);
                    }
                    this.axa.status = 1;
                    return;
                }
            }
        }
    }

    private int read() {
        try {
            return this.awZ.get() & com.liulishuo.filedownloader.model.b.bAr;
        } catch (Exception unused) {
            this.axa.status = 1;
            return 0;
        }
    }

    private int wP() {
        return this.awZ.getShort();
    }

    private boolean wQ() {
        return this.axa.status != 0;
    }
}
