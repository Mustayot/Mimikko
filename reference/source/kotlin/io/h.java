package kotlin.io;

import def.bzs;
import def.cka;
import java.io.File;
import java.util.List;

/* compiled from: FilePathComponents.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\r\b\u0080\b\u0018\u00002\u00020\u0001B\u001d\b\u0000\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\u0002\u0010\u0006J\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u0017\u001a\b\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J#\u0010\u0018\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0001J\u0013\u0010\u0019\u001a\u00020\b2\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u0013HÖ\u0001J\u0016\u0010\u001c\u001a\u00020\u00032\u0006\u0010\u001d\u001a\u00020\u00132\u0006\u0010\u001e\u001a\u00020\u0013J\t\u0010\u001f\u001a\u00020\rHÖ\u0001R\u0011\u0010\u0007\u001a\u00020\b8F¢\u0006\u0006\u001a\u0004\b\u0007\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\f\u001a\u00020\r8F¢\u0006\u0006\u001a\u0004\b\u000e\u0010\u000fR\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0012\u001a\u00020\u00138F¢\u0006\u0006\u001a\u0004\b\u0014\u0010\u0015¨\u0006 "}, aMD = {"Lkotlin/io/FilePathComponents;", "", "root", "Ljava/io/File;", "segments", "", "(Ljava/io/File;Ljava/util/List;)V", "isRooted", "", "()Z", "getRoot", "()Ljava/io/File;", "rootName", "", "getRootName", "()Ljava/lang/String;", "getSegments", "()Ljava/util/List;", "size", "", "getSize", "()I", "component1", "component2", "copy", "equals", "other", "hashCode", "subPath", "beginIndex", "endIndex", "toString", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
public final class h {

    @cka
    private final File dOP;

    @cka
    private final List<File> dOQ;

    /* JADX WARN: Multi-variable type inference failed */
    @cka
    public static /* synthetic */ h a(h hVar, File file, List list, int i, Object obj) {
        if ((i & 1) != 0) {
            file = hVar.dOP;
        }
        if ((i & 2) != 0) {
            list = hVar.dOQ;
        }
        return hVar.a(file, list);
    }

    @cka
    public final h a(@cka File file, @cka List<? extends File> list) {
        bzs.j(file, "root");
        bzs.j(list, "segments");
        return new h(file, list);
    }

    @cka
    public final File aOk() {
        return this.dOP;
    }

    @cka
    public final List<File> aOl() {
        return this.dOQ;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof h)) {
            return false;
        }
        h hVar = (h) obj;
        return bzs.n(this.dOP, hVar.dOP) && bzs.n(this.dOQ, hVar.dOQ);
    }

    public int hashCode() {
        File file = this.dOP;
        int hashCode = (file != null ? file.hashCode() : 0) * 31;
        List<File> list = this.dOQ;
        return hashCode + (list != null ? list.hashCode() : 0);
    }

    public String toString() {
        return "FilePathComponents(root=" + this.dOP + ", segments=" + this.dOQ + ")";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public h(@cka File file, @cka List<? extends File> list) {
        bzs.j(file, "root");
        bzs.j(list, "segments");
        this.dOP = file;
        this.dOQ = list;
    }

    @cka
    public final File aOi() {
        return this.dOP;
    }

    @cka
    public final List<File> aOj() {
        return this.dOQ;
    }

    @cka
    public final String aOg() {
        String path = this.dOP.getPath();
        bzs.f(path, "root.path");
        return path;
    }

    public final boolean aOh() {
        String path = this.dOP.getPath();
        bzs.f(path, "root.path");
        return path.length() > 0;
    }

    public final int getSize() {
        return this.dOQ.size();
    }

    @cka
    public final File cy(int i, int i2) {
        if (i < 0 || i > i2 || i2 > getSize()) {
            throw new IllegalArgumentException();
        }
        List<File> subList = this.dOQ.subList(i, i2);
        String str = File.separator;
        bzs.f(str, "File.separator");
        return new File(kotlin.collections.t.a(subList, str, null, null, 0, null, null, 62, null));
    }
}
