.class public final Lcom/google/gson/f;
.super Ljava/lang/Object;
.source "GsonBuilder.java"


# instance fields
.field private aUA:Lcom/google/gson/internal/Excluder;

.field private aUC:Z

.field private aUE:Z

.field private aUF:Z

.field private aUG:Z

.field private aUL:Lcom/google/gson/LongSerializationPolicy;

.field private aUM:Lcom/google/gson/d;

.field private final aUN:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/reflect/Type;",
            "Lcom/google/gson/g<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final aUO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/gson/w;",
            ">;"
        }
    .end annotation
.end field

.field private aUP:Ljava/lang/String;

.field private aUQ:I

.field private aUR:I

.field private aUS:Z

.field private aUT:Z

.field private aUU:Z

.field private final aUy:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/gson/w;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    sget-object v0, Lcom/google/gson/internal/Excluder;->aVk:Lcom/google/gson/internal/Excluder;

    iput-object v0, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    .line 80
    sget-object v0, Lcom/google/gson/LongSerializationPolicy;->DEFAULT:Lcom/google/gson/LongSerializationPolicy;

    iput-object v0, p0, Lcom/google/gson/f;->aUL:Lcom/google/gson/LongSerializationPolicy;

    .line 81
    sget-object v0, Lcom/google/gson/FieldNamingPolicy;->IDENTITY:Lcom/google/gson/FieldNamingPolicy;

    iput-object v0, p0, Lcom/google/gson/f;->aUM:Lcom/google/gson/d;

    .line 82
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/gson/f;->aUN:Ljava/util/Map;

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/gson/f;->aUy:Ljava/util/List;

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/gson/f;->aUO:Ljava/util/List;

    const/4 v0, 0x0

    .line 87
    iput-boolean v0, p0, Lcom/google/gson/f;->aUC:Z

    const/4 v1, 0x2

    .line 89
    iput v1, p0, Lcom/google/gson/f;->aUQ:I

    .line 90
    iput v1, p0, Lcom/google/gson/f;->aUR:I

    .line 91
    iput-boolean v0, p0, Lcom/google/gson/f;->aUS:Z

    .line 92
    iput-boolean v0, p0, Lcom/google/gson/f;->aUT:Z

    const/4 v1, 0x1

    .line 93
    iput-boolean v1, p0, Lcom/google/gson/f;->aUU:Z

    .line 94
    iput-boolean v0, p0, Lcom/google/gson/f;->aUF:Z

    .line 95
    iput-boolean v0, p0, Lcom/google/gson/f;->aUE:Z

    .line 96
    iput-boolean v0, p0, Lcom/google/gson/f;->aUG:Z

    return-void
.end method

