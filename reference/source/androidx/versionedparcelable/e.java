package androidx.versionedparcelable;

import android.os.BadParcelableException;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.NetworkOnMainThreadException;
import android.os.Parcelable;
import android.support.annotation.NonNull;
import android.support.annotation.RequiresApi;
import android.support.annotation.RestrictTo;
import android.support.v4.util.ArraySet;
import android.util.Size;
import android.util.SizeF;
import android.util.SparseBooleanArray;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.ObjectStreamClass;
import java.io.Serializable;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* compiled from: VersionedParcel.java */
@RestrictTo({RestrictTo.Scope.LIBRARY_GROUP})
/* loaded from: classes.dex */
public abstract class e {
    private static final String TAG = "VersionedParcel";
    private static final int TYPE_STRING = 4;
    private static final int ca = -1;
    private static final int cb = -2;
    private static final int cc = -3;
    private static final int cd = -4;
    private static final int ce = -5;
    private static final int cf = -6;
    private static final int cg = -7;
    private static final int ch = -9;
    private static final int ci = 1;
    private static final int cj = 2;
    private static final int ck = 3;
    private static final int cl = 5;

    public boolean am() {
        return false;
    }

    protected abstract void an();

    protected abstract e ao();

    protected abstract byte[] ap();

    protected abstract <T extends Parcelable> T aq();

    public void b(boolean z, boolean z2) {
    }

    protected abstract void c(Parcelable parcelable);

    protected abstract boolean i(int i);

    protected abstract void j(int i);

    protected abstract boolean readBoolean();

    protected abstract Bundle readBundle();

    protected abstract double readDouble();

    protected abstract float readFloat();

    protected abstract int readInt();

    protected abstract long readLong();

    protected abstract String readString();

    protected abstract IBinder readStrongBinder();

    protected abstract void writeBoolean(boolean z);

    protected abstract void writeBundle(Bundle bundle);

    protected abstract void writeByteArray(byte[] bArr);

    protected abstract void writeByteArray(byte[] bArr, int i, int i2);

    protected abstract void writeDouble(double d);

    protected abstract void writeFloat(float f);

    protected abstract void writeInt(int i);

    protected abstract void writeLong(long j);

    protected abstract void writeString(String str);

    protected abstract void writeStrongBinder(IBinder iBinder);

    protected abstract void writeStrongInterface(IInterface iInterface);

    public void a(IInterface iInterface, int i) {
        j(i);
        writeStrongInterface(iInterface);
    }

    public void a(Bundle bundle, int i) {
        j(i);
        writeBundle(bundle);
    }

    public void b(boolean z, int i) {
        j(i);
        writeBoolean(z);
    }

    public void c(byte[] bArr, int i) {
        j(i);
        writeByteArray(bArr);
    }

    public void a(byte[] bArr, int i, int i2, int i3) {
        j(i3);
        writeByteArray(bArr, i, i2);
    }

    public void c(int i, int i2) {
        j(i2);
        writeInt(i);
    }

    public void c(long j, int i) {
        j(i);
        writeLong(j);
    }

    public void b(float f, int i) {
        j(i);
        writeFloat(f);
    }

    public void b(double d, int i) {
        j(i);
        writeDouble(d);
    }

    public void c(String str, int i) {
        j(i);
        writeString(str);
    }

    public void a(IBinder iBinder, int i) {
        j(i);
        writeStrongBinder(iBinder);
    }

    public void writeParcelable(Parcelable parcelable, int i) {
        j(i);
        c(parcelable);
    }

    public boolean c(boolean z, int i) {
        return !i(i) ? z : readBoolean();
    }

    public int readInt(int i, int i2) {
        return !i(i2) ? i : readInt();
    }

    public long d(long j, int i) {
        return !i(i) ? j : readLong();
    }

    public float c(float f, int i) {
        return !i(i) ? f : readFloat();
    }

    public double c(double d, int i) {
        return !i(i) ? d : readDouble();
    }

    public String d(String str, int i) {
        return !i(i) ? str : readString();
    }

    public IBinder b(IBinder iBinder, int i) {
        return !i(i) ? iBinder : readStrongBinder();
    }

    public byte[] d(byte[] bArr, int i) {
        return !i(i) ? bArr : ap();
    }

    public <T extends Parcelable> T a(T t, int i) {
        return !i(i) ? t : (T) aq();
    }

    public Bundle b(Bundle bundle, int i) {
        return !i(i) ? bundle : readBundle();
    }

    public void c(byte b, int i) {
        j(i);
        writeInt(b);
    }

