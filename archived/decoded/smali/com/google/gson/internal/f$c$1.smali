.class Lcom/google/gson/internal/f$c$1;
.super Lcom/google/gson/internal/f$e;
.source "LinkedHashTreeMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/gson/internal/f$c;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/internal/f<",
        "TK;TV;>.e<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field final synthetic aVC:Lcom/google/gson/internal/f$c;


# direct methods
.method constructor <init>(Lcom/google/gson/internal/f$c;)V
    .locals 0

    .line 800
    iput-object p1, p0, Lcom/google/gson/internal/f$c$1;->aVC:Lcom/google/gson/internal/f$c;

    iget-object p1, p1, Lcom/google/gson/internal/f$c;->aVB:Lcom/google/gson/internal/f;

    invoke-direct {p0, p1}, Lcom/google/gson/internal/f$e;-><init>(Lcom/google/gson/internal/f;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 800
    invoke-virtual {p0}, Lcom/google/gson/internal/f$c$1;->next()Ljava/util/Map$Entry;

    move-result-object v0

    return-object v0
.end method

.method public next()Ljava/util/Map$Entry;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;"
        }
    .end annotation

    .line 802
    invoke-virtual {p0}, Lcom/google/gson/internal/f$c$1;->Ih()Lcom/google/gson/internal/f$f;

    move-result-object v0

    return-object v0
.end method
