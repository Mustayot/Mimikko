.class final Lkotlin/io/j$b$c;
.super Lkotlin/io/j$a;
.source "FileTreeWalk.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkotlin/io/j$b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "c"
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
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0011\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\n\u0010\u000c\u001a\u0004\u0018\u00010\u0003H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0018\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\tR\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    aMD = {
        "Lkotlin/io/FileTreeWalk$FileTreeWalkIterator$TopDownDirectoryState;",
        "Lkotlin/io/FileTreeWalk$DirectoryState;",
        "rootDir",
        "Ljava/io/File;",
        "(Lkotlin/io/FileTreeWalk$FileTreeWalkIterator;Ljava/io/File;)V",
        "fileIndex",
        "",
        "fileList",
        "",
        "[Ljava/io/File;",
        "rootVisited",
        "",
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

    .line 159
    iput-object p1, p0, Lkotlin/io/j$b$c;->dPc:Lkotlin/io/j$b;

    invoke-direct {p0, p2}, Lkotlin/io/j$a;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public aOn()Ljava/io/File;
    .locals 10
    .annotation build Ldef/ckb;
    .end annotation

    .line 169
    iget-boolean v0, p0, Lkotlin/io/j$b$c;->dOZ:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 171
    iget-object v0, p0, Lkotlin/io/j$b$c;->dPc:Lkotlin/io/j$b;

    iget-object v0, v0, Lkotlin/io/j$b;->dOY:Lkotlin/io/j;

    invoke-static {v0}, Lkotlin/io/j;->a(Lkotlin/io/j;)Ldef/bxp;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lkotlin/io/j$b$c;->aOi()Ljava/io/File;

    move-result-object v2

    invoke-interface {v0, v2}, Ldef/bxp;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v0, 0x1

    .line 175
    iput-boolean v0, p0, Lkotlin/io/j$b$c;->dOZ:Z

    .line 176
    invoke-virtual {p0}, Lkotlin/io/j$b$c;->aOi()Ljava/io/File;

    move-result-object v0

    return-object v0

    .line 177
    :cond_1
    iget-object v0, p0, Lkotlin/io/j$b$c;->dPa:[Ljava/io/File;

    if-eqz v0, :cond_5

    iget v0, p0, Lkotlin/io/j$b$c;->dPb:I

    iget-object v2, p0, Lkotlin/io/j$b$c;->dPa:[Ljava/io/File;

    if-nez v2, :cond_2

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_2
    array-length v2, v2

    if-ge v0, v2, :cond_3

    goto :goto_0

    .line 193
    :cond_3
    iget-object v0, p0, Lkotlin/io/j$b$c;->dPc:Lkotlin/io/j$b;

    iget-object v0, v0, Lkotlin/io/j$b;->dOY:Lkotlin/io/j;

    invoke-static {v0}, Lkotlin/io/j;->c(Lkotlin/io/j;)Ldef/bxp;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lkotlin/io/j$b$c;->aOi()Ljava/io/File;

    move-result-object v2

    invoke-interface {v0, v2}, Ldef/bxp;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/aq;

    :cond_4
    return-object v1

    .line 178
    :cond_5
    :goto_0
    iget-object v0, p0, Lkotlin/io/j$b$c;->dPa:[Ljava/io/File;

    if-nez v0, :cond_a

    .line 180
    invoke-virtual {p0}, Lkotlin/io/j$b$c;->aOi()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lkotlin/io/j$b$c;->dPa:[Ljava/io/File;

    .line 181
    iget-object v0, p0, Lkotlin/io/j$b$c;->dPa:[Ljava/io/File;

    if-nez v0, :cond_6

    .line 182
    iget-object v0, p0, Lkotlin/io/j$b$c;->dPc:Lkotlin/io/j$b;

    iget-object v0, v0, Lkotlin/io/j$b;->dOY:Lkotlin/io/j;

    invoke-static {v0}, Lkotlin/io/j;->b(Lkotlin/io/j;)Ldef/bya;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lkotlin/io/j$b$c;->aOi()Ljava/io/File;

    move-result-object v2

    new-instance v9, Lkotlin/io/a;

    invoke-virtual {p0}, Lkotlin/io/j$b$c;->aOi()Ljava/io/File;

    move-result-object v4

    const/4 v5, 0x0

    const-string v6, "Cannot list files in a directory"

    const/4 v7, 0x2

    const/4 v8, 0x0

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lkotlin/io/a;-><init>(Ljava/io/File;Ljava/io/File;Ljava/lang/String;ILdef/bzf;)V

    invoke-interface {v0, v2, v9}, Ldef/bya;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/aq;

    .line 184
    :cond_6
    iget-object v0, p0, Lkotlin/io/j$b$c;->dPa:[Ljava/io/File;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lkotlin/io/j$b$c;->dPa:[Ljava/io/File;

    if-nez v0, :cond_7

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_7
    array-length v0, v0

    if-nez v0, :cond_a

    .line 185
    :cond_8
    iget-object v0, p0, Lkotlin/io/j$b$c;->dPc:Lkotlin/io/j$b;

    iget-object v0, v0, Lkotlin/io/j$b;->dOY:Lkotlin/io/j;

    invoke-static {v0}, Lkotlin/io/j;->c(Lkotlin/io/j;)Ldef/bxp;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lkotlin/io/j$b$c;->aOi()Ljava/io/File;

    move-result-object v2

    invoke-interface {v0, v2}, Ldef/bxp;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/aq;

    :cond_9
    return-object v1

    .line 190
    :cond_a
    iget-object v0, p0, Lkotlin/io/j$b$c;->dPa:[Ljava/io/File;

    if-nez v0, :cond_b

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_b
    iget v1, p0, Lkotlin/io/j$b$c;->dPb:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lkotlin/io/j$b$c;->dPb:I

    aget-object v0, v0, v1

    return-object v0
.end method
