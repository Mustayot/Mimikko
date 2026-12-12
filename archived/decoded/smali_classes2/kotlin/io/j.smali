.class public final Lkotlin/io/j;
.super Ljava/lang/Object;
.source "FileTreeWalk.kt"

# interfaces
.implements Ldef/ccq;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkotlin/io/j$c;,
        Lkotlin/io/j$a;,
        Lkotlin/io/j$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ccq<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010(\n\u0002\u0008\u0006\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0003\u001a\u001b\u001cB\u0019\u0008\u0010\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006B\u0089\u0001\u0008\u0002\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0014\u0010\u0007\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008\u0012\u0014\u0010\n\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u000b\u0018\u00010\u0008\u00128\u0010\u000c\u001a4\u0012\u0013\u0012\u00110\u0002\u00a2\u0006\u000c\u0008\u000e\u0012\u0008\u0008\u000f\u0012\u0004\u0008\u0008(\u0010\u0012\u0013\u0012\u00110\u0011\u00a2\u0006\u000c\u0008\u000e\u0012\u0008\u0008\u000f\u0012\u0004\u0008\u0008(\u0012\u0012\u0004\u0012\u00020\u000b\u0018\u00010\r\u0012\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u0014\u00a2\u0006\u0002\u0010\u0015J\u000f\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0017H\u0096\u0002J\u000e\u0010\u0013\u001a\u00020\u00002\u0006\u0010\u0018\u001a\u00020\u0014J\u001a\u0010\u0007\u001a\u00020\u00002\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\t0\u0008J \u0010\u000c\u001a\u00020\u00002\u0018\u0010\u0019\u001a\u0014\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u000b0\rJ\u001a\u0010\n\u001a\u00020\u00002\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u000b0\u0008R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0007\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R@\u0010\u000c\u001a4\u0012\u0013\u0012\u00110\u0002\u00a2\u0006\u000c\u0008\u000e\u0012\u0008\u0008\u000f\u0012\u0004\u0008\u0008(\u0010\u0012\u0013\u0012\u00110\u0011\u00a2\u0006\u000c\u0008\u000e\u0012\u0008\u0008\u000f\u0012\u0004\u0008\u0008(\u0012\u0012\u0004\u0012\u00020\u000b\u0018\u00010\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\n\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u000b\u0018\u00010\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0002X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001d"
    }
    aMD = {
        "Lkotlin/io/FileTreeWalk;",
        "Lkotlin/sequences/Sequence;",
        "Ljava/io/File;",
        "start",
        "direction",
        "Lkotlin/io/FileWalkDirection;",
        "(Ljava/io/File;Lkotlin/io/FileWalkDirection;)V",
        "onEnter",
        "Lkotlin/Function1;",
        "",
        "onLeave",
        "",
        "onFail",
        "Lkotlin/Function2;",
        "Lkotlin/ParameterName;",
        "name",
        "f",
        "Ljava/io/IOException;",
        "e",
        "maxDepth",
        "",
        "(Ljava/io/File;Lkotlin/io/FileWalkDirection;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;I)V",
        "iterator",
        "",
        "depth",
        "function",
        "DirectoryState",
        "FileTreeWalkIterator",
        "WalkState",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private final dOR:Ljava/io/File;

.field private final dOS:Lkotlin/io/FileWalkDirection;

.field private final dOT:Ldef/bxp;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bxp<",
            "Ljava/io/File;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final dOU:Ldef/bxp;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bxp<",
            "Ljava/io/File;",
            "Lkotlin/aq;",
            ">;"
        }
    .end annotation
.end field

.field private final dOV:Ldef/bya;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bya<",
            "Ljava/io/File;",
            "Ljava/io/IOException;",
            "Lkotlin/aq;",
            ">;"
        }
    .end annotation
.end field

.field private final dOW:I


# direct methods
.method public constructor <init>(Ljava/io/File;Lkotlin/io/FileWalkDirection;)V
    .locals 10
    .param p1    # Ljava/io/File;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Lkotlin/io/FileWalkDirection;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "start"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "direction"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x20

    const/4 v9, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    .line 41
    invoke-direct/range {v1 .. v9}, Lkotlin/io/j;-><init>(Ljava/io/File;Lkotlin/io/FileWalkDirection;Ldef/bxp;Ldef/bxp;Ldef/bya;IILdef/bzf;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/io/File;Lkotlin/io/FileWalkDirection;ILdef/bzf;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 41
    sget-object p2, Lkotlin/io/FileWalkDirection;->TOP_DOWN:Lkotlin/io/FileWalkDirection;

    :cond_0
    invoke-direct {p0, p1, p2}, Lkotlin/io/j;-><init>(Ljava/io/File;Lkotlin/io/FileWalkDirection;)V

    return-void
.end method

.method private constructor <init>(Ljava/io/File;Lkotlin/io/FileWalkDirection;Ldef/bxp;Ldef/bxp;Ldef/bya;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Lkotlin/io/FileWalkDirection;",
            "Ldef/bxp<",
            "-",
            "Ljava/io/File;",
            "Ljava/lang/Boolean;",
            ">;",
            "Ldef/bxp<",
            "-",
            "Ljava/io/File;",
            "Lkotlin/aq;",
            ">;",
            "Ldef/bya<",
            "-",
            "Ljava/io/File;",
            "-",
            "Ljava/io/IOException;",
            "Lkotlin/aq;",
            ">;I)V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkotlin/io/j;->dOR:Ljava/io/File;

    iput-object p2, p0, Lkotlin/io/j;->dOS:Lkotlin/io/FileWalkDirection;

    iput-object p3, p0, Lkotlin/io/j;->dOT:Ldef/bxp;

    iput-object p4, p0, Lkotlin/io/j;->dOU:Ldef/bxp;

    iput-object p5, p0, Lkotlin/io/j;->dOV:Ldef/bya;

    iput p6, p0, Lkotlin/io/j;->dOW:I

    return-void
.end method

.method synthetic constructor <init>(Ljava/io/File;Lkotlin/io/FileWalkDirection;Ldef/bxp;Ldef/bxp;Ldef/bya;IILdef/bzf;)V
    .locals 7

    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_0

    .line 34
    sget-object p2, Lkotlin/io/FileWalkDirection;->TOP_DOWN:Lkotlin/io/FileWalkDirection;

    :cond_0
    move-object v2, p2

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_1

    const p6, 0x7fffffff

    const v6, 0x7fffffff

    goto :goto_0

    :cond_1
    move v6, p6

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 38
    invoke-direct/range {v0 .. v6}, Lkotlin/io/j;-><init>(Ljava/io/File;Lkotlin/io/FileWalkDirection;Ldef/bxp;Ldef/bxp;Ldef/bya;I)V

    return-void
.end method

.method public static final synthetic a(Lkotlin/io/j;)Ldef/bxp;
    .locals 0
    .annotation build Ldef/ckb;
    .end annotation

    .line 32
    iget-object p0, p0, Lkotlin/io/j;->dOT:Ldef/bxp;

    return-object p0
.end method

.method public static final synthetic b(Lkotlin/io/j;)Ldef/bya;
    .locals 0
    .annotation build Ldef/ckb;
    .end annotation

    .line 32
    iget-object p0, p0, Lkotlin/io/j;->dOV:Ldef/bya;

    return-object p0
.end method

.method public static final synthetic c(Lkotlin/io/j;)Ldef/bxp;
    .locals 0
    .annotation build Ldef/ckb;
    .end annotation

    .line 32
    iget-object p0, p0, Lkotlin/io/j;->dOU:Ldef/bxp;

    return-object p0
.end method

.method public static final synthetic d(Lkotlin/io/j;)Lkotlin/io/FileWalkDirection;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 32
    iget-object p0, p0, Lkotlin/io/j;->dOS:Lkotlin/io/FileWalkDirection;

    return-object p0
.end method

.method public static final synthetic e(Lkotlin/io/j;)I
    .locals 0

    .line 32
    iget p0, p0, Lkotlin/io/j;->dOW:I

    return p0
.end method

.method public static final synthetic f(Lkotlin/io/j;)Ljava/io/File;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 32
    iget-object p0, p0, Lkotlin/io/j;->dOR:Ljava/io/File;

    return-object p0
.end method


# virtual methods
.method public final c(Ldef/bya;)Lkotlin/io/j;
    .locals 8
    .param p1    # Ldef/bya;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bya<",
            "-",
            "Ljava/io/File;",
            "-",
            "Ljava/io/IOException;",
            "Lkotlin/aq;",
            ">;)",
            "Lkotlin/io/j;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "function"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 239
    new-instance v0, Lkotlin/io/j;

    iget-object v2, p0, Lkotlin/io/j;->dOR:Ljava/io/File;

    iget-object v3, p0, Lkotlin/io/j;->dOS:Lkotlin/io/FileWalkDirection;

    iget-object v4, p0, Lkotlin/io/j;->dOT:Ldef/bxp;

    iget-object v5, p0, Lkotlin/io/j;->dOU:Ldef/bxp;

    iget v7, p0, Lkotlin/io/j;->dOW:I

    move-object v1, v0

    move-object v6, p1

    invoke-direct/range {v1 .. v7}, Lkotlin/io/j;-><init>(Ljava/io/File;Lkotlin/io/FileWalkDirection;Ldef/bxp;Ldef/bxp;Ldef/bya;I)V

    return-object v0
.end method

.method public final f(Ldef/bxp;)Lkotlin/io/j;
    .locals 8
    .param p1    # Ldef/bxp;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bxp<",
            "-",
            "Ljava/io/File;",
            "Ljava/lang/Boolean;",
            ">;)",
            "Lkotlin/io/j;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "function"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 223
    new-instance v0, Lkotlin/io/j;

    iget-object v2, p0, Lkotlin/io/j;->dOR:Ljava/io/File;

    iget-object v3, p0, Lkotlin/io/j;->dOS:Lkotlin/io/FileWalkDirection;

    iget-object v5, p0, Lkotlin/io/j;->dOU:Ldef/bxp;

    iget-object v6, p0, Lkotlin/io/j;->dOV:Ldef/bya;

    iget v7, p0, Lkotlin/io/j;->dOW:I

    move-object v1, v0

    move-object v4, p1

    invoke-direct/range {v1 .. v7}, Lkotlin/io/j;-><init>(Ljava/io/File;Lkotlin/io/FileWalkDirection;Ldef/bxp;Ldef/bxp;Ldef/bya;I)V

    return-object v0
.end method

.method public final g(Ldef/bxp;)Lkotlin/io/j;
    .locals 8
    .param p1    # Ldef/bxp;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bxp<",
            "-",
            "Ljava/io/File;",
            "Lkotlin/aq;",
            ">;)",
            "Lkotlin/io/j;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "function"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 230
    new-instance v0, Lkotlin/io/j;

    iget-object v2, p0, Lkotlin/io/j;->dOR:Ljava/io/File;

    iget-object v3, p0, Lkotlin/io/j;->dOS:Lkotlin/io/FileWalkDirection;

    iget-object v4, p0, Lkotlin/io/j;->dOT:Ldef/bxp;

    iget-object v6, p0, Lkotlin/io/j;->dOV:Ldef/bya;

    iget v7, p0, Lkotlin/io/j;->dOW:I

    move-object v1, v0

    move-object v5, p1

    invoke-direct/range {v1 .. v7}, Lkotlin/io/j;-><init>(Ljava/io/File;Lkotlin/io/FileWalkDirection;Ldef/bxp;Ldef/bxp;Ldef/bya;I)V

    return-object v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 45
    new-instance v0, Lkotlin/io/j$b;

    invoke-direct {v0, p0}, Lkotlin/io/j$b;-><init>(Lkotlin/io/j;)V

    check-cast v0, Ljava/util/Iterator;

    return-object v0
.end method

.method public final rz(I)Lkotlin/io/j;
    .locals 8
    .annotation build Ldef/cka;
    .end annotation

    if-lez p1, :cond_0

    .line 253
    new-instance v7, Lkotlin/io/j;

    iget-object v1, p0, Lkotlin/io/j;->dOR:Ljava/io/File;

    iget-object v2, p0, Lkotlin/io/j;->dOS:Lkotlin/io/FileWalkDirection;

    iget-object v3, p0, Lkotlin/io/j;->dOT:Ldef/bxp;

    iget-object v4, p0, Lkotlin/io/j;->dOU:Ldef/bxp;

    iget-object v5, p0, Lkotlin/io/j;->dOV:Ldef/bya;

    move-object v0, v7

    move v6, p1

    invoke-direct/range {v0 .. v6}, Lkotlin/io/j;-><init>(Ljava/io/File;Lkotlin/io/FileWalkDirection;Ldef/bxp;Ldef/bxp;Ldef/bya;I)V

    return-object v7

    .line 252
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "depth must be positive, but was "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p1, 0x2e

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Throwable;

    throw v0
.end method
