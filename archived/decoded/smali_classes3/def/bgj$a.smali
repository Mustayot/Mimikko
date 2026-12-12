.class Ldef/bgj$a;
.super Ljava/lang/Object;
.source "SparseArrayMap.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bgj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private amG:I

.field final synthetic cSK:Ldef/bgj;


# direct methods
.method constructor <init>(Ldef/bgj;)V
    .locals 0

    .line 47
    iput-object p1, p0, Ldef/bgj$a;->cSK:Ldef/bgj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 49
    iput p1, p0, Ldef/bgj$a;->amG:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 53
    iget v0, p0, Ldef/bgj$a;->amG:I

    iget-object v1, p0, Ldef/bgj$a;->cSK:Ldef/bgj;

    invoke-virtual {v1}, Ldef/bgj;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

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

    .line 58
    iget-object v0, p0, Ldef/bgj$a;->cSK:Ldef/bgj;

    iget v1, p0, Ldef/bgj$a;->amG:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ldef/bgj$a;->amG:I

    invoke-virtual {v0, v1}, Ldef/bgj;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 1

    .line 63
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
