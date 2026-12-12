.class final Lkotlin/io/j$b;
.super Lkotlin/collections/b;
.source "FileTreeWalk.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkotlin/io/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkotlin/io/j$b$a;,
        Lkotlin/io/j$b$c;,
        Lkotlin/io/j$b$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/collections/b<",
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
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0082\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0003\r\u000e\u000fB\u0005\u00a2\u0006\u0002\u0010\u0003J\u0008\u0010\u0007\u001a\u00020\u0008H\u0014J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0002H\u0002J\u000b\u0010\u000c\u001a\u0004\u0018\u00010\u0002H\u0082\u0010R\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    aMD = {
        "Lkotlin/io/FileTreeWalk$FileTreeWalkIterator;",
        "Lkotlin/collections/AbstractIterator;",
        "Ljava/io/File;",
        "(Lkotlin/io/FileTreeWalk;)V",
        "state",
        "Ljava/util/Stack;",
        "Lkotlin/io/FileTreeWalk$WalkState;",
        "computeNext",
        "",
        "directoryState",
        "Lkotlin/io/FileTreeWalk$DirectoryState;",
        "root",
        "gotoNext",
        "BottomUpDirectoryState",
        "SingleFileState",
        "TopDownDirectoryState",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private final dOX:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lkotlin/io/j$c;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic dOY:Lkotlin/io/j;


# direct methods
.method public constructor <init>(Lkotlin/io/j;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lkotlin/io/j$b;->dOY:Lkotlin/io/j;

    invoke-direct {p0}, Lkotlin/collections/b;-><init>()V

    .line 64
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lkotlin/io/j$b;->dOX:Ljava/util/Stack;

    .line 67
    invoke-static {p1}, Lkotlin/io/j;->f(Lkotlin/io/j;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 68
    iget-object v0, p0, Lkotlin/io/j$b;->dOX:Ljava/util/Stack;

    invoke-static {p1}, Lkotlin/io/j;->f(Lkotlin/io/j;)Ljava/io/File;

    move-result-object p1

    invoke-direct {p0, p1}, Lkotlin/io/j$b;->ag(Ljava/io/File;)Lkotlin/io/j$a;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 69
    :cond_0
    invoke-static {p1}, Lkotlin/io/j;->f(Lkotlin/io/j;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 70
    iget-object v0, p0, Lkotlin/io/j$b;->dOX:Ljava/util/Stack;

    new-instance v1, Lkotlin/io/j$b$b;

    invoke-static {p1}, Lkotlin/io/j;->f(Lkotlin/io/j;)Ljava/io/File;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Lkotlin/io/j$b$b;-><init>(Lkotlin/io/j$b;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 72
    :cond_1
    invoke-virtual {p0}, Lkotlin/io/j$b;->done()V

    :goto_0
    return-void
.end method

.method private final aOm()Ljava/io/File;
    .locals 3

    .line 95
    :goto_0
    iget-object v0, p0, Lkotlin/io/j$b;->dOX:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 100
    :cond_0
    iget-object v0, p0, Lkotlin/io/j$b;->dOX:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_1
    check-cast v0, Lkotlin/io/j$c;

    .line 101
    invoke-virtual {v0}, Lkotlin/io/j$c;->aOn()Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_2

    .line 104
    iget-object v0, p0, Lkotlin/io/j$b;->dOX:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    goto :goto_0

    .line 108
    :cond_2
    invoke-virtual {v0}, Lkotlin/io/j$c;->aOi()Ljava/io/File;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/bzs;->n(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lkotlin/io/j$b;->dOX:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    iget-object v2, p0, Lkotlin/io/j$b;->dOY:Lkotlin/io/j;

    invoke-static {v2}, Lkotlin/io/j;->e(Lkotlin/io/j;)I

    move-result v2

    if-lt v0, v2, :cond_3

    goto :goto_1

    .line 113
    :cond_3
    iget-object v0, p0, Lkotlin/io/j$b;->dOX:Ljava/util/Stack;

    invoke-direct {p0, v1}, Lkotlin/io/j$b;->ag(Ljava/io/File;)Lkotlin/io/j$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_4
    :goto_1
    return-object v1
.end method

.method private final ag(Ljava/io/File;)Lkotlin/io/j$a;
    .locals 2

    .line 87
    iget-object v0, p0, Lkotlin/io/j$b;->dOY:Lkotlin/io/j;

    invoke-static {v0}, Lkotlin/io/j;->d(Lkotlin/io/j;)Lkotlin/io/FileWalkDirection;

    move-result-object v0

    sget-object v1, Lkotlin/io/k;->dBf:[I

    invoke-virtual {v0}, Lkotlin/io/FileWalkDirection;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_0

    .line 89
    new-instance p1, Lkotlin/t;

    invoke-direct {p1}, Lkotlin/t;-><init>()V

    throw p1

    :pswitch_0
    new-instance v0, Lkotlin/io/j$b$a;

    invoke-direct {v0, p0, p1}, Lkotlin/io/j$b$a;-><init>(Lkotlin/io/j$b;Ljava/io/File;)V

    check-cast v0, Lkotlin/io/j$a;

    goto :goto_0

    .line 88
    :pswitch_1
    new-instance v0, Lkotlin/io/j$b$c;

    invoke-direct {v0, p0, p1}, Lkotlin/io/j$b$c;-><init>(Lkotlin/io/j$b;Ljava/io/File;)V

    check-cast v0, Lkotlin/io/j$a;

    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method protected aNe()V
    .locals 1

    .line 78
    invoke-direct {p0}, Lkotlin/io/j$b;->aOm()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 80
    invoke-virtual {p0, v0}, Lkotlin/io/j$b;->cR(Ljava/lang/Object;)V

    goto :goto_0

    .line 82
    :cond_0
    invoke-virtual {p0}, Lkotlin/io/j$b;->done()V

    :goto_0
    return-void
.end method