    @RequiresApi(api = 21)
    public void a(Size size, int i) {
        j(i);
        writeBoolean(size != null);
        if (size != null) {
            writeInt(size.getWidth());
            writeInt(size.getHeight());
        }
    }

    @RequiresApi(api = 21)
    public void a(SizeF sizeF, int i) {
        j(i);
        writeBoolean(sizeF != null);
        if (sizeF != null) {
            writeFloat(sizeF.getWidth());
            writeFloat(sizeF.getHeight());
        }
    }

    public void a(SparseBooleanArray sparseBooleanArray, int i) {
        j(i);
        if (sparseBooleanArray == null) {
            writeInt(-1);
            return;
        }
        int size = sparseBooleanArray.size();
        writeInt(size);
        for (int i2 = 0; i2 < size; i2++) {
            writeInt(sparseBooleanArray.keyAt(i2));
            writeBoolean(sparseBooleanArray.valueAt(i2));
        }
    }

    public void b(boolean[] zArr, int i) {
        j(i);
        writeBooleanArray(zArr);
    }

    protected void writeBooleanArray(boolean[] zArr) {
        if (zArr != null) {
            writeInt(zArr.length);
            for (boolean z : zArr) {
                writeInt(z ? 1 : 0);
            }
            return;
        }
        writeInt(-1);
    }

    public boolean[] c(boolean[] zArr, int i) {
        return !i(i) ? zArr : ar();
    }

    protected boolean[] ar() {
        int readInt = readInt();
        if (readInt < 0) {
            return null;
        }
        boolean[] zArr = new boolean[readInt];
        for (int i = 0; i < readInt; i++) {
            zArr[i] = readInt() != 0;
        }
        return zArr;
    }

    public void a(char[] cArr, int i) {
        j(i);
        if (cArr != null) {
            writeInt(cArr.length);
            for (char c : cArr) {
                writeInt(c);
            }
            return;
        }
        writeInt(-1);
    }

    public char[] b(char[] cArr, int i) {
        if (!i(i)) {
            return cArr;
        }
        int readInt = readInt();
        if (readInt < 0) {
            return null;
        }
        char[] cArr2 = new char[readInt];
        for (int i2 = 0; i2 < readInt; i2++) {
            cArr2[i2] = (char) readInt();
        }
        return cArr2;
    }

    public void b(int[] iArr, int i) {
        j(i);
        writeIntArray(iArr);
    }

    protected void writeIntArray(int[] iArr) {
        if (iArr != null) {
            writeInt(iArr.length);
            for (int i : iArr) {
                writeInt(i);
            }
            return;
        }
        writeInt(-1);
    }

    public int[] c(int[] iArr, int i) {
        return !i(i) ? iArr : as();
    }

    protected int[] as() {
        int readInt = readInt();
        if (readInt < 0) {
            return null;
        }
        int[] iArr = new int[readInt];
        for (int i = 0; i < readInt; i++) {
            iArr[i] = readInt();
        }
        return iArr;
    }

    public void b(long[] jArr, int i) {
        j(i);
        writeLongArray(jArr);
    }

    protected void writeLongArray(long[] jArr) {
        if (jArr != null) {
            writeInt(jArr.length);
            for (long j : jArr) {
                writeLong(j);
            }
            return;
        }
        writeInt(-1);
    }

    public long[] c(long[] jArr, int i) {
        return !i(i) ? jArr : at();
    }

    protected long[] at() {
        int readInt = readInt();
        if (readInt < 0) {
            return null;
        }
        long[] jArr = new long[readInt];
        for (int i = 0; i < readInt; i++) {
            jArr[i] = readLong();
        }
        return jArr;
    }

    public void b(float[] fArr, int i) {
        j(i);
        writeFloatArray(fArr);
    }

    protected void writeFloatArray(float[] fArr) {
        if (fArr != null) {
            writeInt(fArr.length);
            for (float f : fArr) {
                writeFloat(f);
            }
            return;
        }
        writeInt(-1);
    }

    public float[] c(float[] fArr, int i) {
        return !i(i) ? fArr : au();
    }

    protected float[] au() {
        int readInt = readInt();
        if (readInt < 0) {
            return null;
        }
        float[] fArr = new float[readInt];
        for (int i = 0; i < readInt; i++) {
            fArr[i] = readFloat();
        }
        return fArr;
    }

    public void b(double[] dArr, int i) {
        j(i);
        writeDoubleArray(dArr);
    }

