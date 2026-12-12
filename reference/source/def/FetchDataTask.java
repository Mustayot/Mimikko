/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aoj
 * 原始类名 : FetchDataTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aoj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.SystemClock;
import java.io.IOException;
import java.io.InputStream;

/* compiled from: FetchDataTask.java */
/* loaded from: classes3.dex */
public class FetchDataTask {
    static final int BUFFER_SIZE = 4096;
    private final int bxC;
    private final long bxK;
    long bxL;
    private final long bxM;
    private final any bxT;
    private final aok byD;
    private final int byF;
    private final boolean byc;
    private final aoh bza;
    private final anv bzb;
    private aow bzc;
    private volatile long bzd;
    private volatile long bze;
    private final long contentLength;
    private final String path;
    private volatile boolean paused;

    public void pause() {
        this.paused = true;
    }

    private aoj(anv anvVar, aoe aoeVar, aoh aohVar, int i, int i2, boolean z, aok aokVar, String str) {
        this.bzd = 0L;
        this.bze = 0L;
        this.byD = aokVar;
        this.path = str;
        this.bzb = anvVar;
        this.byc = z;
        this.bza = aohVar;
        this.byF = i2;
        this.bxC = i;
        this.bxT = aof.TO().TQ();
        this.bxK = aoeVar.bxK;
        this.bxM = aoeVar.bxM;
        this.bxL = aoeVar.bxL;
        this.contentLength = aoeVar.contentLength;
    }

