.class public Lio/requery/proxy/i;
.super Ljava/lang/Object;
.source "EntityProxy.java"

# interfaces
.implements Lio/requery/proxy/ac;
.implements Lio/requery/proxy/l;
.implements Lio/requery/proxy/n;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/proxy/ac<",
        "TE;>;",
        "Lio/requery/proxy/l;",
        "Lio/requery/proxy/n<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final dCW:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "TE;>;"
        }
    .end annotation
.end field

.field private dFA:Z

.field private final dFb:Z

.field private dFy:Lio/requery/proxy/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/z<",
            "TE;>;"
        }
    .end annotation
.end field

.field private dFz:Lio/requery/proxy/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/e<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final entity:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE;"
        }
    .end annotation
.end field

.field private key:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lio/requery/meta/r;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lio/requery/meta/r<",
            "TE;>;)V"
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    .line 52
    iput-object p2, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    .line 53
    invoke-interface {p2}, Lio/requery/meta/r;->aHc()Z

    move-result p1

    iput-boolean p1, p0, Lio/requery/proxy/i;->dFb:Z

    return-void
.end method

.method private aHG()Lio/requery/proxy/l;
    .locals 1

    .line 341
    iget-object v0, p0, Lio/requery/proxy/i;->dFz:Lio/requery/proxy/e;

    if-nez v0, :cond_0

    sget-object v0, Lio/requery/proxy/l;->dFI:Lio/requery/proxy/l;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/requery/proxy/i;->dFz:Lio/requery/proxy/e;

    :goto_0
    return-object v0
.end method

