package com.tencent.bugly.proguard;

import android.text.TextUtils;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import com.tencent.bugly.beta.download.BetaReceiver;
import com.tencent.bugly.beta.download.DownloadTask;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.net.ssl.HttpsURLConnection;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class t extends DownloadTask implements Runnable {
    public long k;
    private File l;
    private long m;

    public t(String str, String str2, long j, long j2, String str3) {
        super(str, "", "", str3);
        this.k = 0L;
        this.m = 0L;
        this.l = new File(str2);
        this.b = this.l.getParent();
        this.c = this.l.getName();
        this.e = j;
        this.f = j2;
        getStatus();
    }

    public t(String str, String str2, String str3, String str4) {
        super(str, str2, str3, str4);
        this.k = 0L;
        this.m = 0L;
        getStatus();
    }

    @Override // com.tencent.bugly.beta.download.DownloadTask
    public File getSaveFile() {
        return this.l;
    }

    @Override // com.tencent.bugly.beta.download.DownloadTask
    public void download() {
        if (getStatus() == 1) {
            b();
            return;
        }
        if (getStatus() == 2) {
            return;
        }
        if (getSaveFile() == null || !getSaveFile().exists()) {
            this.e = 0L;
            this.f = 0L;
            this.k = 0L;
        } else {
            this.e = getSaveFile().length();
        }
        if (this.g) {
            com.tencent.bugly.beta.ui.c.a.a(this);
        }
        this.m = System.currentTimeMillis();
        this.i = 2;
        s.a.b.put(getDownloadUrl(), this);
        s.a.a(this);
    }

    @Override // com.tencent.bugly.beta.download.DownloadTask
    public void delete(boolean z) {
        stop();
        if (z) {
            if (getSaveFile() != null && getSaveFile().exists() && !getSaveFile().isDirectory()) {
                getSaveFile().delete();
            }
            p.a.b(this);
        }
        BetaReceiver.netListeners.remove(getDownloadUrl());
        this.c = null;
        this.e = 0L;
        this.f = 0L;
        this.i = 4;
    }

    @Override // com.tencent.bugly.beta.download.DownloadTask
    public void stop() {
        if (this.i != 5) {
            this.i = 3;
        }
    }

    @Override // com.tencent.bugly.beta.download.DownloadTask
    public int getStatus() {
        if (getSaveFile() != null && getSaveFile().exists() && getSaveFile().length() == this.f && !s.a.b.contains(this)) {
            this.e = this.f;
            this.i = 1;
        }
        if (getSaveFile() != null && getSaveFile().exists() && getSaveFile().length() > 0 && getSaveFile().length() < this.f && !s.a.b.contains(this)) {
            this.e = getSaveFile().length();
            this.i = 3;
        }
        if ((getSaveFile() == null || !getSaveFile().exists()) && !s.a.b.contains(this)) {
            this.i = 0;
        }
        return this.i;
    }

    /* JADX WARN: Code restructure failed: missing block: B:37:0x00c5, code lost:
    
        r10 = r9.read(r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x00ca, code lost:
    
        if (r10 == (-1)) goto L132;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x00cc, code lost:
    
        r17.e += r10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x00d8, code lost:
    
        if (r17.e <= r17.f) goto L40;
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x00f5, code lost:
    
        r12 = (r17.e / r17.f) * 100.0f;
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x0105, code lost:
    
        if ((r12 - r4) < 1.0d) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x0107, code lost:
    
        a();
        r4 = r12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x010b, code lost:
    
        r5.write(r0, 0, r10);
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x0112, code lost:
    
        if (getSaveFile() == null) goto L133;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x011c, code lost:
    
        if (getSaveFile().exists() == false) goto L135;
     */
    /* JADX WARN: Code restructure failed: missing block: B:51:0x0122, code lost:
    
        if (getStatus() != 3) goto L136;
     */
    /* JADX WARN: Code restructure failed: missing block: B:53:0x0124, code lost:
    
        r5.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:54:0x0127, code lost:
    
        if (r9 == null) goto L141;
     */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x0129, code lost:
    
        r9.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:58:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:59:0x012d, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:60:0x012e, code lost:
    
        r0.printStackTrace();
     */
    /* JADX WARN: Code restructure failed: missing block: B:61:0x0132, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:62:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:67:0x00da, code lost:
    
        b();
        com.tencent.bugly.proguard.an.e("mSavedLength > mTotalLength,重新下载!", new java.lang.Object[0]);
     */
    /* JADX WARN: Code restructure failed: missing block: B:68:0x00e4, code lost:
    
        r5.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:69:0x00e7, code lost:
    
        if (r9 == null) goto L139;
     */
    /* JADX WARN: Code restructure failed: missing block: B:71:0x00e9, code lost:
    
        r9.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:73:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:74:0x00ed, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:75:0x00ee, code lost:
    
        r0.printStackTrace();
     */
    /* JADX WARN: Code restructure failed: missing block: B:76:0x00f2, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:77:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:79:0x0133, code lost:
    
        b();
     */
    /* JADX WARN: Code restructure failed: missing block: B:80:0x0136, code lost:
    
        r5.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:81:0x0139, code lost:
    
        r0 = r8;
        r5 = r9;
     */
    /* JADX WARN: Code restructure failed: missing block: B:90:0x0141, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:91:0x0142, code lost:
    
        r5 = r9;
     */
    /* JADX WARN: Code restructure failed: missing block: B:96:0x013c, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:97:0x013d, code lost:
    
        r2 = r0;
        r5 = r9;
     */
    /* JADX WARN: Removed duplicated region for block: B:106:? A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:123:0x0172 A[Catch: all -> 0x0189, Exception -> 0x018c, TryCatch #4 {Exception -> 0x018c, blocks: (B:20:0x0099, B:123:0x0172, B:124:0x0175, B:114:0x016a, B:83:0x0178), top: B:113:0x016a }] */
    /* JADX WARN: Removed duplicated region for block: B:94:0x0199 A[Catch: Exception -> 0x01af, TRY_ENTER, TRY_LEAVE, TryCatch #0 {Exception -> 0x01af, blocks: (B:94:0x0199, B:85:0x01ab), top: B:6:0x0013 }] */
    /* JADX WARN: Removed duplicated region for block: B:95:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:99:0x019f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // java.lang.Runnable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void run() {
        int i;
        Throwable th;
        try {
            URL url = new URL(getDownloadUrl());
            RandomAccessFile randomAccessFile = null;
            InputStream inputStream = null;
            int i2 = 0;
            while (true) {
                try {
                    if (i2 >= 3) {
                        break;
                    }
                    i = i2 + 1;
                    try {
                        HttpsURLConnection httpsURLConnection = (HttpsURLConnection) url.openConnection();
                        httpsURLConnection.setConnectTimeout(5000);
                        httpsURLConnection.setRequestMethod("GET");
                        httpsURLConnection.setRequestProperty("Referer", url.toString());
                        httpsURLConnection.setRequestProperty("Charset", "UTF-8");
                        httpsURLConnection.setRequestProperty(HttpHeaders.RANGE, "bytes=" + this.e + "-");
                        httpsURLConnection.setRequestProperty("Connection", "Keep-Alive");
                        httpsURLConnection.connect();
                        this.c = a(httpsURLConnection);
                        File file = new File(this.b);
                        if (!file.exists()) {
                            file.mkdirs();
                        }
                        this.l = new File(file, this.c);
                        if (this.f == 0) {
                            this.f = httpsURLConnection.getContentLength();
                            if (this.f <= 0) {
                                a(2000, "tLen <= 0 ");
                                if (randomAccessFile != null) {
                                    randomAccessFile.close();
                                }
                                if (inputStream != null) {
                                    try {
                                        inputStream.close();
                                        return;
                                    } catch (Exception e) {
                                        e.printStackTrace();
                                        return;
                                    }
                                }
                                return;
                            }
                        }
                        p.a.a(this);
                        InputStream inputStream2 = httpsURLConnection.getInputStream();
                        try {
                            byte[] bArr = new byte[307200];
                            RandomAccessFile randomAccessFile2 = new RandomAccessFile(this.l, "rwd");
                            try {
                                randomAccessFile2.seek(this.e);
                                float f = 0.0f;
                                break;
                            } catch (IOException e2) {
                                e = e2;
                                randomAccessFile = randomAccessFile2;
                                inputStream = inputStream2;
                                try {
                                    e.printStackTrace();
                                    a(2020, e.getMessage());
                                    an.b(t.class, "IOException,stop download!", new Object[0]);
                                    if (randomAccessFile != null) {
                                        try {
                                            try {
                                                randomAccessFile.close();
                                            } catch (Exception e3) {
                                                e = e3;
                                                a(2000, e.getMessage());
                                                e.printStackTrace();
                                                if (inputStream == null) {
                                                    inputStream.close();
                                                }
                                                return;
                                            }
                                        } catch (Throwable th2) {
                                            Throwable th3 = th2;
                                            if (inputStream != null) {
                                                throw th3;
                                            }
                                            try {
                                                inputStream.close();
                                                throw th3;
                                            } catch (Exception e4) {
                                                e4.printStackTrace();
                                                throw th3;
                                            }
                                        }
                                    }
                                    i2 = i;
                                } catch (Throwable th4) {
                                    th = th4;
                                    if (randomAccessFile != null) {
                                        randomAccessFile.close();
                                    }
                                    throw th;
                                }
                            } catch (Throwable th5) {
                                th = th5;
                                randomAccessFile = randomAccessFile2;
                                if (randomAccessFile != null) {
                                }
                                throw th;
                            }
                        } catch (IOException e5) {
                            e = e5;
                        } catch (Throwable th6) {
                            th = th6;
                        }
                    } catch (IOException e6) {
                        e = e6;
                    }
                    i2 = i;
                } catch (Exception e7) {
                    e7.printStackTrace();
                    return;
                }
            }
            if (i2 >= 3) {
                an.b(t.class, "have retry %d times", 3);
            }
            if (inputStream != null) {
                inputStream.close();
            }
        } catch (MalformedURLException e8) {
            an.a(e8.getMessage(), new Object[0]);
            a(com.mimikko.mimikkoui.task.f.cPo, e8.getMessage());
        }
    }

    private String a(HttpURLConnection httpURLConnection) {
        List<String> list;
        try {
        } catch (Exception e) {
            e.printStackTrace();
        }
        if (!TextUtils.isEmpty(this.c)) {
            return this.c;
        }
        Map<String, List<String>> headerFields = httpURLConnection.getHeaderFields();
        if (headerFields != null) {
            for (String str : headerFields.keySet()) {
                if (str != null && (list = headerFields.get(str)) != null) {
                    for (String str2 : list) {
                        if (str2 != null && "content-disposition".equals(str.toLowerCase())) {
                            Matcher matcher = Pattern.compile(".*filename=(.*)").matcher(str2.toLowerCase());
                            if (matcher.find()) {
                                return matcher.group(1);
                            }
                        }
                    }
                }
            }
        }
        String substring = getDownloadUrl().substring(getDownloadUrl().lastIndexOf(47) + 1);
        if (!TextUtils.isEmpty(substring)) {
            return substring;
        }
        return UUID.randomUUID() + ".apk";
    }

    protected void a(int i, String str) {
        this.i = 5;
        com.tencent.bugly.beta.ui.c.a.a();
        s.a.b.remove(getDownloadUrl());
        com.tencent.bugly.beta.utils.e.a(new com.tencent.bugly.beta.global.d(10, this.d, this, Integer.valueOf(i), str));
    }

    protected void a() {
        this.k += System.currentTimeMillis() - this.m;
        p.a.a(this);
        this.m = System.currentTimeMillis();
        com.tencent.bugly.beta.ui.c.a.a();
        com.tencent.bugly.beta.utils.e.a(new com.tencent.bugly.beta.global.d(9, this.d, this));
    }

    protected void b() {
        this.i = 1;
        a();
        s.a.b.remove(getDownloadUrl());
        BetaReceiver.netListeners.remove(getDownloadUrl());
        com.tencent.bugly.beta.utils.e.a(new com.tencent.bugly.beta.global.d(8, this.d, this));
    }

    @Override // com.tencent.bugly.beta.download.DownloadTask
    public long getCostTime() {
        return this.k;
    }
}
