.class public final Lkotlin/io/q$a;
.super Ljava/lang/Object;
.source "ReadWrite.kt"

# interfaces
.implements Ldef/cay;
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkotlin/io/q;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/cay;",
        "Ljava/util/Iterator<",
        "Ljava/lang/String;",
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
        "\u0000\u0019\n\u0000\n\u0002\u0010(\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0004*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0003J\t\u0010\u0007\u001a\u00020\u0005H\u0096\u0002J\t\u0010\u0008\u001a\u00020\u0002H\u0096\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0002X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\t"
    }
    aMD = {
        "kotlin/io/LinesSequence$iterator$1",
        "",
        "",
        "(Lkotlin/io/LinesSequence;)V",
        "done",
        "",
        "nextValue",
        "hasNext",
        "next",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private dPg:Ljava/lang/String;

.field final synthetic dPh:Lkotlin/io/q;

.field private done:Z


# direct methods
.method constructor <init>(Lkotlin/io/q;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 69
    iput-object p1, p0, Lkotlin/io/q$a;->dPh:Lkotlin/io/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 74
    iget-object v0, p0, Lkotlin/io/q$a;->dPg:Ljava/lang/String;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lkotlin/io/q$a;->done:Z

    if-nez v0, :cond_0

    .line 75
    iget-object v0, p0, Lkotlin/io/q$a;->dPh:Lkotlin/io/q;

    invoke-static {v0}, Lkotlin/io/q;->a(Lkotlin/io/q;)Ljava/io/BufferedReader;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkotlin/io/q$a;->dPg:Ljava/lang/String;

    .line 76
    iget-object v0, p0, Lkotlin/io/q$a;->dPg:Ljava/lang/String;

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lkotlin/io/q$a;->done:Z

    .line 78
    :cond_0
    iget-object v0, p0, Lkotlin/io/q$a;->dPg:Ljava/lang/String;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 69
    invoke-virtual {p0}, Lkotlin/io/q$a;->next()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public next()Ljava/lang/String;
    .locals 2
    .annotation build Ldef/cka;
    .end annotation

    .line 82
    invoke-virtual {p0}, Lkotlin/io/q$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 85
    iget-object v0, p0, Lkotlin/io/q$a;->dPg:Ljava/lang/String;

    const/4 v1, 0x0

    .line 86
    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lkotlin/io/q$a;->dPg:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 87
    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_0
    return-object v0

    .line 83
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    check-cast v0, Ljava/lang/Throwable;

    throw v0
.end method

.method public remove()V
    .locals 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
