package com.tencent.sonic.sdk;

import android.support.annotation.NonNull;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.ref.WeakReference;

/* loaded from: classes2.dex */
public class SonicSessionStream extends InputStream {
    private static final String TAG = "SonicSdk_SonicSessionStream";
    private final WeakReference<Callback> callbackWeakReference;
    private BufferedInputStream memStream;
    private boolean memStreamReadComplete;
    private BufferedInputStream netStream;
    private boolean netStreamReadComplete;
    private ByteArrayOutputStream outputStream;

    public interface Callback {
        void onClose(boolean z, ByteArrayOutputStream byteArrayOutputStream);
    }

    public SonicSessionStream(Callback callback, ByteArrayOutputStream byteArrayOutputStream, BufferedInputStream bufferedInputStream) {
        this.netStreamReadComplete = true;
        this.memStreamReadComplete = true;
        if (bufferedInputStream != null) {
            this.netStream = bufferedInputStream;
            this.netStreamReadComplete = false;
        }
        if (byteArrayOutputStream != null) {
            this.outputStream = byteArrayOutputStream;
            this.memStream = new BufferedInputStream(new ByteArrayInputStream(byteArrayOutputStream.toByteArray()));
            this.memStreamReadComplete = false;
        } else {
            this.outputStream = new ByteArrayOutputStream();
        }
        this.callbackWeakReference = new WeakReference<>(callback);
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (SonicUtils.shouldLog(4)) {
            SonicUtils.log(TAG, 4, "close: memory stream and socket stream, netStreamReadComplete=" + this.netStreamReadComplete + ", memStreamReadComplete=" + this.memStreamReadComplete);
        }
        try {
            try {
                if (this.memStream != null) {
                    this.memStream.close();
                }
                this.memStream = null;
                th = null;
            } catch (Throwable th) {
                th = th;
                SonicUtils.log(TAG, 6, "close memStream error:" + th.getMessage());
                this.memStream = null;
            }
            try {
                try {
                    if (this.netStream != null) {
                        this.netStream.close();
                    }
                } finally {
                    this.netStream = null;
                }
            } catch (Throwable th2) {
                th = th2;
                SonicUtils.log(TAG, 6, "close netStream error:" + th.getMessage());
            }
            Callback callback = this.callbackWeakReference.get();
            if (callback != null) {
                callback.onClose(this.netStreamReadComplete && this.memStreamReadComplete, this.outputStream);
            }
            this.outputStream = null;
            if (th != null) {
                SonicUtils.log(TAG, 6, "throw error:" + th.getMessage());
                if (th instanceof IOException) {
                    throw ((IOException) th);
                }
                throw new IOException(th);
            }
        } catch (Throwable th3) {
            this.memStream = null;
            throw th3;
        }
    }

    @Override // java.io.InputStream
    public synchronized int read() throws IOException {
        int read;
        try {
            read = (this.memStream == null || this.memStreamReadComplete) ? -1 : this.memStream.read();
            if (-1 == read) {
                this.memStreamReadComplete = true;
                if (this.netStream != null && !this.netStreamReadComplete) {
                    read = this.netStream.read();
                    if (-1 != read) {
                        this.outputStream.write(read);
                    } else {
                        this.netStreamReadComplete = true;
                    }
                }
            }
        } catch (Throwable th) {
            SonicUtils.log(TAG, 6, "read error:" + th.getMessage());
            if (th instanceof IOException) {
                throw th;
            }
            throw new IOException(th);
        }
        return read;
    }

    @Override // java.io.InputStream
    public synchronized int read(@NonNull byte[] bArr) throws IOException {
        return read(bArr, 0, bArr.length);
    }

    @Override // java.io.InputStream
    public synchronized int read(@NonNull byte[] bArr, int i, int i2) throws IOException {
        int length = bArr.length;
        if ((i | i2) < 0 || i > length || length - i < i2) {
            throw new ArrayIndexOutOfBoundsException();
        }
        int i3 = 0;
        while (i3 < i2) {
            try {
                int read = read();
                if (read == -1) {
                    if (i3 == 0) {
                        i3 = -1;
                    }
                    return i3;
                }
                bArr[i + i3] = (byte) read;
                i3++;
            } catch (IOException e) {
                if (i3 != 0) {
                    return i3;
                }
                throw e;
            }
        }
        return i2;
    }
}