    protected void writeDoubleArray(double[] dArr) {
        if (dArr != null) {
            writeInt(dArr.length);
            for (double d : dArr) {
                writeDouble(d);
            }
            return;
        }
        writeInt(-1);
    }

    public double[] c(double[] dArr, int i) {
        return !i(i) ? dArr : av();
    }

    protected double[] av() {
        int readInt = readInt();
        if (readInt < 0) {
            return null;
        }
        double[] dArr = new double[readInt];
        for (int i = 0; i < readInt; i++) {
            dArr[i] = readDouble();
        }
        return dArr;
    }

    public <T> void a(Set<T> set, int i) {
        b((Collection) set, i);
    }

    public <T> void b(List<T> list, int i) {
        b((Collection) list, i);
    }

    private <T> void b(Collection<T> collection, int i) {
        j(i);
        if (collection == null) {
            writeInt(-1);
        }
        int size = collection.size();
        writeInt(size);
        if (size > 0) {
            int j = j((e) collection.iterator().next());
            writeInt(j);
            switch (j) {
                case 1:
                    Iterator<T> it = collection.iterator();
                    while (it.hasNext()) {
                        b((h) it.next());
                    }
                    break;
                case 2:
                    Iterator<T> it2 = collection.iterator();
                    while (it2.hasNext()) {
                        c((Parcelable) it2.next());
                    }
                    break;
                case 3:
                    Iterator<T> it3 = collection.iterator();
                    while (it3.hasNext()) {
                        writeSerializable((Serializable) it3.next());
                    }
                    break;
                case 4:
                    Iterator<T> it4 = collection.iterator();
                    while (it4.hasNext()) {
                        writeString((String) it4.next());
                    }
                    break;
                case 5:
                    Iterator<T> it5 = collection.iterator();
                    while (it5.hasNext()) {
                        writeStrongBinder((IBinder) it5.next());
                    }
                    break;
            }
        }
    }

