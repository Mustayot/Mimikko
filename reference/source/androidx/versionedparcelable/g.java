package androidx.versionedparcelable;

import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcelable;
import android.support.annotation.RestrictTo;
import android.support.v4.internal.view.SupportMenu;
import android.util.SparseArray;
import androidx.versionedparcelable.e;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.Charset;
import java.util.Set;

/* compiled from: VersionedParcelStream.java */
@RestrictTo({RestrictTo.Scope.LIBRARY})
/* loaded from: classes.dex */
class g extends e {
    private static final int TYPE_BOOLEAN = 5;
    private static final int TYPE_FLOAT = 13;
    private static final int TYPE_NULL = 0;
    private static final int TYPE_STRING = 3;
    private static final Charset UTF_16 = Charset.forName("UTF-16");
    private static final int cA = 9;
    private static final int cB = 10;
    private static final int cC = 11;
    private static final int cD = 12;
    private static final int cE = 14;
    private static final int cu = 1;
    private static final int cv = 2;
    private static final int cw = 4;
    private static final int cx = 6;
    private static final int cy = 7;
    private static final int cz = 8;
    private final DataInputStream cF;
    private final DataOutputStream cG;
    private final SparseArray<b> cH = new SparseArray<>();
    private DataInputStream cI;
    private DataOutputStream cJ;
    private a cK;
    private boolean cL;

    @Override // androidx.versionedparcelable.e
    public boolean am() {
        return true;
    }

    @Override // androidx.versionedparcelable.e
    public <T extends Parcelable> T aq() {
        return null;
    }

    @Override // androidx.versionedparcelable.e
    public IBinder readStrongBinder() {
        return null;
    }

    public g(InputStream inputStream, OutputStream outputStream) {
        this.cF = inputStream != null ? new DataInputStream(inputStream) : null;
        this.cG = outputStream != null ? new DataOutputStream(outputStream) : null;
        this.cI = this.cF;
        this.cJ = this.cG;
    }

    @Override // androidx.versionedparcelable.e
    public void b(boolean z, boolean z2) {
        if (!z) {
            throw new RuntimeException("Serialization of this object is not allowed");
        }
        this.cL = z2;
    }

    @Override // androidx.versionedparcelable.e
    public void an() {
        if (this.cK != null) {
            try {
                if (this.cK.cM.size() != 0) {
                    this.cK.ay();
                }
                this.cK = null;
            } catch (IOException e) {
                throw new e.a(e);
            }
        }
    }

    @Override // androidx.versionedparcelable.e
    protected e ao() {
        return new g(this.cI, this.cJ);
    }

    @Override // androidx.versionedparcelable.e
    public boolean i(int i) {
        b bVar = this.cH.get(i);
        if (bVar != null) {
            this.cH.remove(i);
            this.cI = bVar.cQ;
            return true;
        }
        while (true) {
            try {
                int readInt = this.cF.readInt();
                int i2 = readInt & SupportMenu.USER_MASK;
                if (i2 == 65535) {
                    i2 = this.cF.readInt();
                }
                b bVar2 = new b((readInt >> 16) & SupportMenu.USER_MASK, i2, this.cF);
                if (bVar2.cO == i) {
                    this.cI = bVar2.cQ;
                    return true;
                }
                this.cH.put(bVar2.cO, bVar2);
            } catch (IOException unused) {
                return false;
            }
        }
    }

    @Override // androidx.versionedparcelable.e
    public void j(int i) {
        an();
        this.cK = new a(i, this.cG);
        this.cJ = this.cK.cN;
    }

