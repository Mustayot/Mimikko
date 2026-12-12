.class final Lkotlin/io/j$b$a;
.super Lkotlin/io/j$a;
.source "FileTreeWalk.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkotlin/io/j$b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "a"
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
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0011\n\u0002\u0008\u0004\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\n\u0010\r\u001a\u0004\u0018\u00010\u0003H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0018\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u000bR\u000e\u0010\u000c\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    aMD = {
        "Lkotlin/io/FileTreeWalk$FileTreeWalkIterator$BottomUpDirectoryState;",
        "Lkotlin/io/FileTreeWalk$DirectoryState;",
        "rootDir",
        "Ljava/io/File;",
        "(Lkotlin/io/FileTreeWalk$FileTreeWalkIterator;Ljava/io/File;)V",
        "failed",
        "",
        "fileIndex",
        "",
        "fileList",
        "",
        "[Ljava/io/File;",
        "rootVisited",
        "step",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private dOZ:Z

.field private dPa:[Ljava/io/File;

.field private dPb:I

.field final synthetic dPc:Lkotlin/io/j$b;

.field private failed:Z


# direct methods
.method public constructor <init>(Lkotlin/io/j$b;Ljava/io/File;)V
    .locals 1
    .param p2    # Ljava/io/File;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    const-string v0, "rootDir"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    iput-object p1, p0, Lkotlin/io/j$b$a;->dPc:Lkotlin/io/j$b;

    invoke-direct {p0, p2}, Lkotlin/io/j$a;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public aOn()Ljava/io/File;
    .locals 11
    .annotation build Ldef/ckb;
    .end annotation

    .line 132
    iget-boolean v0, p0, Lkotlin/io/j$b$a;->failed:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    iget-object v0, p0, Lkotlin/io/j$b$a;->dPa:[Ljava/io/File;

    if-nez v0, :cond_2

    .line 133
    iget-object v0, p0, Lkotlin/io/j$b$a;->dPc:Lkotlin/io/j$b;

    iget-object v0, v0, Lkotlin/io/j$b;->dOY:Lkotlin/io/j;

    invoke-static {v0}, Lkotlin/io/j;->a(Lkotlin/io/j;)Ldef/bxp;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lkotlin/io/j$b$a;->aOi()Ljava/io/File;

    move-result-object v3

    invoke-interface {v0, v3}, Ldef/bxp;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    return-object v1

    .line 137
    :cond_0
    invoke-virtual {p0}, Lkotlin/io/j$b$a;->aOi()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lkotlin/io/j$b$a;->dPa:[Ljava/io/File;

    .line 138
    iget-object v0, p0, Lkotlin/io/j$b$a;->dPa:[Ljava/io/File;

    if-nez v0, :cond_2

    .line 139
    iget-object v0, p0, Lkotlin/io/j$b$a;->dPc:Lkotlin/io/j$b;

    iget-object v0, v0, Lkotlin/io/j$b;->dOY:Lkotlin/io/j;

    invoke-static {v0}, Lkotlin/io/j;->b(Lkotlin/io/j;)Ldef/bya;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lkotlin/io/j$b$a;->aOi()Ljava/io/File;

    move-result-object v3

    new-instance v10, Lkotlin/io/a;

    invoke-virtual {p0}, Lkotlin/io/j$b$a;->aOi()Ljava/io/File;

    move-result-object v5

    const/4 v6, 0x0

    const-string v7, "Cannot list files in a directory"

    const/4 v8, 0x2

    const/4 v9, 0x0

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lkotlin/io/a;-><init>(Ljava/io/File;Ljava/io/File;Ljava/lang/String;ILdef/bzf;)V

    invoke-interface {v0, v3, v10}, Ldef/bya;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/aq;

    .line 140
    :cond_1
    iput-boolean v2, p0, Lkotlin/io/j$b$a;->failed:Z

    .line 143
    :cond_2
    iget-object v0, p0, Lkotlin/io/j$b$a;->dPa:[Ljava/io/File;

    if-eqz v0, :cond_5

    iget v0, p0, Lkotlin/io/j$b$a;->dPb:I

    iget-object v3, p0, Lkotlin/io/j$b$a;->dPa:[Ljava/io/File;

    if-nez v3, :cond_3

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_3
    array-length v3, v3

    if-ge v0, v3, :cond_5

    .line 145
    iget-object v0, p0, Lkotlin/io/j$b$a;->dPa:[Ljava/io/File;

    if-nez v0, :cond_4

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_4
    iget v1, p0, Lkotlin/io/j$b$a;->dPb:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lkotlin/io/j$b$a;->dPb:I

    aget-object v0, v0, v1

    return-object v0

    .line 146
    :cond_5
    iget-boolean v0, p0, Lkotlin/io/j$b$a;->dOZ:Z

    if-nez v0, :cond_6

    .line 148
    iput-boolean v2, p0, Lkotlin/io/j$b$a;->dOZ:Z

    .line 149
    invoke-virtual {p0}, Lkotlin/io/j$b$a;->aOi()Ljava/io/File;

    move-result-object v0

    return-object v0

    .line 152
    :cond_6
    iget-object v0, p0, Lkotlin/io/j$b$a;->dPc:Lkotlin/io/j$b;

    iget-object v0, v0, Lkotlin/io/j$b;->dOY:Lkotlin/io/j;

    invoke-static {v0}, Lkotlin/io/j;->c(Lkotlin/io/j;)Ldef/bxp;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lkotlin/io/j$b$a;->aOi()Ljava/io/File;

    move-result-object v2

    invoke-interface {v0, v2}, Ldef/bxp;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/aq;

    :cond_7
    return-object v1
.end method