.method private a(Ljava/lang/String;IILjava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/List<",
            "Lcom/google/gson/w;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    const-string v0, ""

    .line 581
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 582
    new-instance p2, Lcom/google/gson/a;

    const-class p3, Ljava/util/Date;

    invoke-direct {p2, p3, p1}, Lcom/google/gson/a;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    .line 583
    new-instance p3, Lcom/google/gson/a;

    const-class v0, Ljava/sql/Timestamp;

    invoke-direct {p3, v0, p1}, Lcom/google/gson/a;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    .line 584
    new-instance v0, Lcom/google/gson/a;

    const-class v1, Ljava/sql/Date;

    invoke-direct {v0, v1, p1}, Lcom/google/gson/a;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    move-object p1, p2

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    if-eq p2, p1, :cond_1

    if-eq p3, p1, :cond_1

    .line 586
    new-instance p1, Lcom/google/gson/a;

    const-class v0, Ljava/util/Date;

    invoke-direct {p1, v0, p2, p3}, Lcom/google/gson/a;-><init>(Ljava/lang/Class;II)V

    .line 587
    new-instance v0, Lcom/google/gson/a;

    const-class v1, Ljava/sql/Timestamp;

    invoke-direct {v0, v1, p2, p3}, Lcom/google/gson/a;-><init>(Ljava/lang/Class;II)V

    .line 588
    new-instance v1, Lcom/google/gson/a;

    const-class v2, Ljava/sql/Date;

    invoke-direct {v1, v2, p2, p3}, Lcom/google/gson/a;-><init>(Ljava/lang/Class;II)V

    move-object p3, v0

    move-object v0, v1

    .line 593
    :goto_0
    const-class p2, Ljava/util/Date;

    invoke-static {p2, p1}, Lcom/google/gson/internal/bind/i;->a(Ljava/lang/Class;Lcom/google/gson/v;)Lcom/google/gson/w;

    move-result-object p1

    invoke-interface {p4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 594
    const-class p1, Ljava/sql/Timestamp;

    invoke-static {p1, p3}, Lcom/google/gson/internal/bind/i;->a(Ljava/lang/Class;Lcom/google/gson/v;)Lcom/google/gson/w;

    move-result-object p1

    invoke-interface {p4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 595
    const-class p1, Ljava/sql/Date;

    invoke-static {p1, v0}, Lcom/google/gson/internal/bind/i;->a(Ljava/lang/Class;Lcom/google/gson/v;)Lcom/google/gson/w;

    move-result-object p1

    invoke-interface {p4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_1
    return-void
.end method


# virtual methods
.method public Hk()Lcom/google/gson/f;
    .locals 1

    const/4 v0, 0x1

    .line 145
    iput-boolean v0, p0, Lcom/google/gson/f;->aUE:Z

    return-object p0
.end method

.method public Hl()Lcom/google/gson/f;
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    invoke-virtual {v0}, Lcom/google/gson/internal/Excluder;->Id()Lcom/google/gson/internal/Excluder;

    move-result-object v0

    iput-object v0, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    return-object p0
.end method

.method public Hm()Lcom/google/gson/f;
    .locals 1

    const/4 v0, 0x1

    .line 168
    iput-boolean v0, p0, Lcom/google/gson/f;->aUC:Z

    return-object p0
.end method

.method public Hn()Lcom/google/gson/f;
    .locals 1

    const/4 v0, 0x1

    .line 249
    iput-boolean v0, p0, Lcom/google/gson/f;->aUS:Z

    return-object p0
.end method

.method public Ho()Lcom/google/gson/f;
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    invoke-virtual {v0}, Lcom/google/gson/internal/Excluder;->Ic()Lcom/google/gson/internal/Excluder;

    move-result-object v0

    iput-object v0, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    return-object p0
.end method

.method public Hp()Lcom/google/gson/f;
    .locals 1

    const/4 v0, 0x1

    .line 361
    iput-boolean v0, p0, Lcom/google/gson/f;->aUF:Z

    return-object p0
.end method

.method public Hq()Lcom/google/gson/f;
    .locals 1

    const/4 v0, 0x1

    .line 374
    iput-boolean v0, p0, Lcom/google/gson/f;->aUG:Z

    return-object p0
.end method

.method public Hr()Lcom/google/gson/f;
    .locals 1

    const/4 v0, 0x0

    .line 386
    iput-boolean v0, p0, Lcom/google/gson/f;->aUU:Z

    return-object p0
.end method

.method public Hs()Lcom/google/gson/f;
    .locals 1

    const/4 v0, 0x1

    .line 551
    iput-boolean v0, p0, Lcom/google/gson/f;->aUT:Z

    return-object p0
.end method

.method public Ht()Lcom/google/gson/e;
    .locals 14

    .line 562
    new-instance v12, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/google/gson/f;->aUy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/google/gson/f;->aUO:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x3

    invoke-direct {v12, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 563
    iget-object v0, p0, Lcom/google/gson/f;->aUy:Ljava/util/List;

    invoke-interface {v12, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 564
    invoke-static {v12}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 565
    iget-object v0, p0, Lcom/google/gson/f;->aUO:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 566
    iget-object v0, p0, Lcom/google/gson/f;->aUO:Ljava/util/List;

    invoke-interface {v12, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 567
    iget-object v0, p0, Lcom/google/gson/f;->aUP:Ljava/lang/String;

    iget v1, p0, Lcom/google/gson/f;->aUQ:I

    iget v2, p0, Lcom/google/gson/f;->aUR:I

    invoke-direct {p0, v0, v1, v2, v12}, Lcom/google/gson/f;->a(Ljava/lang/String;IILjava/util/List;)V

    .line 569
    new-instance v13, Lcom/google/gson/e;

    iget-object v1, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    iget-object v2, p0, Lcom/google/gson/f;->aUM:Lcom/google/gson/d;

    iget-object v3, p0, Lcom/google/gson/f;->aUN:Ljava/util/Map;

    iget-boolean v4, p0, Lcom/google/gson/f;->aUC:Z

    iget-boolean v5, p0, Lcom/google/gson/f;->aUS:Z

    iget-boolean v6, p0, Lcom/google/gson/f;->aUE:Z

    iget-boolean v7, p0, Lcom/google/gson/f;->aUU:Z

    iget-boolean v8, p0, Lcom/google/gson/f;->aUF:Z

    iget-boolean v9, p0, Lcom/google/gson/f;->aUG:Z

    iget-boolean v10, p0, Lcom/google/gson/f;->aUT:Z

    iget-object v11, p0, Lcom/google/gson/f;->aUL:Lcom/google/gson/LongSerializationPolicy;

    move-object v0, v13

    invoke-direct/range {v0 .. v12}, Lcom/google/gson/e;-><init>(Lcom/google/gson/internal/Excluder;Lcom/google/gson/d;Ljava/util/Map;ZZZZZZZLcom/google/gson/LongSerializationPolicy;Ljava/util/List;)V

    return-object v13
.end method

.method public a(Lcom/google/gson/FieldNamingPolicy;)Lcom/google/gson/f;
    .locals 0

    .line 286
    iput-object p1, p0, Lcom/google/gson/f;->aUM:Lcom/google/gson/d;

    return-object p0
.end method

.method public a(Lcom/google/gson/b;)Lcom/google/gson/f;
    .locals 3

    .line 333
    iget-object v0, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Lcom/google/gson/internal/Excluder;->a(Lcom/google/gson/b;ZZ)Lcom/google/gson/internal/Excluder;

    move-result-object p1

    iput-object p1, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    return-object p0
.end method

.method public a(Lcom/google/gson/d;)Lcom/google/gson/f;
    .locals 0

    .line 299
    iput-object p1, p0, Lcom/google/gson/f;->aUM:Lcom/google/gson/d;

    return-object p0
.end method

.method public a(Lcom/google/gson/w;)Lcom/google/gson/f;
    .locals 1

    .line 498
    iget-object v0, p0, Lcom/google/gson/f;->aUy:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public a(Ljava/lang/Class;Ljava/lang/Object;)Lcom/google/gson/f;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")",
            "Lcom/google/gson/f;"
        }
    .end annotation

    .line 518
    instance-of v0, p2, Lcom/google/gson/s;

    if-nez v0, :cond_1

    instance-of v1, p2, Lcom/google/gson/j;

    if-nez v1, :cond_1

    instance-of v1, p2, Lcom/google/gson/v;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    invoke-static {v1}, Lcom/google/gson/internal/a;->checkArgument(Z)V

    .line 521
    instance-of v1, p2, Lcom/google/gson/j;

    if-nez v1, :cond_2

    if-eqz v0, :cond_3

    .line 522
    :cond_2
    iget-object v0, p0, Lcom/google/gson/f;->aUO:Ljava/util/List;

    invoke-static {p1, p2}, Lcom/google/gson/internal/bind/TreeTypeAdapter;->b(Ljava/lang/Class;Ljava/lang/Object;)Lcom/google/gson/w;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 524
    :cond_3
    instance-of v0, p2, Lcom/google/gson/v;

    if-eqz v0, :cond_4

    .line 525
    iget-object v0, p0, Lcom/google/gson/f;->aUy:Ljava/util/List;

    check-cast p2, Lcom/google/gson/v;

    invoke-static {p1, p2}, Lcom/google/gson/internal/bind/i;->b(Ljava/lang/Class;Lcom/google/gson/v;)Lcom/google/gson/w;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    return-object p0
.end method

.method public a(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/f;
    .locals 3

    .line 472
    instance-of v0, p2, Lcom/google/gson/s;

    if-nez v0, :cond_1

    instance-of v1, p2, Lcom/google/gson/j;

    if-nez v1, :cond_1

    instance-of v1, p2, Lcom/google/gson/g;

    if-nez v1, :cond_1

    instance-of v1, p2, Lcom/google/gson/v;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    invoke-static {v1}, Lcom/google/gson/internal/a;->checkArgument(Z)V

    .line 476
    instance-of v1, p2, Lcom/google/gson/g;

    if-eqz v1, :cond_2

    .line 477
    iget-object v1, p0, Lcom/google/gson/f;->aUN:Ljava/util/Map;

    move-object v2, p2

    check-cast v2, Lcom/google/gson/g;

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    if-nez v0, :cond_3

    .line 479
    instance-of v0, p2, Lcom/google/gson/j;

    if-eqz v0, :cond_4

    .line 480
    :cond_3
    invoke-static {p1}, Ldef/zx;->k(Ljava/lang/reflect/Type;)Ldef/zx;

    move-result-object v0

    .line 481
    iget-object v1, p0, Lcom/google/gson/f;->aUy:Ljava/util/List;

    invoke-static {v0, p2}, Lcom/google/gson/internal/bind/TreeTypeAdapter;->b(Ldef/zx;Ljava/lang/Object;)Lcom/google/gson/w;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 483
    :cond_4
    instance-of v0, p2, Lcom/google/gson/v;

    if-eqz v0, :cond_5

    .line 484
    iget-object v0, p0, Lcom/google/gson/f;->aUy:Ljava/util/List;

    invoke-static {p1}, Ldef/zx;->k(Ljava/lang/reflect/Type;)Ldef/zx;

    move-result-object p1

    check-cast p2, Lcom/google/gson/v;

    invoke-static {p1, p2}, Lcom/google/gson/internal/bind/i;->a(Ldef/zx;Lcom/google/gson/v;)Lcom/google/gson/w;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    return-object p0
.end method

.method public varargs a([Lcom/google/gson/b;)Lcom/google/gson/f;
    .locals 5

    .line 314
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 315
    iget-object v3, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    const/4 v4, 0x1

    invoke-virtual {v3, v2, v4, v4}, Lcom/google/gson/internal/Excluder;->a(Lcom/google/gson/b;ZZ)Lcom/google/gson/internal/Excluder;

    move-result-object v2

    iput-object v2, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public aB(II)Lcom/google/gson/f;
    .locals 0

    .line 448
    iput p1, p0, Lcom/google/gson/f;->aUQ:I

    .line 449
    iput p2, p0, Lcom/google/gson/f;->aUR:I

    const/4 p1, 0x0

    .line 450
    iput-object p1, p0, Lcom/google/gson/f;->aUP:Ljava/lang/String;

    return-object p0
.end method

.method public b(Lcom/google/gson/LongSerializationPolicy;)Lcom/google/gson/f;
    .locals 0

    .line 273
    iput-object p1, p0, Lcom/google/gson/f;->aUL:Lcom/google/gson/LongSerializationPolicy;

    return-object p0
.end method

.method public b(Lcom/google/gson/b;)Lcom/google/gson/f;
    .locals 3

    .line 350
    iget-object v0, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Lcom/google/gson/internal/Excluder;->a(Lcom/google/gson/b;ZZ)Lcom/google/gson/internal/Excluder;

    move-result-object p1

    iput-object p1, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    return-object p0
.end method

.method public ch(Ljava/lang/String;)Lcom/google/gson/f;
    .locals 0

    .line 408
    iput-object p1, p0, Lcom/google/gson/f;->aUP:Ljava/lang/String;

    return-object p0
.end method

.method public eF(I)Lcom/google/gson/f;
    .locals 0

    .line 427
    iput p1, p0, Lcom/google/gson/f;->aUQ:I

    const/4 p1, 0x0

    .line 428
    iput-object p1, p0, Lcom/google/gson/f;->aUP:Ljava/lang/String;

    return-object p0
.end method

.method public varargs k([I)Lcom/google/gson/f;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    invoke-virtual {v0, p1}, Lcom/google/gson/internal/Excluder;->l([I)Lcom/google/gson/internal/Excluder;

    move-result-object p1

    iput-object p1, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    return-object p0
.end method

.method public q(D)Lcom/google/gson/f;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    invoke-virtual {v0, p1, p2}, Lcom/google/gson/internal/Excluder;->r(D)Lcom/google/gson/internal/Excluder;

    move-result-object p1

    iput-object p1, p0, Lcom/google/gson/f;->aUA:Lcom/google/gson/internal/Excluder;

    return-object p0
.end method
