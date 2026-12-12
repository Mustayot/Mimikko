package com.umeng.commonsdk.proguard;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* compiled from: TIOStreamTransport.java */
/* loaded from: classes2.dex */
public class aw extends ay {
    protected InputStream a;
    protected OutputStream b;

    @Override // com.umeng.commonsdk.proguard.ay
    public boolean a() {
        return true;
    }

    @Override // com.umeng.commonsdk.proguard.ay
    public void b() throws az {
    }

    protected aw() {
        this.a = null;
        this.b = null;
    }

    public aw(InputStream inputStream) {
        this.a = null;
        this.b = null;
        this.a = inputStream;
    }

    public aw(OutputStream outputStream) {
        this.a = null;
        this.b = null;
        this.b = outputStream;
    }

    public aw(InputStream inputStream, OutputStream outputStream) {
        this.a = null;
        this.b = null;
        this.a = inputStream;
        this.b = outputStream;
    }

    @Override // com.umeng.commonsdk.proguard.ay
    public void c() {
        if (this.a != null) {
            try {
                this.a.close();
            } catch (IOException e) {
                e.printStackTrace();
            }
            this.a = null;
        }
        if (this.b != null) {
            try {
                this.b.close();
            } catch (IOException e2) {
                e2.printStackTrace();
            }
            this.b = null;
        }
    }

    @Override // com.umeng.commonsdk.proguard.ay
    public int a(byte[] bArr, int i, int i2) throws az {
        if (this.a == null) {
            throw new az(1, "Cannot read from null inputStream");
        }
        try {
            int read = this.a.read(bArr, i, i2);
            if (read >= 0) {
                return read;
            }
            throw new az(4);
        } catch (IOException e) {
            throw new az(0, e);
        }
    }

    @Override // com.umeng.commonsdk.proguard.ay
    public void b(byte[] bArr, int i, int i2) throws az {
        if (this.b == null) {
            throw new az(1, "Cannot write to null outputStream");
        }
        try {
            this.b.write(bArr, i, i2);
        } catch (IOException e) {
            throw new az(0, e);
        }
    }

    @Override // com.umeng.commonsdk.proguard.ay
    public void d() throws az {
        if (this.b == null) {
            throw new az(1, "Cannot flush null outputStream");
        }
        try {
            this.b.flush();
        } catch (IOException e) {
            throw new az(0, e);
        }
    }
}
