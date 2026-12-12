.class public Ldef/cix$a;
.super Ljava/lang/Object;
.source "LazyList.java"

# interfaces
.implements Ldef/cis;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/cix;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/cis<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final edW:Z

.field final synthetic edX:Ldef/cix;

.field private index:I


# direct methods
.method public constructor <init>(Ldef/cix;IZ)V
    .locals 0

    .line 50
    iput-object p1, p0, Ldef/cix$a;->edX:Ldef/cix;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput p2, p0, Ldef/cix$a;->index:I

    .line 52
    iput-boolean p3, p0, Ldef/cix$a;->edW:Z

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 57
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public close()V
    .locals 1

    .line 120
    iget-object v0, p0, Ldef/cix$a;->edX:Ldef/cix;

    invoke-virtual {v0}, Ldef/cix;->close()V

    return-void
.end method

.method public hasNext()Z
    .locals 2

    .line 97
    iget v0, p0, Ldef/cix$a;->index:I

    iget-object v1, p0, Ldef/cix$a;->edX:Ldef/cix;

    invoke-static {v1}, Ldef/cix;->a(Ldef/cix;)I

    move-result v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasPrevious()Z
    .locals 1

    .line 63
    iget v0, p0, Ldef/cix$a;->index:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 102
    iget v0, p0, Ldef/cix$a;->index:I

    iget-object v1, p0, Ldef/cix$a;->edX:Ldef/cix;

    invoke-static {v1}, Ldef/cix;->a(Ldef/cix;)I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 105
    iget-object v0, p0, Ldef/cix$a;->edX:Ldef/cix;

    iget v1, p0, Ldef/cix$a;->index:I

    invoke-virtual {v0, v1}, Ldef/cix;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 106
    iget v1, p0, Ldef/cix$a;->index:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ldef/cix$a;->index:I

    .line 107
    iget v1, p0, Ldef/cix$a;->index:I

    iget-object v2, p0, Ldef/cix$a;->edX:Ldef/cix;

    invoke-static {v2}, Ldef/cix;->a(Ldef/cix;)I

    move-result v2

    if-ne v1, v2, :cond_0

    iget-boolean v1, p0, Ldef/cix$a;->edW:Z

    if-eqz v1, :cond_0

    .line 108
    invoke-virtual {p0}, Ldef/cix$a;->close()V

    :cond_0
    return-object v0

    .line 103
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public nextIndex()I
    .locals 1

    .line 68
    iget v0, p0, Ldef/cix$a;->index:I

    return v0
.end method

.method public previous()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 74
    iget v0, p0, Ldef/cix$a;->index:I

    if-lez v0, :cond_0

    .line 77
    iget v0, p0, Ldef/cix$a;->index:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ldef/cix$a;->index:I

    .line 78
    iget-object v0, p0, Ldef/cix$a;->edX:Ldef/cix;

    iget v1, p0, Ldef/cix$a;->index:I

    invoke-virtual {v0, v1}, Ldef/cix;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 75
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public previousIndex()I
    .locals 1

    .line 87
    iget v0, p0, Ldef/cix$a;->index:I

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public remove()V
    .locals 1

    .line 115
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public set(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 92
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method