    /* JADX WARN: Code restructure failed: missing block: B:86:0x01fb, code lost:
    
        throw new def.aon();
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void run() throws IOException, IllegalAccessException, IllegalArgumentException, aol {
        Throwable th;
        aow aowVar;
        if (this.paused) {
            return;
        }
        long c = apf.c(this.byF, this.bzb);
        if (c == -1) {
            c = apf.i(this.bzb);
        }
        char c2 = 1;
        int i = 0;
        if (c == 0) {
            throw new FileDownloadGiveUpRetryException(apf.h("there isn't any content need to download on %d-%d with the content-length is 0", Integer.valueOf(this.bxC), Integer.valueOf(this.byF)));
        }
        if (this.contentLength > 0 && c != this.contentLength) {
            throw new FileDownloadGiveUpRetryException(apf.h("require %s with contentLength(%d), but the backend response contentLength is %d on downloadId[%d]-connectionIndex[%d], please ask your backend dev to fix such problem.", this.bxM == -1 ? apf.h("range[%d-)", Long.valueOf(this.bxL)) : apf.h("range[%d-%d)", Long.valueOf(this.bxL), Long.valueOf(this.bxM)), Long.valueOf(this.contentLength), Long.valueOf(c), Integer.valueOf(this.bxC), Integer.valueOf(this.byF)));
        }
        long j = this.bxL;
        InputStream inputStream = null;
        try {
            boolean TT = aof.TO().TT();
            if (this.bza != null && !TT) {
                throw new IllegalAccessException("can't using multi-download when the output stream can't support seek");
            }
            aowVar = apf.eb(this.path);
            try {
                this.bzc = aowVar;
                if (TT) {
                    aowVar.seek(this.bxL);
                }
                if (apc.bBo) {
                    apc.c(this, "start fetch(%d): range [%d, %d), seek to[%d]", Integer.valueOf(this.byF), Long.valueOf(this.bxK), Long.valueOf(this.bxM), Long.valueOf(this.bxL));
                }
                InputStream inputStream2 = this.bzb.getInputStream();
                try {
                    byte[] bArr = new byte[4096];
                    if (this.paused) {
                        if (inputStream2 != null) {
                            try {
                                inputStream2.close();
                            } catch (IOException e) {
                                e.printStackTrace();
                            }
                        }
                        if (aowVar != null) {
                            try {
                                sync();
                            } finally {
                            }
                        }
                        if (aowVar != null) {
                            try {
                                aowVar.close();
                                return;
                            } catch (IOException e2) {
                                e2.printStackTrace();
                                return;
                            }
                        }
                        return;
                    }
                    while (true) {
                        int read = inputStream2.read(bArr);
                        if (read == -1) {
                            if (inputStream2 != null) {
                                try {
                                    inputStream2.close();
                                } catch (IOException e3) {
                                    e3.printStackTrace();
                                }
                            }
                            if (aowVar != null) {
                                try {
                                    sync();
                                } finally {
                                    if (aowVar == null) {
                                        throw th;
                                    }
                                    try {
                                        aowVar.close();
                                        throw th;
                                    } catch (IOException e4) {
                                        e4.printStackTrace();
                                    }
                                }
                            }
                            if (aowVar != null) {
                                try {
                                    aowVar.close();
                                } catch (IOException e5) {
                                    e5.printStackTrace();
                                }
                            }
                            long j2 = this.bxL - j;
                            if (c == -1 || c == j2) {
                                this.byD.a(this.bza, this.bxK, this.bxM);
                                return;
                            }
                            Object[] objArr = new Object[6];
                            objArr[i] = Long.valueOf(j2);
                            objArr[c2] = Long.valueOf(c);
                            objArr[2] = Long.valueOf(this.bxK);
                            objArr[3] = Long.valueOf(this.bxM);
                            objArr[4] = Long.valueOf(this.bxL);
                            objArr[5] = Long.valueOf(j);
                            throw new FileDownloadGiveUpRetryException(apf.h("fetched length[%d] != content length[%d], range[%d, %d) offset[%d] fetch begin offset[%d]", objArr));
                        }
                        aowVar.write(bArr, i, read);
                        long j3 = read;
                        this.bxL += j3;
                        this.byD.bL(j3);
                        Uv();
                        if (this.paused) {
                            if (inputStream2 != null) {
                                try {
                                    inputStream2.close();
                                } catch (IOException e6) {
                                    e6.printStackTrace();
                                }
                            }
                            if (aowVar != null) {
                                try {
                                    sync();
                                } finally {
                                }
                            }
                            if (aowVar != null) {
                                try {
                                    aowVar.close();
                                    return;
                                } catch (IOException e7) {
                                    e7.printStackTrace();
                                    return;
                                }
                            }
                            return;
                        }
                        if (this.byc && apf.VG()) {
                            break;
                        }
                        c2 = 1;
                        i = 0;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    inputStream = inputStream2;
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (IOException e8) {
                            e8.printStackTrace();
                        }
                    }
                    if (aowVar != null) {
                        try {
                            sync();
                        } finally {
                            if (aowVar == null) {
                                throw th;
                            }
                            try {
                                aowVar.close();
                                throw th;
                            } catch (IOException e9) {
                                e9.printStackTrace();
                            }
                        }
                    }
                    if (aowVar == null) {
                        throw th;
                    }
                    try {
                        aowVar.close();
                        throw th;
                    } catch (IOException e10) {
                        e10.printStackTrace();
                        throw th;
                    }
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (Throwable th4) {
            th = th4;
            aowVar = null;
        }
    }

    private void Uv() {
        long elapsedRealtime = SystemClock.elapsedRealtime();
        if (apf.r(this.bxL - this.bzd, elapsedRealtime - this.bze)) {
            sync();
            this.bzd = this.bxL;
            this.bze = elapsedRealtime;
        }
    }

    private void sync() {
        boolean z;
        long uptimeMillis = SystemClock.uptimeMillis();
        try {
            this.bzc.Vt();
            z = true;
        } catch (IOException e) {
            if (apc.bBo) {
                apc.c(this, "Because of the system cannot guarantee that all the buffers have been synchronized with physical media, or write to filefailed, we just not flushAndSync process to database too %s", e);
            }
            z = false;
        }
        if (z) {
            if (this.byF >= 0) {
                this.bxT.a(this.bxC, this.byF, this.bxL);
            } else {
                this.byD.Ud();
            }
            if (apc.bBo) {
                apc.c(this, "require flushAndSync id[%d] index[%d] offset[%d], consume[%d]", Integer.valueOf(this.bxC), Integer.valueOf(this.byF), Long.valueOf(this.bxL), Long.valueOf(SystemClock.uptimeMillis() - uptimeMillis));
            }
        }
    }

    /* compiled from: FetchDataTask.java */
    public static class R {
        Boolean bwh;
        Integer bxH;
        aoe bxI;
        aok byD;
        Integer byH;
        anv bzb;
        aoh bzf;
        String path;

        public a e(anv anvVar) {
            this.bzb = anvVar;
            return this;
        }

        public a c(aoe aoeVar) {
            this.bxI = aoeVar;
            return this;
        }

        public a b(aok aokVar) {
            this.byD = aokVar;
            return this;
        }

        public a dC(String str) {
            this.path = str;
            return this;
        }

        public a co(boolean z) {
            this.bwh = Boolean.valueOf(z);
            return this;
        }

        public a a(aoh aohVar) {
            this.bzf = aohVar;
            return this;
        }

        public a iz(int i) {
            this.byH = Integer.valueOf(i);
            return this;
        }

        public a iA(int i) {
            this.bxH = Integer.valueOf(i);
            return this;
        }

        public aoj Uw() throws IllegalArgumentException {
            if (this.bwh == null || this.bzb == null || this.bxI == null || this.byD == null || this.path == null || this.bxH == null || this.byH == null) {
                throw new IllegalArgumentException();
            }
            return new FetchDataTask(this.bzb, this.bxI, this.bzf, this.bxH.intValue(), this.byH.intValue(), this.bwh.booleanValue(), this.byD, this.path);
        }
    }
}