    @Override // androidx.versionedparcelable.e
    public void writeByteArray(byte[] bArr) {
        try {
            if (bArr != null) {
                this.cJ.writeInt(bArr.length);
                this.cJ.write(bArr);
            } else {
                this.cJ.writeInt(-1);
            }
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public void writeByteArray(byte[] bArr, int i, int i2) {
        try {
            if (bArr != null) {
                this.cJ.writeInt(i2);
                this.cJ.write(bArr, i, i2);
            } else {
                this.cJ.writeInt(-1);
            }
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public void writeInt(int i) {
        try {
            this.cJ.writeInt(i);
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public void writeLong(long j) {
        try {
            this.cJ.writeLong(j);
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public void writeFloat(float f) {
        try {
            this.cJ.writeFloat(f);
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public void writeDouble(double d) {
        try {
            this.cJ.writeDouble(d);
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public void writeString(String str) {
        try {
            if (str != null) {
                byte[] bytes = str.getBytes(UTF_16);
                this.cJ.writeInt(bytes.length);
                this.cJ.write(bytes);
            } else {
                this.cJ.writeInt(-1);
            }
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public void writeBoolean(boolean z) {
        try {
            this.cJ.writeBoolean(z);
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public void writeStrongBinder(IBinder iBinder) {
        if (!this.cL) {
            throw new RuntimeException("Binders cannot be written to an OutputStream");
        }
    }

    @Override // androidx.versionedparcelable.e
    public void c(Parcelable parcelable) {
        if (!this.cL) {
            throw new RuntimeException("Parcelables cannot be written to an OutputStream");
        }
    }

    @Override // androidx.versionedparcelable.e
    public void writeStrongInterface(IInterface iInterface) {
        if (!this.cL) {
            throw new RuntimeException("Binders cannot be written to an OutputStream");
        }
    }

    @Override // androidx.versionedparcelable.e
    public int readInt() {
        try {
            return this.cI.readInt();
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public long readLong() {
        try {
            return this.cI.readLong();
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public float readFloat() {
        try {
            return this.cI.readFloat();
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public double readDouble() {
        try {
            return this.cI.readDouble();
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public String readString() {
        try {
            int readInt = this.cI.readInt();
            if (readInt <= 0) {
                return null;
            }
            byte[] bArr = new byte[readInt];
            this.cI.readFully(bArr);
            return new String(bArr, UTF_16);
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public byte[] ap() {
        try {
            int readInt = this.cI.readInt();
            if (readInt <= 0) {
                return null;
            }
            byte[] bArr = new byte[readInt];
            this.cI.readFully(bArr);
            return bArr;
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public boolean readBoolean() {
        try {
            return this.cI.readBoolean();
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public void writeBundle(Bundle bundle) {
        try {
            if (bundle != null) {
                Set<String> keySet = bundle.keySet();
                this.cJ.writeInt(keySet.size());
                for (String str : keySet) {
                    writeString(str);
                    writeObject(bundle.get(str));
                }
                return;
            }
            this.cJ.writeInt(-1);
        } catch (IOException e) {
            throw new e.a(e);
        }
    }

    @Override // androidx.versionedparcelable.e
    public Bundle readBundle() {
        int readInt = readInt();
        if (readInt < 0) {
            return null;
        }
        Bundle bundle = new Bundle();
        for (int i = 0; i < readInt; i++) {
            a(readInt(), readString(), bundle);
        }
        return bundle;
    }

    private void writeObject(Object obj) {
        if (obj == null) {
            writeInt(0);
            return;
        }
        if (obj instanceof Bundle) {
            writeInt(1);
            writeBundle((Bundle) obj);
            return;
        }
        if (obj instanceof String) {
            writeInt(3);
            writeString((String) obj);
            return;
        }
        if (obj instanceof String[]) {
            writeInt(4);
            writeArray((String[]) obj);
            return;
        }
        if (obj instanceof Boolean) {
            writeInt(5);
            writeBoolean(((Boolean) obj).booleanValue());
            return;
        }
        if (obj instanceof boolean[]) {
            writeInt(6);
            writeBooleanArray((boolean[]) obj);
            return;
        }
        if (obj instanceof Double) {
            writeInt(7);
            writeDouble(((Double) obj).doubleValue());
            return;
        }
        if (obj instanceof double[]) {
            writeInt(8);
            writeDoubleArray((double[]) obj);
            return;
        }
        if (obj instanceof Integer) {
            writeInt(9);
            writeInt(((Integer) obj).intValue());
            return;
        }
        if (obj instanceof int[]) {
            writeInt(10);
            writeIntArray((int[]) obj);
            return;
        }
        if (obj instanceof Long) {
            writeInt(11);
            writeLong(((Long) obj).longValue());
            return;
        }
        if (obj instanceof long[]) {
            writeInt(12);
            writeLongArray((long[]) obj);
            return;
        }
        if (obj instanceof Float) {
            writeInt(13);
            writeFloat(((Float) obj).floatValue());
        } else if (obj instanceof float[]) {
            writeInt(14);
            writeFloatArray((float[]) obj);
        } else {
            throw new IllegalArgumentException("Unsupported type " + obj.getClass());
        }
    }

    private void a(int i, String str, Bundle bundle) {
        switch (i) {
            case 0:
                bundle.putParcelable(str, null);
                return;
            case 1:
                bundle.putBundle(str, readBundle());
                return;
            case 2:
                bundle.putBundle(str, readBundle());
                return;
            case 3:
                bundle.putString(str, readString());
                return;
            case 4:
                bundle.putStringArray(str, (String[]) a(new String[0]));
                return;
            case 5:
                bundle.putBoolean(str, readBoolean());
                return;
            case 6:
                bundle.putBooleanArray(str, ar());
                return;
            case 7:
                bundle.putDouble(str, readDouble());
                return;
            case 8:
                bundle.putDoubleArray(str, av());
                return;
            case 9:
                bundle.putInt(str, readInt());
                return;
            case 10:
                bundle.putIntArray(str, as());
                return;
            case 11:
                bundle.putLong(str, readLong());
                return;
            case 12:
                bundle.putLongArray(str, at());
                return;
            case 13:
                bundle.putFloat(str, readFloat());
                return;
            case 14:
                bundle.putFloatArray(str, au());
                return;
            default:
                throw new RuntimeException("Unknown type " + i);
        }
    }

    /* compiled from: VersionedParcelStream.java */
    private static class a {
        final ByteArrayOutputStream cM = new ByteArrayOutputStream();
        final DataOutputStream cN = new DataOutputStream(this.cM);
        private final int cO;
        private final DataOutputStream cP;

        a(int i, DataOutputStream dataOutputStream) {
            this.cO = i;
            this.cP = dataOutputStream;
        }

        void ay() throws IOException {
            this.cN.flush();
            int size = this.cM.size();
            this.cP.writeInt((this.cO << 16) | (size >= 65535 ? SupportMenu.USER_MASK : size));
            if (size >= 65535) {
                this.cP.writeInt(size);
            }
            this.cM.writeTo(this.cP);
        }
    }

    /* compiled from: VersionedParcelStream.java */
    private static class b {
        final int cO;
        final DataInputStream cQ;
        private final int mSize;

        b(int i, int i2, DataInputStream dataInputStream) throws IOException {
            this.mSize = i2;
            this.cO = i;
            byte[] bArr = new byte[this.mSize];
            dataInputStream.readFully(bArr);
            this.cQ = new DataInputStream(new ByteArrayInputStream(bArr));
        }
    }
}
