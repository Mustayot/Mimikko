package kotlin.io;

import def.atc;
import def.bxp;
import def.bya;
import def.bzf;
import def.bzs;
import def.ccq;
import def.cka;
import def.ckb;
import java.io.File;
import java.io.IOException;
import java.util.Iterator;
import java.util.Stack;
import kotlin.aq;
import kotlin.au;

/* compiled from: FileTreeWalk.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010(\n\u0002\b\u0006\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0003\u001a\u001b\u001cB\u0019\b\u0010\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006B\u0089\u0001\b\u0002\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0014\u0010\u0007\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\t\u0018\u00010\b\u0012\u0014\u0010\n\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u000b\u0018\u00010\b\u00128\u0010\f\u001a4\u0012\u0013\u0012\u00110\u0002¢\u0006\f\b\u000e\u0012\b\b\u000f\u0012\u0004\b\b(\u0010\u0012\u0013\u0012\u00110\u0011¢\u0006\f\b\u000e\u0012\b\b\u000f\u0012\u0004\b\b(\u0012\u0012\u0004\u0012\u00020\u000b\u0018\u00010\r\u0012\b\b\u0002\u0010\u0013\u001a\u00020\u0014¢\u0006\u0002\u0010\u0015J\u000f\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00020\u0017H\u0096\u0002J\u000e\u0010\u0013\u001a\u00020\u00002\u0006\u0010\u0018\u001a\u00020\u0014J\u001a\u0010\u0007\u001a\u00020\u00002\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\t0\bJ \u0010\f\u001a\u00020\u00002\u0018\u0010\u0019\u001a\u0014\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u000b0\rJ\u001a\u0010\n\u001a\u00020\u00002\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u000b0\bR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0007\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\t\u0018\u00010\bX\u0082\u0004¢\u0006\u0002\n\u0000R@\u0010\f\u001a4\u0012\u0013\u0012\u00110\u0002¢\u0006\f\b\u000e\u0012\b\b\u000f\u0012\u0004\b\b(\u0010\u0012\u0013\u0012\u00110\u0011¢\u0006\f\b\u000e\u0012\b\b\u000f\u0012\u0004\b\b(\u0012\u0012\u0004\u0012\u00020\u000b\u0018\u00010\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\n\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u000b\u0018\u00010\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0002X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001d"}, aMD = {"Lkotlin/io/FileTreeWalk;", "Lkotlin/sequences/Sequence;", "Ljava/io/File;", "start", "direction", "Lkotlin/io/FileWalkDirection;", "(Ljava/io/File;Lkotlin/io/FileWalkDirection;)V", "onEnter", "Lkotlin/Function1;", "", "onLeave", "", "onFail", "Lkotlin/Function2;", "Lkotlin/ParameterName;", "name", atc.b, "Ljava/io/IOException;", atc.a, "maxDepth", "", "(Ljava/io/File;Lkotlin/io/FileWalkDirection;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;I)V", "iterator", "", "depth", "function", "DirectoryState", "FileTreeWalkIterator", "WalkState", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
public final class j implements ccq<File> {
    private final File dOR;
    private final FileWalkDirection dOS;
    private final bxp<File, Boolean> dOT;
    private final bxp<File, aq> dOU;
    private final bya<File, IOException, aq> dOV;
    private final int dOW;

    /* JADX WARN: Multi-variable type inference failed */
    private j(File file, FileWalkDirection fileWalkDirection, bxp<? super File, Boolean> bxpVar, bxp<? super File, aq> bxpVar2, bya<? super File, ? super IOException, aq> byaVar, int i) {
        this.dOR = file;
        this.dOS = fileWalkDirection;
        this.dOT = bxpVar;
        this.dOU = bxpVar2;
        this.dOV = byaVar;
        this.dOW = i;
    }

    /* synthetic */ j(File file, FileWalkDirection fileWalkDirection, bxp bxpVar, bxp bxpVar2, bya byaVar, int i, int i2, bzf bzfVar) {
        this(file, (i2 & 2) != 0 ? FileWalkDirection.TOP_DOWN : fileWalkDirection, bxpVar, bxpVar2, byaVar, (i2 & 32) != 0 ? Integer.MAX_VALUE : i);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public j(@cka File file, @cka FileWalkDirection fileWalkDirection) {
        this(file, fileWalkDirection, null, null, null, 0, 32, null);
        bzs.j(file, "start");
        bzs.j(fileWalkDirection, "direction");
    }

    public /* synthetic */ j(File file, FileWalkDirection fileWalkDirection, int i, bzf bzfVar) {
        this(file, (i & 2) != 0 ? FileWalkDirection.TOP_DOWN : fileWalkDirection);
    }

    @Override // def.ccq
    @cka
    public Iterator<File> iterator() {
        return new b();
    }

    /* compiled from: FileTreeWalk.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\b\"\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\n\u0010\u0007\u001a\u0004\u0018\u00010\u0003H&R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\b"}, aMD = {"Lkotlin/io/FileTreeWalk$WalkState;", "", "root", "Ljava/io/File;", "(Ljava/io/File;)V", "getRoot", "()Ljava/io/File;", "step", "kotlin-stdlib"}, k = 1)
    private static abstract class c {

        @cka
        private final File dOP;

        @ckb
        public abstract File aOn();

        public c(@cka File file) {
            bzs.j(file, "root");
            this.dOP = file;
        }

        @cka
        public final File aOi() {
            return this.dOP;
        }
    }

    /* compiled from: FileTreeWalk.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\"\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004¨\u0006\u0005"}, aMD = {"Lkotlin/io/FileTreeWalk$DirectoryState;", "Lkotlin/io/FileTreeWalk$WalkState;", "rootDir", "Ljava/io/File;", "(Ljava/io/File;)V", "kotlin-stdlib"}, k = 1)
    private static abstract class a extends c {
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(@cka File file) {
            super(file);
            bzs.j(file, "rootDir");
            if (au.aci) {
                boolean isDirectory = file.isDirectory();
                if (au.aci && !isDirectory) {
                    throw new AssertionError("rootDir must be verified to be directory beforehand.");
                }
            }
        }
    }

    /* compiled from: FileTreeWalk.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0082\u0004\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0003\r\u000e\u000fB\u0005¢\u0006\u0002\u0010\u0003J\b\u0010\u0007\u001a\u00020\bH\u0014J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0002H\u0002J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0002H\u0082\u0010R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0010"}, aMD = {"Lkotlin/io/FileTreeWalk$FileTreeWalkIterator;", "Lkotlin/collections/AbstractIterator;", "Ljava/io/File;", "(Lkotlin/io/FileTreeWalk;)V", "state", "Ljava/util/Stack;", "Lkotlin/io/FileTreeWalk$WalkState;", "computeNext", "", "directoryState", "Lkotlin/io/FileTreeWalk$DirectoryState;", "root", "gotoNext", "BottomUpDirectoryState", "SingleFileState", "TopDownDirectoryState", "kotlin-stdlib"}, k = 1)
    private final class b extends kotlin.collections.b<File> {
        private final Stack<c> dOX = new Stack<>();

        public b() {
            if (j.this.dOR.isDirectory()) {
                this.dOX.push(ag(j.this.dOR));
            } else if (j.this.dOR.isFile()) {
                this.dOX.push(new C0157b(this, j.this.dOR));
            } else {
                done();
            }
        }

        @Override // kotlin.collections.b
        protected void aNe() {
            File aOm = aOm();
            if (aOm != null) {
                cR(aOm);
            } else {
                done();
            }
        }

        private final a ag(File file) {
            switch (j.this.dOS) {
                case TOP_DOWN:
                    return new c(this, file);
                case BOTTOM_UP:
                    return new a(this, file);
                default:
                    throw new kotlin.t();
            }
        }

        private final File aOm() {
            while (!this.dOX.empty()) {
                c peek = this.dOX.peek();
                if (peek == null) {
                    bzs.aPe();
                }
                c cVar = peek;
                File aOn = cVar.aOn();
                if (aOn == null) {
                    this.dOX.pop();
                } else {
                    if (bzs.n(aOn, cVar.aOi()) || !aOn.isDirectory() || this.dOX.size() >= j.this.dOW) {
                        return aOn;
                    }
                    this.dOX.push(ag(aOn));
                }
            }
            return null;
        }

        /* compiled from: FileTreeWalk.kt */
        @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0011\n\u0002\b\u0004\b\u0082\u0004\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\n\u0010\r\u001a\u0004\u0018\u00010\u0003H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0018\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\nX\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u000bR\u000e\u0010\f\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u000e"}, aMD = {"Lkotlin/io/FileTreeWalk$FileTreeWalkIterator$BottomUpDirectoryState;", "Lkotlin/io/FileTreeWalk$DirectoryState;", "rootDir", "Ljava/io/File;", "(Lkotlin/io/FileTreeWalk$FileTreeWalkIterator;Ljava/io/File;)V", com.alipay.sdk.util.e.a, "", "fileIndex", "", "fileList", "", "[Ljava/io/File;", "rootVisited", "step", "kotlin-stdlib"}, k = 1)
        private final class a extends a {
            private boolean dOZ;
            private File[] dPa;
            private int dPb;
            final /* synthetic */ b dPc;
            private boolean failed;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public a(b bVar, @cka File file) {
                super(file);
                bzs.j(file, "rootDir");
                this.dPc = bVar;
            }

            @Override // kotlin.io.j.c
            @ckb
            public File aOn() {
                if (!this.failed && this.dPa == null) {
                    bxp bxpVar = j.this.dOT;
                    if (bxpVar != null && !((Boolean) bxpVar.invoke(aOi())).booleanValue()) {
                        return null;
                    }
                    this.dPa = aOi().listFiles();
                    if (this.dPa == null) {
                        bya byaVar = j.this.dOV;
                        if (byaVar != null) {
                        }
                        this.failed = true;
                    }
                }
                if (this.dPa != null) {
                    int i = this.dPb;
                    File[] fileArr = this.dPa;
                    if (fileArr == null) {
                        bzs.aPe();
                    }
                    if (i < fileArr.length) {
                        File[] fileArr2 = this.dPa;
                        if (fileArr2 == null) {
                            bzs.aPe();
                        }
                        int i2 = this.dPb;
                        this.dPb = i2 + 1;
                        return fileArr2[i2];
                    }
                }
                if (this.dOZ) {
                    bxp bxpVar2 = j.this.dOU;
                    if (bxpVar2 != null) {
                    }
                    return null;
                }
                this.dOZ = true;
                return aOi();
            }
        }

        /* compiled from: FileTreeWalk.kt */
        @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0011\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\b\u0082\u0004\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\n\u0010\f\u001a\u0004\u0018\u00010\u0003H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u0018\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\bX\u0082\u000e¢\u0006\u0004\n\u0002\u0010\tR\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\r"}, aMD = {"Lkotlin/io/FileTreeWalk$FileTreeWalkIterator$TopDownDirectoryState;", "Lkotlin/io/FileTreeWalk$DirectoryState;", "rootDir", "Ljava/io/File;", "(Lkotlin/io/FileTreeWalk$FileTreeWalkIterator;Ljava/io/File;)V", "fileIndex", "", "fileList", "", "[Ljava/io/File;", "rootVisited", "", "step", "kotlin-stdlib"}, k = 1)
        private final class c extends a {
            private boolean dOZ;
            private File[] dPa;
            private int dPb;
            final /* synthetic */ b dPc;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public c(b bVar, @cka File file) {
                super(file);
                bzs.j(file, "rootDir");
                this.dPc = bVar;
            }

            /* JADX WARN: Code restructure failed: missing block: B:35:0x008f, code lost:
            
                if (r0.length == 0) goto L37;
             */
            @Override // kotlin.io.j.c
            @ckb
            /*
                Code decompiled incorrectly, please refer to instructions dump.
            */
            public File aOn() {
                bya byaVar;
                if (!this.dOZ) {
                    bxp bxpVar = j.this.dOT;
                    if (bxpVar != null && !((Boolean) bxpVar.invoke(aOi())).booleanValue()) {
                        return null;
                    }
                    this.dOZ = true;
                    return aOi();
                }
                if (this.dPa != null) {
                    int i = this.dPb;
                    File[] fileArr = this.dPa;
                    if (fileArr == null) {
                        bzs.aPe();
                    }
                    if (i >= fileArr.length) {
                        bxp bxpVar2 = j.this.dOU;
                        if (bxpVar2 != null) {
                        }
                        return null;
                    }
                }
                if (this.dPa == null) {
                    this.dPa = aOi().listFiles();
                    if (this.dPa == null && (byaVar = j.this.dOV) != null) {
                    }
                    if (this.dPa != null) {
                        File[] fileArr2 = this.dPa;
                        if (fileArr2 == null) {
                            bzs.aPe();
                        }
                    }
                    bxp bxpVar3 = j.this.dOU;
                    if (bxpVar3 != null) {
                    }
                    return null;
                }
                File[] fileArr3 = this.dPa;
                if (fileArr3 == null) {
                    bzs.aPe();
                }
                int i2 = this.dPb;
                this.dPb = i2 + 1;
                return fileArr3[i2];
            }
        }

        /* compiled from: FileTreeWalk.kt */
        @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\b\u0082\u0004\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\n\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\b"}, aMD = {"Lkotlin/io/FileTreeWalk$FileTreeWalkIterator$SingleFileState;", "Lkotlin/io/FileTreeWalk$WalkState;", "rootFile", "Ljava/io/File;", "(Lkotlin/io/FileTreeWalk$FileTreeWalkIterator;Ljava/io/File;)V", "visited", "", "step", "kotlin-stdlib"}, k = 1)
        /* renamed from: kotlin.io.j$b$b, reason: collision with other inner class name */
        private final class C0157b extends c {
            final /* synthetic */ b dPc;
            private boolean dPd;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C0157b(b bVar, @cka File file) {
                super(file);
                bzs.j(file, "rootFile");
                this.dPc = bVar;
                if (au.aci) {
                    boolean isFile = file.isFile();
                    if (au.aci && !isFile) {
                        throw new AssertionError("rootFile must be verified to be file beforehand.");
                    }
                }
            }

            @Override // kotlin.io.j.c
            @ckb
            public File aOn() {
                if (this.dPd) {
                    return null;
                }
                this.dPd = true;
                return aOi();
            }
        }
    }

    @cka
    public final j f(@cka bxp<? super File, Boolean> bxpVar) {
        bzs.j(bxpVar, "function");
        return new j(this.dOR, this.dOS, bxpVar, this.dOU, this.dOV, this.dOW);
    }

    @cka
    public final j g(@cka bxp<? super File, aq> bxpVar) {
        bzs.j(bxpVar, "function");
        return new j(this.dOR, this.dOS, this.dOT, bxpVar, this.dOV, this.dOW);
    }

    @cka
    public final j c(@cka bya<? super File, ? super IOException, aq> byaVar) {
        bzs.j(byaVar, "function");
        return new j(this.dOR, this.dOS, this.dOT, this.dOU, byaVar, this.dOW);
    }

    @cka
    public final j rz(int i) {
        if (i <= 0) {
            throw new IllegalArgumentException("depth must be positive, but was " + i + '.');
        }
        return new j(this.dOR, this.dOS, this.dOT, this.dOU, this.dOV, i);
    }
}
