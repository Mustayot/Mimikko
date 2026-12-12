.class Ldef/f$d;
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
    accessFlags = 0x2
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/f$f<",
        "TK;TV;>;",
        "Ljava/util/Iterator<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field private aT:Ldef/f$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/f$c<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private aU:Z

.field final synthetic aV:Ldef/f;


# direct methods
.method private constructor <init>(Ldef/f;)V
    .locals 0

    .line 301
    iput-object p1, p0, Ldef/f$d;->aV:Ldef/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 303
    iput-boolean p1, p0, Ldef/f$d;->aU:Z

    return-void
.end method

.method synthetic constructor <init>(Ldef/f;Ldef/f$1;)V
    .locals 0

    .line 301
    invoke-direct {p0, p1}, Ldef/f$d;-><init>(Ldef/f;)V

    return-void
.end method


# virtual methods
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

    .line 307
    iget-object v0, p0, Ldef/f$d;->aT:Ldef/f$c;

    if-ne p1, v0, :cond_1

    .line 308
    iget-object p1, p0, Ldef/f$d;->aT:Ldef/f$c;

    iget-object p1, p1, Ldef/f$c;->aS:Ldef/f$c;

    iput-object p1, p0, Ldef/f$d;->aT:Ldef/f$c;

    .line 309
    iget-object p1, p0, Ldef/f$d;->aT:Ldef/f$c;

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Ldef/f$d;->aU:Z

    :cond_1
    return-void
.end method

.method public hasNext()Z
    .locals 3

    .line 315
    iget-boolean v0, p0, Ldef/f$d;->aU:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 316
    iget-object v0, p0, Ldef/f$d;->aV:Ldef/f;

    invoke-static {v0}, Ldef/f;->a(Ldef/f;)Ldef/f$c;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    .line 318
    :cond_1
    iget-object v0, p0, Ldef/f$d;->aT:Ldef/f$c;

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/f$d;->aT:Ldef/f$c;

    iget-object v0, v0, Ldef/f$c;->aR:Ldef/f$c;

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 301
    invoke-virtual {p0}, Ldef/f$d;->next()Ljava/util/Map$Entry;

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

    .line 323
    iget-boolean v0, p0, Ldef/f$d;->aU:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 324
    iput-boolean v0, p0, Ldef/f$d;->aU:Z

    .line 325
    iget-object v0, p0, Ldef/f$d;->aV:Ldef/f;

    invoke-static {v0}, Ldef/f;->a(Ldef/f;)Ldef/f$c;

    move-result-object v0

    iput-object v0, p0, Ldef/f$d;->aT:Ldef/f$c;

    goto :goto_1

    .line 327
    :cond_0
    iget-object v0, p0, Ldef/f$d;->aT:Ldef/f$c;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/f$d;->aT:Ldef/f$c;

    iget-object v0, v0, Ldef/f$c;->aR:Ldef/f$c;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Ldef/f$d;->aT:Ldef/f$c;

    .line 329
    :goto_1
    iget-object v0, p0, Ldef/f$d;->aT:Ldef/f$c;

    return-object v0
.end method
