package kotlin.io;

import com.liulishuo.filedownloader.model.FileDownloadModel;
import com.tencent.bugly.beta.tinker.TinkerReport;
import def.atc;
import def.bya;
import def.bzs;
import def.bzt;
import def.cka;
import def.ckb;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.aq;

/* compiled from: Utils.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000<\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\b\f\u001a(\u0010\t\u001a\u00020\u00022\b\b\u0002\u0010\n\u001a\u00020\u00012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0002\u001a(\u0010\r\u001a\u00020\u00022\b\b\u0002\u0010\n\u001a\u00020\u00012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0002\u001a8\u0010\u000e\u001a\u00020\u000f*\u00020\u00022\u0006\u0010\u0010\u001a\u00020\u00022\b\b\u0002\u0010\u0011\u001a\u00020\u000f2\u001a\b\u0002\u0010\u0012\u001a\u0014\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0014\u0012\u0004\u0012\u00020\u00150\u0013\u001a&\u0010\u0016\u001a\u00020\u0002*\u00020\u00022\u0006\u0010\u0010\u001a\u00020\u00022\b\b\u0002\u0010\u0011\u001a\u00020\u000f2\b\b\u0002\u0010\u0017\u001a\u00020\u0018\u001a\n\u0010\u0019\u001a\u00020\u000f*\u00020\u0002\u001a\u0012\u0010\u001a\u001a\u00020\u000f*\u00020\u00022\u0006\u0010\u001b\u001a\u00020\u0002\u001a\u0012\u0010\u001a\u001a\u00020\u000f*\u00020\u00022\u0006\u0010\u001b\u001a\u00020\u0001\u001a\n\u0010\u001c\u001a\u00020\u0002*\u00020\u0002\u001a\u001d\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u00020\u001d*\b\u0012\u0004\u0012\u00020\u00020\u001dH\u0002¢\u0006\u0002\b\u001e\u001a\u0011\u0010\u001c\u001a\u00020\u001f*\u00020\u001fH\u0002¢\u0006\u0002\b\u001e\u001a\u0012\u0010 \u001a\u00020\u0002*\u00020\u00022\u0006\u0010!\u001a\u00020\u0002\u001a\u0014\u0010\"\u001a\u0004\u0018\u00010\u0002*\u00020\u00022\u0006\u0010!\u001a\u00020\u0002\u001a\u0012\u0010#\u001a\u00020\u0002*\u00020\u00022\u0006\u0010!\u001a\u00020\u0002\u001a\u0012\u0010$\u001a\u00020\u0002*\u00020\u00022\u0006\u0010%\u001a\u00020\u0002\u001a\u0012\u0010$\u001a\u00020\u0002*\u00020\u00022\u0006\u0010%\u001a\u00020\u0001\u001a\u0012\u0010&\u001a\u00020\u0002*\u00020\u00022\u0006\u0010%\u001a\u00020\u0002\u001a\u0012\u0010&\u001a\u00020\u0002*\u00020\u00022\u0006\u0010%\u001a\u00020\u0001\u001a\u0012\u0010'\u001a\u00020\u000f*\u00020\u00022\u0006\u0010\u001b\u001a\u00020\u0002\u001a\u0012\u0010'\u001a\u00020\u000f*\u00020\u00022\u0006\u0010\u001b\u001a\u00020\u0001\u001a\u0012\u0010(\u001a\u00020\u0001*\u00020\u00022\u0006\u0010!\u001a\u00020\u0002\u001a\u001b\u0010)\u001a\u0004\u0018\u00010\u0001*\u00020\u00022\u0006\u0010!\u001a\u00020\u0002H\u0002¢\u0006\u0002\b*\"\u0015\u0010\u0000\u001a\u00020\u0001*\u00020\u00028F¢\u0006\u0006\u001a\u0004\b\u0003\u0010\u0004\"\u0015\u0010\u0005\u001a\u00020\u0001*\u00020\u00028F¢\u0006\u0006\u001a\u0004\b\u0006\u0010\u0004\"\u0015\u0010\u0007\u001a\u00020\u0001*\u00020\u00028F¢\u0006\u0006\u001a\u0004\b\b\u0010\u0004¨\u0006+"}, aMD = {"extension", "", "Ljava/io/File;", "getExtension", "(Ljava/io/File;)Ljava/lang/String;", "invariantSeparatorsPath", "getInvariantSeparatorsPath", "nameWithoutExtension", "getNameWithoutExtension", "createTempDir", "prefix", "suffix", "directory", "createTempFile", "copyRecursively", "", "target", "overwrite", "onError", "Lkotlin/Function2;", "Ljava/io/IOException;", "Lkotlin/io/OnErrorAction;", "copyTo", "bufferSize", "", "deleteRecursively", "endsWith", "other", "normalize", "", "normalize$FilesKt__UtilsKt", "Lkotlin/io/FilePathComponents;", "relativeTo", "base", "relativeToOrNull", "relativeToOrSelf", "resolve", "relative", "resolveSibling", "startsWith", "toRelativeString", "toRelativeStringOrNull", "toRelativeStringOrNull$FilesKt__UtilsKt", "kotlin-stdlib"}, aME = "kotlin/io/FilesKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class p extends o {
    @cka
    public static /* synthetic */ File a(String str, String str2, File file, int i, Object obj) {
        if ((i & 1) != 0) {
            str = "tmp";
        }
        if ((i & 2) != 0) {
            str2 = (String) null;
        }
        if ((i & 4) != 0) {
            file = (File) null;
        }
        return l.a(str, str2, file);
    }

    @cka
    public static final File a(@cka String str, @ckb String str2, @ckb File file) {
        bzs.j(str, "prefix");
        File createTempFile = File.createTempFile(str, str2, file);
        createTempFile.delete();
        if (createTempFile.mkdir()) {
            bzs.f(createTempFile, "dir");
            return createTempFile;
        }
        throw new IOException("Unable to create temporary directory " + createTempFile + '.');
    }

    @cka
    public static /* synthetic */ File b(String str, String str2, File file, int i, Object obj) {
        if ((i & 1) != 0) {
            str = "tmp";
        }
        if ((i & 2) != 0) {
            str2 = (String) null;
        }
        if ((i & 4) != 0) {
            file = (File) null;
        }
        return l.createTempFile(str, str2, file);
    }

    @cka
    public static final File createTempFile(@cka String str, @ckb String str2, @ckb File file) {
        bzs.j(str, "prefix");
        File createTempFile = File.createTempFile(str, str2, file);
        bzs.f(createTempFile, "File.createTempFile(prefix, suffix, directory)");
        return createTempFile;
    }

    @cka
    public static final String aq(@cka File file) {
        bzs.j(file, "$receiver");
        String name = file.getName();
        bzs.f(name, "name");
        return kotlin.text.p.d(name, '.', "");
    }

    @cka
    public static final String ar(@cka File file) {
        bzs.j(file, "$receiver");
        if (File.separatorChar != '/') {
            String path = file.getPath();
            bzs.f(path, FileDownloadModel.bzY);
            return kotlin.text.p.a(path, File.separatorChar, '/', false, 4, (Object) null);
        }
        String path2 = file.getPath();
        bzs.f(path2, FileDownloadModel.bzY);
        return path2;
    }

    @cka
    public static final String as(@cka File file) {
        bzs.j(file, "$receiver");
        String name = file.getName();
        bzs.f(name, "name");
        return kotlin.text.p.d(name, ".", (String) null, 2, (Object) null);
    }

    @cka
    public static final String c(@cka File file, @cka File file2) {
        bzs.j(file, "$receiver");
        bzs.j(file2, "base");
        String g = g(file, file2);
        if (g != null) {
            return g;
        }
        throw new IllegalArgumentException("this and base files have different roots: " + file + " and " + file2 + '.');
    }

    @cka
    public static final File d(@cka File file, @cka File file2) {
        bzs.j(file, "$receiver");
        bzs.j(file2, "base");
        return new File(l.c(file, file2));
    }

    @cka
    public static final File e(@cka File file, @cka File file2) {
        bzs.j(file, "$receiver");
        bzs.j(file2, "base");
        String g = g(file, file2);
        return g != null ? new File(g) : file;
    }

    @ckb
    public static final File f(@cka File file, @cka File file2) {
        bzs.j(file, "$receiver");
        bzs.j(file2, "base");
        String g = g(file, file2);
        if (g != null) {
            return new File(g);
        }
        return null;
    }

    private static final String g(@cka File file, File file2) {
        h a2 = a(l.ak(file));
        h a3 = a(l.ak(file2));
        if (!bzs.n(a2.aOi(), a3.aOi())) {
            return null;
        }
        int size = a3.getSize();
        int size2 = a2.getSize();
        int i = 0;
        int min = Math.min(size2, size);
        while (i < min && bzs.n(a2.aOj().get(i), a3.aOj().get(i))) {
            i++;
        }
        StringBuilder sb = new StringBuilder();
        int i2 = size - 1;
        if (i2 >= i) {
            while (!bzs.n(a3.aOj().get(i2).getName(), "..")) {
                sb.append("..");
                if (i2 != i) {
                    sb.append(File.separatorChar);
                }
                if (i2 != i) {
                    i2--;
                }
            }
            return null;
        }
        if (i < size2) {
            if (i < size) {
                sb.append(File.separatorChar);
            }
            String str = File.separator;
            bzs.f(str, "File.separator");
            kotlin.collections.t.a(kotlin.collections.t.d(a2.aOj(), i), sb, str, null, null, 0, null, null, TinkerReport.KEY_APPLIED_INFO_CORRUPTED, null);
        }
        return sb.toString();
    }

    @cka
    public static /* synthetic */ File a(File file, File file2, boolean z, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = false;
        }
        if ((i2 & 4) != 0) {
            i = 8192;
        }
        return l.a(file, file2, z, i);
    }

    @cka
    public static final File a(@cka File file, @cka File file2, boolean z, int i) {
        bzs.j(file, "$receiver");
        bzs.j(file2, "target");
        if (!file.exists()) {
            throw new r(file, null, "The source file doesn't exist.", 2, null);
        }
        if (file2.exists()) {
            boolean z2 = true;
            if (z && file2.delete()) {
                z2 = false;
            }
            if (z2) {
                throw new g(file, file2, "The destination file already exists.");
            }
        }
        if (file.isDirectory()) {
            if (!file2.mkdirs()) {
                throw new i(file, file2, "Failed to create target directory.");
            }
        } else {
            File parentFile = file2.getParentFile();
            if (parentFile != null) {
                parentFile.mkdirs();
            }
            Throwable th = (Throwable) null;
            try {
                FileInputStream fileInputStream = new FileInputStream(file);
                FileOutputStream fileOutputStream = new FileOutputStream(file2);
                th = (Throwable) null;
                try {
                    kotlin.io.b.b(fileInputStream, fileOutputStream, i);
                    c.a(fileOutputStream, th);
                } finally {
                }
            } finally {
            }
        }
        return file2;
    }

    /* compiled from: Utils.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0014\n\u0000\n\u0002\u0010\u0001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\n¢\u0006\u0002\b\u0006"}, aMD = {"<anonymous>", "", "<anonymous parameter 0>", "Ljava/io/File;", com.umeng.analytics.pro.b.ao, "Ljava/io/IOException;", "invoke"}, k = 3)
    static final class a extends bzt implements bya {
        public static final a INSTANCE = new a();

        a() {
            super(2);
        }

        @Override // def.bya
        @cka
        public final Void invoke(@cka File file, @cka IOException iOException) {
            bzs.j(file, "<anonymous parameter 0>");
            bzs.j(iOException, com.umeng.analytics.pro.b.ao);
            throw iOException;
        }
    }

    public static /* synthetic */ boolean a(File file, File file2, boolean z, bya byaVar, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        if ((i & 4) != 0) {
            byaVar = a.INSTANCE;
        }
        return l.a(file, file2, z, (bya<? super File, ? super IOException, ? extends OnErrorAction>) byaVar);
    }

    /* JADX WARN: Removed duplicated region for block: B:41:0x00b5 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:42:0x00a3 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final boolean a(@cka File file, @cka File file2, boolean z, @cka bya<? super File, ? super IOException, ? extends OnErrorAction> byaVar) {
        boolean z2;
        bzs.j(file, "$receiver");
        bzs.j(file2, "target");
        bzs.j(byaVar, "onError");
        if (!file.exists()) {
            return byaVar.invoke(file, new r(file, null, "The source file doesn't exist.", 2, null)) != OnErrorAction.TERMINATE;
        }
        try {
            Iterator<File> it = l.ao(file).c(new b(byaVar)).iterator();
            while (it.hasNext()) {
                File next = it.next();
                if (!next.exists()) {
                    if (byaVar.invoke(next, new r(next, null, "The source file doesn't exist.", 2, null)) == OnErrorAction.TERMINATE) {
                        return false;
                    }
                } else {
                    File file3 = new File(file2, l.c(next, file));
                    if (file3.exists() && (!next.isDirectory() || !file3.isDirectory())) {
                        if (z) {
                            if (file3.isDirectory()) {
                                if (!l.at(file3)) {
                                }
                                z2 = false;
                            } else {
                                if (!file3.delete()) {
                                }
                                z2 = false;
                            }
                            if (!z2) {
                                if (byaVar.invoke(file3, new g(next, file3, "The destination file already exists.")) == OnErrorAction.TERMINATE) {
                                    return false;
                                }
                            }
                        }
                        z2 = true;
                        if (!z2) {
                        }
                    }
                    if (next.isDirectory()) {
                        file3.mkdirs();
                    } else if (l.a(next, file3, z, 0, 4, (Object) null).length() != next.length() && byaVar.invoke(next, new IOException("Source file wasn't copied completely, length of destination file differs.")) == OnErrorAction.TERMINATE) {
                        return false;
                    }
                }
            }
            return true;
        } catch (t unused) {
            return false;
        }
    }

    /* compiled from: Utils.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\n¢\u0006\u0002\b\u0006"}, aMD = {"<anonymous>", "", atc.b, "Ljava/io/File;", atc.a, "Ljava/io/IOException;", "invoke"}, k = 3)
    static final class b extends bzt implements bya<File, IOException, aq> {
        final /* synthetic */ bya $onError;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        b(bya byaVar) {
            super(2);
            this.$onError = byaVar;
        }

        @Override // def.bya
        public /* bridge */ /* synthetic */ aq invoke(File file, IOException iOException) {
            invoke2(file, iOException);
            return aq.dNh;
        }

        /* renamed from: invoke, reason: avoid collision after fix types in other method */
        public final void invoke2(@cka File file, @cka IOException iOException) {
            bzs.j(file, atc.b);
            bzs.j(iOException, atc.a);
            if (((OnErrorAction) this.$onError.invoke(file, iOException)) == OnErrorAction.TERMINATE) {
                throw new t(file);
            }
        }
    }

    public static final boolean at(@cka File file) {
        bzs.j(file, "$receiver");
        while (true) {
            boolean z = true;
            for (File file2 : l.ap(file)) {
                if (file2.delete() || !file2.exists()) {
                    if (z) {
                        break;
                    }
                }
                z = false;
            }
            return z;
        }
    }

    public static final boolean h(@cka File file, @cka File file2) {
        bzs.j(file, "$receiver");
        bzs.j(file2, "other");
        h ak = l.ak(file);
        h ak2 = l.ak(file2);
        if (!(!bzs.n(ak.aOi(), ak2.aOi())) && ak.getSize() >= ak2.getSize()) {
            return ak.aOj().subList(0, ak2.getSize()).equals(ak2.aOj());
        }
        return false;
    }

    public static final boolean o(@cka File file, @cka String str) {
        bzs.j(file, "$receiver");
        bzs.j(str, "other");
        return l.h(file, new File(str));
    }

    public static final boolean i(@cka File file, @cka File file2) {
        bzs.j(file, "$receiver");
        bzs.j(file2, "other");
        h ak = l.ak(file);
        h ak2 = l.ak(file2);
        if (ak2.aOh()) {
            return bzs.n(file, file2);
        }
        int size = ak.getSize() - ak2.getSize();
        if (size < 0) {
            return false;
        }
        return ak.aOj().subList(size, ak.getSize()).equals(ak2.aOj());
    }

    public static final boolean p(@cka File file, @cka String str) {
        bzs.j(file, "$receiver");
        bzs.j(str, "other");
        return l.i(file, new File(str));
    }

    @cka
    public static final File au(@cka File file) {
        bzs.j(file, "$receiver");
        h ak = l.ak(file);
        File aOi = ak.aOi();
        List<File> cg = cg(ak.aOj());
        String str = File.separator;
        bzs.f(str, "File.separator");
        return l.q(aOi, kotlin.collections.t.a(cg, str, null, null, 0, null, null, 62, null));
    }

    private static final h a(@cka h hVar) {
        return new h(hVar.aOi(), cg(hVar.aOj()));
    }

    private static final List<File> cg(@cka List<? extends File> list) {
        ArrayList arrayList = new ArrayList(list.size());
        for (File file : list) {
            String name = file.getName();
            if (name != null) {
                int hashCode = name.hashCode();
                if (hashCode != 46) {
                    if (hashCode == 1472 && name.equals("..")) {
                        if (arrayList.isEmpty() || !(!bzs.n(((File) kotlin.collections.t.ca(arrayList)).getName(), ".."))) {
                            arrayList.add(file);
                        } else {
                            arrayList.remove(arrayList.size() - 1);
                        }
                    }
                } else if (name.equals(".")) {
                }
            }
            arrayList.add(file);
        }
        return arrayList;
    }

    @cka
    public static final File j(@cka File file, @cka File file2) {
        bzs.j(file, "$receiver");
        bzs.j(file2, "relative");
        if (l.aj(file2)) {
            return file2;
        }
        String file3 = file.toString();
        bzs.f(file3, "baseName");
        String str = file3;
        if ((str.length() == 0) || kotlin.text.p.b((CharSequence) str, File.separatorChar, false, 2, (Object) null)) {
            return new File(file3 + file2);
        }
        return new File(file3 + File.separatorChar + file2);
    }

    @cka
    public static final File q(@cka File file, @cka String str) {
        bzs.j(file, "$receiver");
        bzs.j(str, "relative");
        return l.j(file, new File(str));
    }

    @cka
    public static final File k(@cka File file, @cka File file2) {
        bzs.j(file, "$receiver");
        bzs.j(file2, "relative");
        h ak = l.ak(file);
        return l.j(l.j(ak.aOi(), ak.getSize() == 0 ? new File("..") : ak.cy(0, ak.getSize() - 1)), file2);
    }

    @cka
    public static final File r(@cka File file, @cka String str) {
        bzs.j(file, "$receiver");
        bzs.j(str, "relative");
        return l.k(file, new File(str));
    }
}