.method private b(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;*>;)",
            "Lio/requery/proxy/PropertyState;"
        }
    .end annotation

    .line 57
    iget-boolean v0, p0, Lio/requery/proxy/i;->dFb:Z

    if-nez v0, :cond_1

    .line 58
    invoke-virtual {p0, p1}, Lio/requery/proxy/i;->l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object v0

    .line 59
    sget-object v1, Lio/requery/proxy/PropertyState;->FETCH:Lio/requery/proxy/PropertyState;

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lio/requery/proxy/i;->dFy:Lio/requery/proxy/z;

    if-eqz v1, :cond_0

    .line 61
    iget-object v1, p0, Lio/requery/proxy/i;->dFy:Lio/requery/proxy/z;

    iget-object v2, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v1, v2, p0, p1}, Lio/requery/proxy/z;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/meta/a;)V

    :cond_0
    return-object v0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private k(Lio/requery/meta/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;*>;)V"
        }
    .end annotation

    .line 208
    invoke-interface {p1}, Lio/requery/meta/a;->aGS()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 209
    iput-boolean p1, p0, Lio/requery/proxy/i;->dFA:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Lio/requery/meta/a;Z)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/meta/a<",
            "TE;TV;>;Z)TV;"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 75
    invoke-direct {p0, p1}, Lio/requery/proxy/i;->b(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object p2

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lio/requery/proxy/i;->l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object p2

    .line 76
    :goto_0
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    iget-object v1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, v1}, Lio/requery/proxy/y;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    .line 77
    sget-object v1, Lio/requery/proxy/PropertyState;->FETCH:Lio/requery/proxy/PropertyState;

    if-eq p2, v1, :cond_1

    iget-boolean p2, p0, Lio/requery/proxy/i;->dFb:Z

    if-eqz p2, :cond_2

    .line 78
    :cond_1
    invoke-interface {p1}, Lio/requery/meta/a;->aGC()Lio/requery/proxy/o;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 80
    invoke-interface {p1}, Lio/requery/meta/a;->aGC()Lio/requery/proxy/o;

    move-result-object p2

    invoke-interface {p2, p0, p1}, Lio/requery/proxy/o;->a(Lio/requery/proxy/i;Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    .line 81
    sget-object p2, Lio/requery/proxy/PropertyState;->FETCH:Lio/requery/proxy/PropertyState;

    invoke-virtual {p0, p1, v0, p2}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    :cond_2
    return-object v0
.end method

.method public a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;*>;",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 220
    iget-boolean v0, p0, Lio/requery/proxy/i;->dFb:Z

    if-nez v0, :cond_0

    .line 221
    invoke-interface {p1}, Lio/requery/meta/a;->aGK()Lio/requery/proxy/y;

    move-result-object p1

    iget-object v0, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {p1, v0, p2}, Lio/requery/proxy/y;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public a(Lio/requery/proxy/z;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/z<",
            "TE;>;)V"
        }
    .end annotation

    .line 293
    invoke-virtual {p0}, Lio/requery/proxy/i;->aHE()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 294
    :try_start_0
    iput-object p1, p0, Lio/requery/proxy/i;->dFy:Lio/requery/proxy/z;

    .line 295
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public aHA()Z
    .locals 2

    .line 281
    invoke-virtual {p0}, Lio/requery/proxy/i;->aHE()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 282
    :try_start_0
    iget-object v1, p0, Lio/requery/proxy/i;->dFy:Lio/requery/proxy/z;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 283
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public aHB()V
    .locals 2

    .line 299
    invoke-virtual {p0}, Lio/requery/proxy/i;->aHE()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    const/4 v1, 0x0

    .line 300
    :try_start_0
    iput-object v1, p0, Lio/requery/proxy/i;->dFy:Lio/requery/proxy/z;

    .line 301
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public aHC()Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 305
    iget-object v0, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->aHi()Ldef/btu;

    move-result-object v0

    invoke-interface {v0}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v0

    .line 306
    iget-object v1, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    invoke-interface {v1}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v1

    invoke-interface {v1, v0}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/i;

    .line 307
    iget-object v2, p0, Lio/requery/proxy/i;->dFy:Lio/requery/proxy/z;

    invoke-virtual {v1, v2}, Lio/requery/proxy/i;->a(Lio/requery/proxy/z;)V

    .line 308
    iget-object v2, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    invoke-interface {v2}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/meta/a;

    .line 309
    invoke-interface {v3}, Lio/requery/meta/a;->aGO()Z

    move-result v4

    if-nez v4, :cond_0

    .line 310
    invoke-virtual {p0, v3}, Lio/requery/proxy/i;->l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object v4

    .line 311
    sget-object v5, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    if-eq v4, v5, :cond_1

    sget-object v5, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    if-ne v4, v5, :cond_0

    :cond_1
    const/4 v5, 0x0

    .line 312
    invoke-virtual {p0, v3, v5}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v5

    .line 315
    invoke-virtual {v1, v3, v5, v4}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public aHD()Lio/requery/meta/r;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/meta/r<",
            "TE;>;"
        }
    .end annotation

    .line 323
    iget-object v0, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    return-object v0
.end method

.method public aHE()Ljava/lang/Object;
    .locals 0

    return-object p0
.end method

.method public aHF()Lio/requery/proxy/j;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/proxy/j<",
            "TE;>;"
        }
    .end annotation

    .line 332
    iget-object v0, p0, Lio/requery/proxy/i;->dFz:Lio/requery/proxy/e;

    if-nez v0, :cond_0

    .line 333
    new-instance v0, Lio/requery/proxy/e;

    iget-object v1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lio/requery/proxy/e;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lio/requery/proxy/i;->dFz:Lio/requery/proxy/e;

    .line 335
    :cond_0
    iget-object v0, p0, Lio/requery/proxy/i;->dFz:Lio/requery/proxy/e;

    return-object v0
.end method

.method public aHr()V
    .locals 1

    .line 346
    invoke-direct {p0}, Lio/requery/proxy/i;->aHG()Lio/requery/proxy/l;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/proxy/l;->aHr()V

    return-void
.end method

.method public aHs()V
    .locals 1

    .line 351
    invoke-direct {p0}, Lio/requery/proxy/i;->aHG()Lio/requery/proxy/l;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/proxy/l;->aHs()V

    return-void
.end method

.method public aHt()V
    .locals 1

    .line 356
    invoke-direct {p0}, Lio/requery/proxy/i;->aHG()Lio/requery/proxy/l;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/proxy/l;->aHt()V

    return-void
.end method

