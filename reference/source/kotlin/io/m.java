package kotlin.io;

import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.bzs;
import def.cka;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.an;

/* compiled from: FilePathComponents.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000$\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\u001a\u0011\u0010\u000b\u001a\u00020\f*\u00020\bH\u0002¢\u0006\u0002\b\r\u001a\u001c\u0010\u000e\u001a\u00020\u0002*\u00020\u00022\u0006\u0010\u000f\u001a\u00020\f2\u0006\u0010\u0010\u001a\u00020\fH\u0000\u001a\f\u0010\u0011\u001a\u00020\u0012*\u00020\u0002H\u0000\"\u0015\u0010\u0000\u001a\u00020\u0001*\u00020\u00028F¢\u0006\u0006\u001a\u0004\b\u0000\u0010\u0003\"\u0018\u0010\u0004\u001a\u00020\u0002*\u00020\u00028@X\u0080\u0004¢\u0006\u0006\u001a\u0004\b\u0005\u0010\u0006\"\u0018\u0010\u0007\u001a\u00020\b*\u00020\u00028@X\u0080\u0004¢\u0006\u0006\u001a\u0004\b\t\u0010\n¨\u0006\u0013"}, aMD = {"isRooted", "", "Ljava/io/File;", "(Ljava/io/File;)Z", "root", "getRoot", "(Ljava/io/File;)Ljava/io/File;", "rootName", "", "getRootName", "(Ljava/io/File;)Ljava/lang/String;", "getRootLength", "", "getRootLength$FilesKt__FilePathComponentsKt", "subPath", "beginIndex", "endIndex", "toComponents", "Lkotlin/io/FilePathComponents;", "kotlin-stdlib"}, aME = "kotlin/io/FilesKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class m {
    private static final int mY(@cka String str) {
        int a;
        String str2 = str;
        int a2 = kotlin.text.p.a((CharSequence) str2, File.separatorChar, 0, false, 4, (Object) null);
        if (a2 == 0) {
            if (str.length() <= 1 || str.charAt(1) != File.separatorChar || (a = kotlin.text.p.a((CharSequence) str2, File.separatorChar, 2, false, 4, (Object) null)) < 0) {
                return 1;
            }
            int a3 = kotlin.text.p.a((CharSequence) str2, File.separatorChar, a + 1, false, 4, (Object) null);
            return a3 >= 0 ? a3 + 1 : str.length();
        }
        if (a2 > 0 && str.charAt(a2 - 1) == ':') {
            return a2 + 1;
        }
        if (a2 == -1 && kotlin.text.p.b((CharSequence) str2, ':', false, 2, (Object) null)) {
            return str.length();
        }
        return 0;
    }

    @cka
    public static final String ah(@cka File file) {
        bzs.j(file, "$receiver");
        String path = file.getPath();
        bzs.f(path, FileDownloadModel.bzY);
        String path2 = file.getPath();
        bzs.f(path2, FileDownloadModel.bzY);
        int mY = mY(path2);
        if (path == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        String substring = path.substring(0, mY);
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return substring;
    }

    @cka
    public static final File ai(@cka File file) {
        bzs.j(file, "$receiver");
        return new File(l.ah(file));
    }

    public static final boolean aj(@cka File file) {
        bzs.j(file, "$receiver");
        String path = file.getPath();
        bzs.f(path, FileDownloadModel.bzY);
        return mY(path) > 0;
    }

    @cka
    public static final h ak(@cka File file) {
        ArrayList arrayList;
        bzs.j(file, "$receiver");
        String path = file.getPath();
        bzs.f(path, FileDownloadModel.bzY);
        int mY = mY(path);
        String substring = path.substring(0, mY);
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        String substring2 = path.substring(mY);
        bzs.f(substring2, "(this as java.lang.String).substring(startIndex)");
        String str = substring2;
        if (str.length() == 0) {
            arrayList = kotlin.collections.t.emptyList();
        } else {
            List b = kotlin.text.p.b((CharSequence) str, new char[]{File.separatorChar}, false, 0, 6, (Object) null);
            ArrayList arrayList2 = new ArrayList(kotlin.collections.t.a(b, 10));
            Iterator it = b.iterator();
            while (it.hasNext()) {
                arrayList2.add(new File((String) it.next()));
            }
            arrayList = arrayList2;
        }
        return new h(new File(substring), arrayList);
    }

    @cka
    public static final File a(@cka File file, int i, int i2) {
        bzs.j(file, "$receiver");
        return l.ak(file).cy(i, i2);
    }
}
