.class abstract Lcom/google/gson/internal/f$e;
.super Ljava/lang/Object;
.source "LinkedHashTreeMap.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/gson/internal/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic aVB:Lcom/google/gson/internal/f;

.field aVE:Lcom/google/gson/internal/f$f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/gson/internal/f$f<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field aVF:Lcom/google/gson/internal/f$f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/gson/internal/f$f<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field aVG:I


# direct methods
.method constructor <init>(Lcom/google/gson/internal/f;)V
    .locals 0

    .line 765
    iput-object p1, p0, Lcom/google/gson/internal/f$e;->aVB:Lcom/google/gson/internal/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 761
    iget-object p1, p0, Lcom/google/gson/internal/f$e;->aVB:Lcom/google/gson/internal/f;

    iget-object p1, p1, Lcom/google/gson/internal/f;->header:Lcom/google/gson/internal/f$f;

    iget-object p1, p1, Lcom/google/gson/internal/f$f;->aVE:Lcom/google/gson/internal/f$f;

    iput-object p1, p0, Lcom/google/gson/internal/f$e;->aVE:Lcom/google/gson/internal/f$f;

    const/4 p1, 0x0

    .line 762
    iput-object p1, p0, Lcom/google/gson/internal/f$e;->aVF:Lcom/google/gson/internal/f$f;

    .line 763
    iget-object p1, p0, Lcom/google/gson/internal/f$e;->aVB:Lcom/google/gson/internal/f;

    iget p1, p1, Lcom/google/gson/internal/f;->modCount:I

    iput p1, p0, Lcom/google/gson/internal/f$e;->aVG:I

    return-void
.end method


# virtual methods
.method final Ih()Lcom/google/gson/internal/f$f;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/gson/internal/f$f<",
            "TK;TV;>;"
        }
    .end annotation

    .line 773
    iget-object v0, p0, Lcom/google/gson/internal/f$e;->aVE:Lcom/google/gson/internal/f$f;

    .line 774
    iget-object v1, p0, Lcom/google/gson/internal/f$e;->aVB:Lcom/google/gson/internal/f;

    iget-object v1, v1, Lcom/google/gson/internal/f;->header:Lcom/google/gson/internal/f$f;

    if-eq v0, v1, :cond_1

    .line 777
    iget-object v1, p0, Lcom/google/gson/internal/f$e;->aVB:Lcom/google/gson/internal/f;

    iget v1, v1, Lcom/google/gson/internal/f;->modCount:I

    iget v2, p0, Lcom/google/gson/internal/f$e;->aVG:I

    if-ne v1, v2, :cond_0

    .line 780
    iget-object v1, v0, Lcom/google/gson/internal/f$f;->aVE:Lcom/google/gson/internal/f$f;

    iput-object v1, p0, Lcom/google/gson/internal/f$e;->aVE:Lcom/google/gson/internal/f$f;

    .line 781
    iput-object v0, p0, Lcom/google/gson/internal/f$e;->aVF:Lcom/google/gson/internal/f$f;

    return-object v0

    .line 778
    :cond_0
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0

    .line 775
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final hasNext()Z
    .locals 2

    .line 769
    iget-object v0, p0, Lcom/google/gson/internal/f$e;->aVE:Lcom/google/gson/internal/f$f;

    iget-object v1, p0, Lcom/google/gson/internal/f$e;->aVB:Lcom/google/gson/internal/f;

    iget-object v1, v1, Lcom/google/gson/internal/f;->header:Lcom/google/gson/internal/f$f;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final remove()V
    .locals 3

    .line 785
    iget-object v0, p0, Lcom/google/gson/internal/f$e;->aVF:Lcom/google/gson/internal/f$f;

    if-eqz v0, :cond_0

    .line 788
    iget-object v0, p0, Lcom/google/gson/internal/f$e;->aVB:Lcom/google/gson/internal/f;

    iget-object v1, p0, Lcom/google/gson/internal/f$e;->aVF:Lcom/google/gson/internal/f$f;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/internal/f;->removeInternal(Lcom/google/gson/internal/f$f;Z)V

    const/4 v0, 0x0

    .line 789
    iput-object v0, p0, Lcom/google/gson/internal/f$e;->aVF:Lcom/google/gson/internal/f$f;

    .line 790
    iget-object v0, p0, Lcom/google/gson/internal/f$e;->aVB:Lcom/google/gson/internal/f;

    iget v0, v0, Lcom/google/gson/internal/f;->modCount:I

    iput v0, p0, Lcom/google/gson/internal/f$e;->aVG:I

    return-void

    .line 786
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
