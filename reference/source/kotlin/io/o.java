package kotlin.io;

import def.bzs;
import def.cka;
import java.io.File;

/* compiled from: FileTreeWalk.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0014\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a\u0014\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\b\b\u0002\u0010\u0003\u001a\u00020\u0004\u001a\n\u0010\u0005\u001a\u00020\u0001*\u00020\u0002\u001a\n\u0010\u0006\u001a\u00020\u0001*\u00020\u0002¨\u0006\u0007"}, aMD = {"walk", "Lkotlin/io/FileTreeWalk;", "Ljava/io/File;", "direction", "Lkotlin/io/FileWalkDirection;", "walkBottomUp", "walkTopDown", "kotlin-stdlib"}, aME = "kotlin/io/FilesKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class o extends n {
    @cka
    public static /* synthetic */ j a(File file, FileWalkDirection fileWalkDirection, int i, Object obj) {
        if ((i & 1) != 0) {
            fileWalkDirection = FileWalkDirection.TOP_DOWN;
        }
        return l.a(file, fileWalkDirection);
    }

    @cka
    public static final j a(@cka File file, @cka FileWalkDirection fileWalkDirection) {
        bzs.j(file, "$receiver");
        bzs.j(fileWalkDirection, "direction");
        return new j(file, fileWalkDirection);
    }

    @cka
    public static final j ao(@cka File file) {
        bzs.j(file, "$receiver");
        return l.a(file, FileWalkDirection.TOP_DOWN);
    }

    @cka
    public static final j ap(@cka File file) {
        bzs.j(file, "$receiver");
        return l.a(file, FileWalkDirection.BOTTOM_UP);
    }
}
