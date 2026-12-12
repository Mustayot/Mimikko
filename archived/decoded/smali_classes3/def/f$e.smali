.class abstract Ldef/f$e;
.super Ljava/lang/Object;
.source "SafeIterableMap.java"

# interfaces
.implements Ldef/f$f;
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/f$f<",
        "TK;TV;>;",
        "Ljava/util/Iterator<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field aR:Ldef/f$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/f$c<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field aW:Ldef/f$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/f$c<",
            "TK;TV;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ldef/f$c;Ldef/f$c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/f$c<",
            "TK;TV;>;",
            "Ldef/f$c<",
            "TK;TV;>;)V"
        }
    .end annotation

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 224
    iput-object p2, p0, Ldef/f$e;->aW:Ldef/f$c;

    .line 225
    iput-object p1, p0, Ldef/f$e;->aR:Ldef/f$c;

    return-void
.end method

.method private Z()Ldef/f$c;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/f$c<",
            "TK;TV;>;"
        }
    .end annotation

    .line 250
    iget-object v0, p0, Ldef/f$e;->aR:Ldef/f$c;

    iget-object v1, p0, Ldef/f$e;->aW:Ldef/f$c;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Ldef/f$e;->aW:Ldef/f$c;

    if-nez v0, :cond_0

    goto :goto_0

    .line 253
    :cond_0
    iget-object v0, p0, Ldef/f$e;->aR:Ldef/f$c;

    invoke-virtual {p0, v0}, Ldef/f$e;->a(Ldef/f$c;)Ldef/f$c;

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method abstract a(Ldef/f$c;)Ldef/f$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/f$c<",
            "TK;TV;>;)",
            "Ldef/f$c<",
            "TK;TV;>;"
        }
    .end annotation
.end method

.method abstract b(Ldef/f$c;)Ldef/f$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/f$c<",
            "TK;TV;>;)",
            "Ldef/f$c<",
            "TK;TV;>;"
        }
    .end annotation
.end method

.method public c(Ldef/f$c;)V
    .locals 1
    .param p1    # Ldef/f$c;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/f$c<",
            "TK;TV;>;)V"
        }
    .end annotation

    .line 235
    iget-object v0, p0, Ldef/f$e;->aW:Ldef/f$c;

    if-ne v0, p1, :cond_0

    iget-object v0, p0, Ldef/f$e;->aR:Ldef/f$c;

    if-ne p1, v0, :cond_0

    const/4 v0, 0x0

    .line 236
    iput-object v0, p0, Ldef/f$e;->aR:Ldef/f$c;

    .line 237
    iput-object v0, p0, Ldef/f$e;->aW:Ldef/f$c;

    .line 240
    :cond_0
    iget-object v0, p0, Ldef/f$e;->aW:Ldef/f$c;

    if-ne v0, p1, :cond_1

    .line 241
    iget-object v0, p0, Ldef/f$e;->aW:Ldef/f$c;

    invoke-virtual {p0, v0}, Ldef/f$e;->b(Ldef/f$c;)Ldef/f$c;

    move-result-object v0

    iput-object v0, p0, Ldef/f$e;->aW:Ldef/f$c;

    .line 244
    :cond_1
    iget-object v0, p0, Ldef/f$e;->aR:Ldef/f$c;

    if-ne v0, p1, :cond_2

    .line 245
    invoke-direct {p0}, Ldef/f$e;->Z()Ldef/f$c;

    move-result-object p1

    iput-object p1, p0, Ldef/f$e;->aR:Ldef/f$c;

    :cond_2
    return-void
.end method

.method public hasNext()Z
    .locals 1

    .line 230
    iget-object v0, p0, Ldef/f$e;->aR:Ldef/f$c;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 218
    invoke-virtual {p0}, Ldef/f$e;->next()Ljava/util/Map$Entry;

    move-result-object v0

    return-object v0
.end method

.method public next()Ljava/util/Map$Entry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;"
        }
    .end annotation

    .line 258
    iget-object v0, p0, Ldef/f$e;->aR:Ldef/f$c;

    .line 259
    invoke-direct {p0}, Ldef/f$e;->Z()Ldef/f$c;

    move-result-object v1

    iput-object v1, p0, Ldef/f$e;->aR:Ldef/f$c;

    return-object v0
.end method