    public <T> void b(T[] tArr, int i) {
        j(i);
        writeArray(tArr);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Multi-variable type inference failed */
    protected <T> void writeArray(T[] tArr) {
        if (tArr == 0) {
            writeInt(-1);
        }
        int length = tArr.length;
        writeInt(length);
        if (length > 0) {
            int i = 0;
            int j = j((e) tArr[0]);
            writeInt(j);
            switch (j) {
                case 1:
                    while (i < length) {
                        b((h) tArr[i]);
                        i++;
                    }
                    break;
                case 2:
                    while (i < length) {
                        c((Parcelable) tArr[i]);
                        i++;
                    }
                    break;
                case 3:
                    while (i < length) {
                        writeSerializable((Serializable) tArr[i]);
                        i++;
                    }
                    break;
                case 4:
                    while (i < length) {
                        writeString((String) tArr[i]);
                        i++;
                    }
                    break;
                case 5:
                    while (i < length) {
                        writeStrongBinder((IBinder) tArr[i]);
                        i++;
                    }
                    break;
            }
        }
    }

    private <T> int j(T t) {
        if (t instanceof String) {
            return 4;
        }
        if (t instanceof Parcelable) {
            return 2;
        }
        if (t instanceof h) {
            return 1;
        }
        if (t instanceof Serializable) {
            return 3;
        }
        if (t instanceof IBinder) {
            return 5;
        }
        throw new IllegalArgumentException(t.getClass().getName() + " cannot be VersionedParcelled");
    }

    public void a(h hVar, int i) {
        j(i);
        b(hVar);
    }

    protected void b(h hVar) {
        if (hVar == null) {
            writeString(null);
            return;
        }
        c(hVar);
        e ao = ao();
        a(hVar, ao);
        ao.an();
    }

    private void c(h hVar) {
        try {
            writeString(j((Class<? extends h>) hVar.getClass()).getName());
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(hVar.getClass().getSimpleName() + " does not have a Parcelizer", e);
        }
    }

    public void a(Serializable serializable, int i) {
        j(i);
        writeSerializable(serializable);
    }

    private void writeSerializable(Serializable serializable) {
        if (serializable == null) {
            writeString(null);
            return;
        }
        String name = serializable.getClass().getName();
        writeString(name);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            ObjectOutputStream objectOutputStream = new ObjectOutputStream(byteArrayOutputStream);
            objectOutputStream.writeObject(serializable);
            objectOutputStream.close();
            writeByteArray(byteArrayOutputStream.toByteArray());
        } catch (IOException e) {
            throw new RuntimeException("VersionedParcelable encountered IOException writing serializable object (name = " + name + ")", e);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void a(Exception exc, int i) {
        j(i);
        if (exc == 0) {
            writeNoException();
            return;
        }
        int i2 = 0;
        if ((exc instanceof Parcelable) && exc.getClass().getClassLoader() == Parcelable.class.getClassLoader()) {
            i2 = -9;
        } else if (exc instanceof SecurityException) {
            i2 = -1;
        } else if (exc instanceof BadParcelableException) {
            i2 = -2;
        } else if (exc instanceof IllegalArgumentException) {
            i2 = -3;
        } else if (exc instanceof NullPointerException) {
            i2 = -4;
        } else if (exc instanceof IllegalStateException) {
            i2 = -5;
        } else if (exc instanceof NetworkOnMainThreadException) {
            i2 = -6;
        } else if (exc instanceof UnsupportedOperationException) {
            i2 = -7;
        }
        writeInt(i2);
        if (i2 == 0) {
            if (exc instanceof RuntimeException) {
                throw ((RuntimeException) exc);
            }
            throw new RuntimeException(exc);
        }
        writeString(exc.getMessage());
        if (i2 != -9) {
            return;
        }
        c((Parcelable) exc);
    }

    protected void writeNoException() {
        writeInt(0);
    }

    public Exception b(Exception exc, int i) {
        int aw;
        return (i(i) && (aw = aw()) != 0) ? b(aw, readString()) : exc;
    }

    private int aw() {
        return readInt();
    }

    private Exception b(int i, String str) {
        return c(i, str);
    }

    @NonNull
    protected static Throwable getRootCause(@NonNull Throwable th) {
        while (th.getCause() != null) {
            th = th.getCause();
        }
        return th;
    }

    private Exception c(int i, String str) {
        switch (i) {
            case -9:
                return (Exception) aq();
            case com.android.launcher3.util.g.amo /* -8 */:
            default:
                return new RuntimeException("Unknown exception code: " + i + " msg " + str);
            case -7:
                return new UnsupportedOperationException(str);
            case -6:
                return new NetworkOnMainThreadException();
            case -5:
                return new IllegalStateException(str);
            case -4:
                return new NullPointerException(str);
            case -3:
                return new IllegalArgumentException(str);
            case -2:
                return new BadParcelableException(str);
            case -1:
                return new SecurityException(str);
        }
    }

    public byte d(byte b, int i) {
        return !i(i) ? b : (byte) (readInt() & 255);
    }

    @RequiresApi(api = 21)
    public Size b(Size size, int i) {
        if (!i(i)) {
            return size;
        }
        if (readBoolean()) {
            return new Size(readInt(), readInt());
        }
        return null;
    }

    @RequiresApi(api = 21)
    public SizeF b(SizeF sizeF, int i) {
        if (!i(i)) {
            return sizeF;
        }
        if (readBoolean()) {
            return new SizeF(readFloat(), readFloat());
        }
        return null;
    }

    public SparseBooleanArray b(SparseBooleanArray sparseBooleanArray, int i) {
        if (!i(i)) {
            return sparseBooleanArray;
        }
        int readInt = readInt();
        if (readInt < 0) {
            return null;
        }
        SparseBooleanArray sparseBooleanArray2 = new SparseBooleanArray(readInt);
        for (int i2 = 0; i2 < readInt; i2++) {
            sparseBooleanArray2.put(readInt(), readBoolean());
        }
        return sparseBooleanArray2;
    }

    public <T> Set<T> b(Set<T> set, int i) {
        return !i(i) ? set : (Set) a(i, (int) new ArraySet());
    }

    public <T> List<T> c(List<T> list, int i) {
        return !i(i) ? list : (List) a(i, (int) new ArrayList());
    }

    private <T, S extends Collection<T>> S a(int i, S s) {
        int readInt = readInt();
        if (readInt < 0) {
            return null;
        }
        if (readInt != 0) {
            int readInt2 = readInt();
            if (readInt >= 0) {
                switch (readInt2) {
                    case 1:
                        while (readInt > 0) {
                            s.add(ax());
                            readInt--;
                        }
                        break;
                    case 2:
                        while (readInt > 0) {
                            s.add(aq());
                            readInt--;
                        }
                        break;
                    case 3:
                        while (readInt > 0) {
                            s.add(readSerializable());
                            readInt--;
                        }
                        break;
                    case 4:
                        while (readInt > 0) {
                            s.add(readString());
                            readInt--;
                        }
                        break;
                    case 5:
                        while (readInt > 0) {
                            s.add(readStrongBinder());
                            readInt--;
                        }
                        break;
                }
            } else {
                return null;
            }
        }
        return s;
    }

    public <T> T[] c(T[] tArr, int i) {
        return !i(i) ? tArr : (T[]) a(tArr);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    protected <T> T[] a(T[] tArr) {
        int readInt = readInt();
        if (readInt < 0) {
            return null;
        }
        ArrayList arrayList = new ArrayList(readInt);
        if (readInt != 0) {
            int readInt2 = readInt();
            if (readInt >= 0) {
                switch (readInt2) {
                    case 1:
                        while (readInt > 0) {
                            arrayList.add(ax());
                            readInt--;
                        }
                        break;
                    case 2:
                        while (readInt > 0) {
                            arrayList.add(aq());
                            readInt--;
                        }
                        break;
                    case 3:
                        while (readInt > 0) {
                            arrayList.add(readSerializable());
                            readInt--;
                        }
                        break;
                    case 4:
                        while (readInt > 0) {
                            arrayList.add(readString());
                            readInt--;
                        }
                        break;
                    case 5:
                        while (readInt > 0) {
                            arrayList.add(readStrongBinder());
                            readInt--;
                        }
                        break;
                }
            } else {
                return null;
            }
        }
        return (T[]) arrayList.toArray(tArr);
    }

    public <T extends h> T b(T t, int i) {
        return !i(i) ? t : (T) ax();
    }

    protected <T extends h> T ax() {
        String readString = readString();
        if (readString == null) {
            return null;
        }
        return (T) a(readString, ao());
    }

    protected Serializable readSerializable() {
        String readString = readString();
        if (readString == null) {
            return null;
        }
        try {
            return (Serializable) new ObjectInputStream(new ByteArrayInputStream(ap())) { // from class: androidx.versionedparcelable.e.1
                @Override // java.io.ObjectInputStream
                protected Class<?> resolveClass(ObjectStreamClass objectStreamClass) throws IOException, ClassNotFoundException {
                    Class<?> cls = Class.forName(objectStreamClass.getName(), false, getClass().getClassLoader());
                    return cls != null ? cls : super.resolveClass(objectStreamClass);
                }
            }.readObject();
        } catch (IOException e) {
            throw new RuntimeException("VersionedParcelable encountered IOException reading a Serializable object (name = " + readString + ")", e);
        } catch (ClassNotFoundException e2) {
            throw new RuntimeException("VersionedParcelable encountered ClassNotFoundException reading a Serializable object (name = " + readString + ")", e2);
        }
    }

    protected static <T extends h> T a(String str, e eVar) {
        try {
            return (T) Class.forName(str, true, e.class.getClassLoader()).getDeclaredMethod("read", e.class).invoke(null, eVar);
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("VersionedParcel encountered ClassNotFoundException", e);
        } catch (IllegalAccessException e2) {
            throw new RuntimeException("VersionedParcel encountered IllegalAccessException", e2);
        } catch (NoSuchMethodException e3) {
            throw new RuntimeException("VersionedParcel encountered NoSuchMethodException", e3);
        } catch (InvocationTargetException e4) {
            if (e4.getCause() instanceof RuntimeException) {
                throw ((RuntimeException) e4.getCause());
            }
            throw new RuntimeException("VersionedParcel encountered InvocationTargetException", e4);
        }
    }

    protected static <T extends h> void a(T t, e eVar) {
        try {
            d(t).getDeclaredMethod("write", t.getClass(), e.class).invoke(null, t, eVar);
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("VersionedParcel encountered ClassNotFoundException", e);
        } catch (IllegalAccessException e2) {
            throw new RuntimeException("VersionedParcel encountered IllegalAccessException", e2);
        } catch (NoSuchMethodException e3) {
            throw new RuntimeException("VersionedParcel encountered NoSuchMethodException", e3);
        } catch (InvocationTargetException e4) {
            if (e4.getCause() instanceof RuntimeException) {
                throw ((RuntimeException) e4.getCause());
            }
            throw new RuntimeException("VersionedParcel encountered InvocationTargetException", e4);
        }
    }

    private static <T extends h> Class d(T t) throws ClassNotFoundException {
        return j((Class<? extends h>) t.getClass());
    }

    private static Class j(Class<? extends h> cls) throws ClassNotFoundException {
        return Class.forName(String.format("%s.%sParcelizer", cls.getPackage().getName(), cls.getSimpleName()), false, cls.getClassLoader());
    }

    /* compiled from: VersionedParcel.java */
    public static class a extends RuntimeException {
        public a(Throwable th) {
            super(th);
        }
    }
}
