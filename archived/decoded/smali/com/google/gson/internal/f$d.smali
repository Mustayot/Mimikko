.class final Lcom/google/gson/internal/f$d;
.super Ljava/util/AbstractSet;
.source "LinkedHashTreeMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/gson/internal/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "TK;>;"
    }
.end annotation


# instance fields
.field final synthetic aVB:Lcom/google/gson/internal/f;


# direct methods
.method constructor <init>(Lcom/google/gson/internal/f;)V
    .locals 0

    .line 829
    iput-object p1, p0, Lcom/google/gson/internal/f$d;->aVB:Lcom/google/gson/internal/f;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 851
    iget-object v0, p0, Lcom/google/gson/internal/f$d;->aVB:Lcom/google/gson/internal/f;

    invoke-virtual {v0}, Lcom/google/gson/internal/f;->clear()V

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 843
    iget-object v0, p0, Lcom/google/gson/internal/f$d;->aVB:Lcom/google/gson/internal/f;

    invoke-virtual {v0, p1}, Lcom/google/gson/internal/f;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TK;>;"
        }
    .end annotation

    .line 835
    new-instance v0, Lcom/google/gson/internal/f$d$1;

    invoke-direct {v0, p0}, Lcom/google/gson/internal/f$d$1;-><init>(Lcom/google/gson/internal/f$d;)V

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1

    .line 847
    iget-object v0, p0, Lcom/google/gson/internal/f$d;->aVB:Lcom/google/gson/internal/f;

    invoke-virtual {v0, p1}, Lcom/google/gson/internal/f;->removeInternalByKey(Ljava/lang/Object;)Lcom/google/gson/internal/f$f;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public size()I
    .locals 1

    .line 831
    iget-object v0, p0, Lcom/google/gson/internal/f$d;->aVB:Lcom/google/gson/internal/f;

    iget v0, v0, Lcom/google/gson/internal/f;->size:I

    return v0
.end method
