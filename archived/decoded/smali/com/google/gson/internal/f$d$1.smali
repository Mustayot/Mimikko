.class Lcom/google/gson/internal/f$d$1;
.super Lcom/google/gson/internal/f$e;
.source "LinkedHashTreeMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/gson/internal/f$d;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/internal/f<",
        "TK;TV;>.e<TK;>;"
    }
.end annotation


# instance fields
.field final synthetic aVD:Lcom/google/gson/internal/f$d;


# direct methods
.method constructor <init>(Lcom/google/gson/internal/f$d;)V
    .locals 0

    .line 835
    iput-object p1, p0, Lcom/google/gson/internal/f$d$1;->aVD:Lcom/google/gson/internal/f$d;

    iget-object p1, p1, Lcom/google/gson/internal/f$d;->aVB:Lcom/google/gson/internal/f;

    invoke-direct {p0, p1}, Lcom/google/gson/internal/f$e;-><init>(Lcom/google/gson/internal/f;)V

    return-void
.end method


# virtual methods
.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    .line 837
    invoke-virtual {p0}, Lcom/google/gson/internal/f$d$1;->Ih()Lcom/google/gson/internal/f$f;

    move-result-object v0

    iget-object v0, v0, Lcom/google/gson/internal/f$f;->key:Ljava/lang/Object;

    return-object v0
.end method