.method public aHu()V
    .locals 1

    .line 361
    invoke-direct {p0}, Lio/requery/proxy/i;->aHG()Lio/requery/proxy/l;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/proxy/l;->aHu()V

    return-void
.end method

.method public aHv()V
    .locals 1

    .line 366
    invoke-direct {p0}, Lio/requery/proxy/i;->aHG()Lio/requery/proxy/l;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/proxy/l;->aHv()V

    return-void
.end method

.method public aHw()V
    .locals 1

    .line 371
    invoke-direct {p0}, Lio/requery/proxy/i;->aHG()Lio/requery/proxy/l;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/proxy/l;->aHw()V

    return-void
.end method

.method public aHx()V
    .locals 1

    .line 376
    invoke-direct {p0}, Lio/requery/proxy/i;->aHG()Lio/requery/proxy/l;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/proxy/l;->aHx()V

    return-void
.end method

.method public aHz()Ljava/lang/Object;
    .locals 4

    .line 243
    iget-boolean v0, p0, Lio/requery/proxy/i;->dFA:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/requery/proxy/i;->key:Ljava/lang/Object;

    if-nez v0, :cond_4

    .line 244
    :cond_0
    iget-object v0, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->aHf()Lio/requery/meta/a;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 245
    iget-object v0, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->aHf()Lio/requery/meta/a;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/requery/proxy/i;->m(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lio/requery/proxy/i;->key:Ljava/lang/Object;

    goto :goto_1

    .line 246
    :cond_1
    iget-object v0, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_3

    .line 247
    new-instance v0, Ljava/util/LinkedHashMap;

    iget-object v1, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    .line 248
    invoke-interface {v1}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 249
    iget-object v1, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    invoke-interface {v1}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/a;

    .line 250
    invoke-virtual {p0, v2}, Lio/requery/proxy/i;->m(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 252
    :cond_2
    new-instance v1, Lio/requery/proxy/f;

    invoke-direct {v1, v0}, Lio/requery/proxy/f;-><init>(Ljava/util/Map;)V

    iput-object v1, p0, Lio/requery/proxy/i;->key:Ljava/lang/Object;

    goto :goto_1

    .line 254
    :cond_3
    iput-object p0, p0, Lio/requery/proxy/i;->key:Ljava/lang/Object;

    .line 257
    :cond_4
    :goto_1
    iget-object v0, p0, Lio/requery/proxy/i;->key:Ljava/lang/Object;

    return-object v0
.end method

.method public c(Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/meta/a<",
            "TE;TV;>;)TV;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 70
    invoke-virtual {p0, p1, v0}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public d(Lio/requery/meta/a;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 88
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/p;

    .line 89
    invoke-direct {p0, p1}, Lio/requery/proxy/i;->b(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    .line 90
    iget-object p1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, p1}, Lio/requery/proxy/p;->getInt(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public e(Lio/requery/meta/a;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Long;",
            ">;)J"
        }
    .end annotation

    .line 95
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/q;

    .line 96
    invoke-direct {p0, p1}, Lio/requery/proxy/i;->b(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    .line 97
    iget-object p1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, p1}, Lio/requery/proxy/q;->getLong(Ljava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    .line 381
    instance-of v0, p1, Lio/requery/proxy/i;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 382
    check-cast p1, Lio/requery/proxy/i;

    .line 383
    iget-object v0, p1, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    iget-object v2, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 384
    iget-object v0, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/a;

    .line 386
    invoke-interface {v2}, Lio/requery/meta/a;->aGO()Z

    move-result v3

    if-nez v3, :cond_0

    .line 387
    invoke-virtual {p0, v2, v1}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v3

    .line 389
    invoke-virtual {p1, v2, v1}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v2

    .line 390
    invoke-static {v3, v2}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    return v1

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method public f(Lio/requery/meta/a;)S
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Short;",
            ">;)S"
        }
    .end annotation

    .line 102
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/ad;

    .line 103
    invoke-direct {p0, p1}, Lio/requery/proxy/i;->b(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    .line 104
    iget-object p1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, p1}, Lio/requery/proxy/ad;->getShort(Ljava/lang/Object;)S

    move-result p1

    return p1
.end method

.method public g(Lio/requery/meta/a;)B
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Byte;",
            ">;)B"
        }
    .end annotation

    .line 109
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/b;

    .line 110
    invoke-direct {p0, p1}, Lio/requery/proxy/i;->b(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    .line 111
    iget-object p1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, p1}, Lio/requery/proxy/b;->getByte(Ljava/lang/Object;)B

    move-result p1

    return p1
.end method

.method public h(Lio/requery/meta/a;)F
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Float;",
            ">;)F"
        }
    .end annotation

    .line 116
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/m;

    .line 117
    invoke-direct {p0, p1}, Lio/requery/proxy/i;->b(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    .line 118
    iget-object p1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, p1}, Lio/requery/proxy/m;->getFloat(Ljava/lang/Object;)F

    move-result p1

    return p1
.end method

.method public hashCode()I
    .locals 4

    .line 404
    iget-object v0, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/16 v1, 0x1f

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/a;

    .line 405
    invoke-interface {v2}, Lio/requery/meta/a;->aGO()Z

    move-result v3

    if-nez v3, :cond_0

    mul-int/lit8 v1, v1, 0x1f

    const/4 v3, 0x0

    .line 406
    invoke-virtual {p0, v2, v3}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/requery/util/i;->hashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_1
    return v1
.end method

.method public i(Lio/requery/meta/a;)D
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Double;",
            ">;)D"
        }
    .end annotation

    .line 123
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/g;

    .line 124
    invoke-direct {p0, p1}, Lio/requery/proxy/i;->b(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    .line 125
    iget-object p1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, p1}, Lio/requery/proxy/g;->getDouble(Ljava/lang/Object;)D

    move-result-wide v0

    return-wide v0
.end method

.method public j(Lio/requery/meta/a;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 130
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/a;

    .line 131
    invoke-direct {p0, p1}, Lio/requery/proxy/i;->b(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    .line 132
    iget-object p1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, p1}, Lio/requery/proxy/a;->getBoolean(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;*>;)",
            "Lio/requery/proxy/PropertyState;"
        }
    .end annotation

    .line 232
    iget-boolean v0, p0, Lio/requery/proxy/i;->dFb:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 235
    :cond_0
    invoke-interface {p1}, Lio/requery/meta/a;->aGK()Lio/requery/proxy/y;

    move-result-object p1

    iget-object v0, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {p1, v0}, Lio/requery/proxy/y;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/proxy/PropertyState;

    if-nez p1, :cond_1

    .line 236
    sget-object p1, Lio/requery/proxy/PropertyState;->FETCH:Lio/requery/proxy/PropertyState;

    :cond_1
    return-object p1
.end method

.method public m(Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 262
    invoke-interface {p1}, Lio/requery/meta/a;->aGO()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 263
    invoke-interface {p1}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object v0

    invoke-interface {v0}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/a;

    .line 264
    invoke-virtual {p0, p1, v1}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object p1

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    .line 266
    invoke-interface {v0}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v3

    .line 267
    invoke-interface {v3}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v3

    invoke-interface {v3, p1}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/proxy/i;

    if-nez p1, :cond_0

    goto :goto_0

    .line 268
    :cond_0
    invoke-virtual {p1, v0, v1}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v2

    :goto_0
    return-object v2

    :cond_1
    return-object v2

    .line 273
    :cond_2
    invoke-virtual {p0, p1, v1}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public set(Lio/requery/meta/a;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/meta/a<",
            "TE;TV;>;TV;)V"
        }
    .end annotation

    .line 137
    sget-object v0, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    invoke-virtual {p0, p1, p2, v0}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    return-void
.end method

.method public set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/meta/a<",
            "TE;TV;>;TV;",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 142
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    iget-object v1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, v1, p2}, Lio/requery/proxy/y;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 143
    invoke-virtual {p0, p1, p3}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    .line 144
    invoke-direct {p0, p1}, Lio/requery/proxy/i;->k(Lio/requery/meta/a;)V

    return-void
.end method

.method public setBoolean(Lio/requery/meta/a;ZLio/requery/proxy/PropertyState;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Boolean;",
            ">;Z",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 202
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/a;

    .line 203
    iget-object v1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, v1, p2}, Lio/requery/proxy/a;->setBoolean(Ljava/lang/Object;Z)V

    .line 204
    invoke-virtual {p0, p1, p3}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    return-void
.end method

.method public setByte(Lio/requery/meta/a;BLio/requery/proxy/PropertyState;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Byte;",
            ">;B",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 181
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/b;

    .line 182
    iget-object v1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, v1, p2}, Lio/requery/proxy/b;->setByte(Ljava/lang/Object;B)V

    .line 183
    invoke-virtual {p0, p1, p3}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    return-void
.end method

.method public setDouble(Lio/requery/meta/a;DLio/requery/proxy/PropertyState;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Double;",
            ">;D",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 195
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/g;

    .line 196
    iget-object v1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, v1, p2, p3}, Lio/requery/proxy/g;->setDouble(Ljava/lang/Object;D)V

    .line 197
    invoke-virtual {p0, p1, p4}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    return-void
.end method

.method public setFloat(Lio/requery/meta/a;FLio/requery/proxy/PropertyState;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Float;",
            ">;F",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 188
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/m;

    .line 189
    iget-object v1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, v1, p2}, Lio/requery/proxy/m;->setFloat(Ljava/lang/Object;F)V

    .line 190
    invoke-virtual {p0, p1, p3}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    return-void
.end method

.method public setInt(Lio/requery/meta/a;ILio/requery/proxy/PropertyState;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Integer;",
            ">;I",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 158
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/p;

    .line 159
    iget-object v1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, v1, p2}, Lio/requery/proxy/p;->setInt(Ljava/lang/Object;I)V

    .line 160
    invoke-virtual {p0, p1, p3}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    .line 161
    invoke-direct {p0, p1}, Lio/requery/proxy/i;->k(Lio/requery/meta/a;)V

    return-void
.end method

.method public setLong(Lio/requery/meta/a;JLio/requery/proxy/PropertyState;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Long;",
            ">;J",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 166
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/q;

    .line 167
    iget-object v1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, v1, p2, p3}, Lio/requery/proxy/q;->setLong(Ljava/lang/Object;J)V

    .line 168
    invoke-virtual {p0, p1, p4}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    .line 169
    invoke-direct {p0, p1}, Lio/requery/proxy/i;->k(Lio/requery/meta/a;)V

    return-void
.end method

.method public setObject(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;*>;",
            "Ljava/lang/Object;",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 150
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    .line 151
    iget-object v1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, v1, p2}, Lio/requery/proxy/y;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 152
    invoke-virtual {p0, p1, p3}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    .line 153
    invoke-direct {p0, p1}, Lio/requery/proxy/i;->k(Lio/requery/meta/a;)V

    return-void
.end method

.method public setShort(Lio/requery/meta/a;SLio/requery/proxy/PropertyState;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Short;",
            ">;S",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 174
    invoke-interface {p1}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    check-cast v0, Lio/requery/proxy/ad;

    .line 175
    iget-object v1, p0, Lio/requery/proxy/i;->entity:Ljava/lang/Object;

    invoke-interface {v0, v1, p2}, Lio/requery/proxy/ad;->setShort(Ljava/lang/Object;S)V

    .line 176
    invoke-virtual {p0, p1, p3}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 414
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 415
    iget-object v1, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    invoke-interface {v1}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ["

    .line 416
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 418
    iget-object v1, p0, Lio/requery/proxy/i;->dCW:Lio/requery/meta/r;

    invoke-interface {v1}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/meta/a;

    if-lez v3, :cond_0

    const-string v5, ", "

    .line 420
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 422
    :cond_0
    invoke-virtual {p0, v4, v2}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_1

    const-string v4, "null"

    .line 424
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 425
    :cond_1
    invoke-interface {v4}, Lio/requery/meta/a;->aGO()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 426
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 428
    :cond_2
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    const-string v1, "]"

    .line 432
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 433
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
