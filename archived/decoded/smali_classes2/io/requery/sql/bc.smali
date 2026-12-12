.class public Lio/requery/sql/bc;
.super Ljava/lang/Object;
.source "SchemaModifier.java"

# interfaces
.implements Lio/requery/sql/p;


# instance fields
.field private final configuration:Lio/requery/sql/m;

.field private final dHN:Lio/requery/sql/p;

.field private final dIp:Lio/requery/sql/k;

.field private dIu:Lio/requery/sql/av$b;

.field private mapping:Lio/requery/sql/ak;

.field private final model:Lio/requery/meta/f;

.field private platform:Lio/requery/sql/aq;


# direct methods
.method public constructor <init>(Lio/requery/sql/m;)V
    .locals 2

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Lio/requery/sql/bc;->configuration:Lio/requery/sql/m;

    .line 79
    invoke-interface {p1}, Lio/requery/sql/m;->aJG()Lio/requery/sql/p;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/bc;->dHN:Lio/requery/sql/p;

    .line 80
    invoke-interface {p1}, Lio/requery/sql/m;->aJL()Lio/requery/sql/aq;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/bc;->platform:Lio/requery/sql/aq;

    .line 81
    invoke-interface {p1}, Lio/requery/sql/m;->aJK()Lio/requery/meta/f;

    move-result-object v0

    invoke-static {v0}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/f;

    iput-object v0, p0, Lio/requery/sql/bc;->model:Lio/requery/meta/f;

    .line 82
    invoke-interface {p1}, Lio/requery/sql/m;->aJJ()Lio/requery/sql/ak;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/bc;->mapping:Lio/requery/sql/ak;

    .line 83
    new-instance v0, Lio/requery/sql/k;

    .line 84
    invoke-interface {p1}, Lio/requery/sql/m;->aJR()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Lio/requery/sql/k;-><init>(Ljava/util/Set;)V

    iput-object v0, p0, Lio/requery/sql/bc;->dIp:Lio/requery/sql/k;

    .line 85
    invoke-interface {p1}, Lio/requery/sql/m;->aJV()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 86
    iget-object p1, p0, Lio/requery/sql/bc;->dIp:Lio/requery/sql/k;

    new-instance v0, Lio/requery/sql/ai;

    invoke-direct {v0}, Lio/requery/sql/ai;-><init>()V

    invoke-virtual {p1, v0}, Lio/requery/sql/k;->a(Lio/requery/sql/bj;)V

    :cond_0
    return-void
.end method

.method public constructor <init>(Ljavax/sql/DataSource;Lio/requery/meta/f;)V
    .locals 1

    .line 69
    new-instance v0, Lio/requery/sql/n;

    invoke-direct {v0, p1, p2}, Lio/requery/sql/n;-><init>(Ljavax/sql/CommonDataSource;Lio/requery/meta/f;)V

    invoke-virtual {v0}, Lio/requery/sql/n;->aJY()Lio/requery/sql/m;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/requery/sql/bc;-><init>(Lio/requery/sql/m;)V

    return-void
.end method

.method static synthetic a(Lio/requery/sql/bc;)Lio/requery/sql/aq;
    .locals 0

    .line 52
    iget-object p0, p0, Lio/requery/sql/bc;->platform:Lio/requery/sql/aq;

    return-object p0
.end method

.method private a(Lio/requery/sql/av;Lio/requery/ReferentialAction;)V
    .locals 3

    .line 525
    sget-object v0, Lio/requery/sql/bc$4;->dJX:[I

    invoke-virtual {p2}, Lio/requery/ReferentialAction;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    .line 539
    :pswitch_0
    new-array p2, v0, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->SET:Lio/requery/sql/Keyword;

    aput-object v0, p2, v1

    sget-object v0, Lio/requery/sql/Keyword;->NULL:Lio/requery/sql/Keyword;

    aput-object v0, p2, v2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 536
    :pswitch_1
    new-array p2, v0, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->SET:Lio/requery/sql/Keyword;

    aput-object v0, p2, v1

    sget-object v0, Lio/requery/sql/Keyword;->DEFAULT:Lio/requery/sql/Keyword;

    aput-object v0, p2, v2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 533
    :pswitch_2
    new-array p2, v2, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->RESTRICT:Lio/requery/sql/Keyword;

    aput-object v0, p2, v1

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 530
    :pswitch_3
    new-array p2, v0, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->NO:Lio/requery/sql/Keyword;

    aput-object v0, p2, v1

    sget-object v0, Lio/requery/sql/Keyword;->ACTION:Lio/requery/sql/Keyword;

    aput-object v0, p2, v2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    goto :goto_0

    .line 527
    :pswitch_4
    new-array p2, v2, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->CASCADE:Lio/requery/sql/Keyword;

    aput-object v0, p2, v1

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a(Lio/requery/sql/av;Lio/requery/meta/a;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/av;",
            "Lio/requery/meta/a<",
            "**>;Z)V"
        }
    .end annotation

    .line 550
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    .line 551
    iget-object v0, p0, Lio/requery/sql/bc;->mapping:Lio/requery/sql/ak;

    invoke-interface {v0, p2}, Lio/requery/sql/ak;->q(Lio/requery/meta/a;)Lio/requery/sql/z;

    move-result-object v0

    .line 552
    iget-object v1, p0, Lio/requery/sql/bc;->platform:Lio/requery/sql/aq;

    invoke-interface {v1}, Lio/requery/sql/aq;->aKE()Lio/requery/sql/aa;

    move-result-object v1

    .line 554
    invoke-interface {p2}, Lio/requery/meta/a;->aGQ()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_0

    invoke-interface {v1}, Lio/requery/sql/aa;->aJx()Z

    move-result v2

    if-nez v2, :cond_9

    .line 557
    :cond_0
    invoke-interface {v0}, Lio/requery/sql/z;->aJC()Ljava/lang/Object;

    move-result-object v2

    .line 559
    invoke-interface {p2}, Lio/requery/meta/a;->aGv()Lio/requery/d;

    move-result-object v5

    if-nez v5, :cond_1

    .line 560
    iget-object v6, p0, Lio/requery/sql/bc;->mapping:Lio/requery/sql/ak;

    instance-of v6, v6, Lio/requery/sql/ae;

    if-eqz v6, :cond_1

    .line 561
    iget-object v5, p0, Lio/requery/sql/bc;->mapping:Lio/requery/sql/ak;

    check-cast v5, Lio/requery/sql/ae;

    .line 562
    invoke-interface {p2}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v6}, Lio/requery/sql/ae;->aB(Ljava/lang/Class;)Lio/requery/d;

    move-result-object v5

    .line 564
    :cond_1
    invoke-interface {v0}, Lio/requery/sql/z;->aJA()Z

    move-result v6

    if-nez v6, :cond_3

    if-eqz v5, :cond_2

    .line 565
    invoke-interface {v5}, Lio/requery/d;->getPersistedSize()Ljava/lang/Integer;

    move-result-object v6

    if-eqz v6, :cond_2

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v6, 0x1

    .line 567
    :goto_1
    invoke-interface {p2}, Lio/requery/meta/a;->aGy()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_4

    invoke-interface {p2}, Lio/requery/meta/a;->aGy()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_4

    .line 568
    invoke-interface {p2}, Lio/requery/meta/a;->aGy()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    goto :goto_2

    :cond_4
    if-eqz v6, :cond_8

    .line 571
    invoke-interface {p2}, Lio/requery/meta/a;->aGD()Ljava/lang/Integer;

    move-result-object v6

    if-nez v6, :cond_5

    if-eqz v5, :cond_5

    .line 573
    invoke-interface {v5}, Lio/requery/d;->getPersistedSize()Ljava/lang/Integer;

    move-result-object v6

    :cond_5
    if-nez v6, :cond_6

    .line 576
    invoke-interface {v0}, Lio/requery/sql/z;->aJB()Ljava/lang/Integer;

    move-result-object v6

    :cond_6
    if-nez v6, :cond_7

    const/16 v5, 0xff

    .line 579
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 581
    :cond_7
    invoke-virtual {p1, v2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object v2

    .line 582
    invoke-virtual {v2}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object v2

    .line 583
    invoke-virtual {v2, v6}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object v2

    .line 584
    invoke-virtual {v2}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    goto :goto_2

    .line 586
    :cond_8
    invoke-virtual {p1, v2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 588
    :goto_2
    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 591
    :cond_9
    invoke-interface {v0}, Lio/requery/sql/z;->aJD()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 593
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object v0

    invoke-virtual {v0}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 596
    :cond_a
    invoke-interface {p2}, Lio/requery/meta/a;->aGS()Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_d

    invoke-interface {p2}, Lio/requery/meta/a;->aGP()Z

    move-result v0

    if-nez v0, :cond_d

    .line 597
    invoke-interface {p2}, Lio/requery/meta/a;->aGQ()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {v1}, Lio/requery/sql/aa;->aJy()Z

    move-result v0

    if-nez v0, :cond_b

    .line 598
    invoke-interface {v1, p1, p2}, Lio/requery/sql/aa;->a(Lio/requery/sql/av;Lio/requery/meta/a;)V

    .line 599
    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 602
    :cond_b
    invoke-interface {p2}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-ne v0, v4, :cond_c

    .line 603
    new-array v0, v2, [Lio/requery/sql/Keyword;

    sget-object v5, Lio/requery/sql/Keyword;->PRIMARY:Lio/requery/sql/Keyword;

    aput-object v5, v0, v3

    sget-object v5, Lio/requery/sql/Keyword;->KEY:Lio/requery/sql/Keyword;

    aput-object v5, v0, v4

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 605
    :cond_c
    invoke-interface {p2}, Lio/requery/meta/a;->aGQ()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {v1}, Lio/requery/sql/aa;->aJy()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 606
    invoke-interface {v1, p1, p2}, Lio/requery/sql/aa;->a(Lio/requery/sql/av;Lio/requery/meta/a;)V

    .line 607
    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_3

    .line 609
    :cond_d
    invoke-interface {p2}, Lio/requery/meta/a;->aGQ()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 610
    invoke-interface {v1, p1, p2}, Lio/requery/sql/aa;->a(Lio/requery/sql/av;Lio/requery/meta/a;)V

    .line 611
    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 613
    :cond_e
    :goto_3
    invoke-interface {p2}, Lio/requery/meta/a;->aGs()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-interface {p2}, Lio/requery/meta/a;->aGs()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_f

    .line 614
    new-array v0, v4, [Lio/requery/sql/Keyword;

    sget-object v1, Lio/requery/sql/Keyword;->COLLATE:Lio/requery/sql/Keyword;

    aput-object v1, v0, v3

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 615
    invoke-interface {p2}, Lio/requery/meta/a;->aGs()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 616
    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 618
    :cond_f
    invoke-interface {p2}, Lio/requery/meta/a;->aGx()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-interface {p2}, Lio/requery/meta/a;->aGx()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_10

    .line 619
    new-array v0, v4, [Lio/requery/sql/Keyword;

    sget-object v1, Lio/requery/sql/Keyword;->DEFAULT:Lio/requery/sql/Keyword;

    aput-object v1, v0, v3

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 620
    invoke-interface {p2}, Lio/requery/meta/a;->aGx()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 621
    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 623
    :cond_10
    invoke-interface {p2}, Lio/requery/meta/a;->aGU()Z

    move-result v0

    if-nez v0, :cond_11

    .line 624
    new-array v0, v2, [Lio/requery/sql/Keyword;

    sget-object v1, Lio/requery/sql/Keyword;->NOT:Lio/requery/sql/Keyword;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/sql/Keyword;->NULL:Lio/requery/sql/Keyword;

    aput-object v1, v0, v4

    invoke-virtual {p1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    :cond_11
    if-eqz p3, :cond_12

    .line 626
    invoke-interface {p2}, Lio/requery/meta/a;->aGV()Z

    move-result p2

    if-eqz p2, :cond_12

    .line 627
    new-array p2, v4, [Lio/requery/sql/Keyword;

    sget-object p3, Lio/requery/sql/Keyword;->UNIQUE:Lio/requery/sql/Keyword;

    aput-object p3, p2, v3

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    :cond_12
    return-void
.end method

.method private a(Lio/requery/sql/av;Lio/requery/meta/a;ZZ)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/av;",
            "Lio/requery/meta/a<",
            "**>;ZZ)V"
        }
    .end annotation

    .line 467
    iget-object v0, p0, Lio/requery/sql/bc;->model:Lio/requery/meta/f;

    invoke-interface {p2}, Lio/requery/meta/a;->aGM()Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 468
    invoke-interface {p2}, Lio/requery/meta/a;->aGM()Ljava/lang/Class;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-interface {p2}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v1

    .line 467
    :goto_0
    invoke-interface {v0, v1}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object v0

    .line 471
    invoke-interface {p2}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 472
    invoke-interface {p2}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object v1

    invoke-interface {v1}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    goto :goto_1

    .line 474
    :cond_1
    invoke-interface {v0}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    :goto_1
    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez p4, :cond_3

    .line 477
    iget-object p4, p0, Lio/requery/sql/bc;->platform:Lio/requery/sql/aq;

    invoke-interface {p4}, Lio/requery/sql/aq;->aKx()Z

    move-result p4

    if-eqz p4, :cond_2

    if-nez p3, :cond_3

    .line 478
    :cond_2
    new-array p3, v2, [Lio/requery/sql/Keyword;

    sget-object p4, Lio/requery/sql/Keyword;->FOREIGN:Lio/requery/sql/Keyword;

    aput-object p4, p3, v4

    sget-object p4, Lio/requery/sql/Keyword;->KEY:Lio/requery/sql/Keyword;

    aput-object p4, p3, v3

    invoke-virtual {p1, p3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p3

    .line 479
    invoke-virtual {p3}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object p3

    .line 480
    invoke-virtual {p3, p2}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    move-result-object p3

    .line 481
    invoke-virtual {p3}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p3

    .line 482
    invoke-virtual {p3}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_2

    .line 484
    :cond_3
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    const/4 p3, 0x0

    if-eqz v1, :cond_4

    .line 487
    iget-object p3, p0, Lio/requery/sql/bc;->mapping:Lio/requery/sql/ak;

    invoke-interface {p3, v1}, Lio/requery/sql/ak;->q(Lio/requery/meta/a;)Lio/requery/sql/z;

    move-result-object p3

    :cond_4
    if-nez p3, :cond_5

    .line 490
    new-instance p3, Ldef/bta;

    sget-object p4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {p3, p4}, Ldef/bta;-><init>(Ljava/lang/Class;)V

    .line 492
    :cond_5
    invoke-interface {p3}, Lio/requery/sql/z;->aJC()Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p1, p3}, Lio/requery/sql/av;->cN(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 495
    :goto_2
    new-array p3, v3, [Lio/requery/sql/Keyword;

    sget-object p4, Lio/requery/sql/Keyword;->REFERENCES:Lio/requery/sql/Keyword;

    aput-object p4, p3, v4

    invoke-virtual {p1, p3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 496
    invoke-interface {v0}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    if-eqz v1, :cond_6

    .line 498
    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object p3

    .line 499
    invoke-virtual {p3, v1}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    move-result-object p3

    .line 500
    invoke-virtual {p3}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p3

    .line 501
    invoke-virtual {p3}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    .line 504
    :cond_6
    invoke-interface {p2}, Lio/requery/meta/a;->aGz()Lio/requery/ReferentialAction;

    move-result-object p3

    if-eqz p3, :cond_7

    .line 505
    new-array p3, v2, [Lio/requery/sql/Keyword;

    sget-object p4, Lio/requery/sql/Keyword;->ON:Lio/requery/sql/Keyword;

    aput-object p4, p3, v4

    sget-object p4, Lio/requery/sql/Keyword;->DELETE:Lio/requery/sql/Keyword;

    aput-object p4, p3, v3

    invoke-virtual {p1, p3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 506
    invoke-interface {p2}, Lio/requery/meta/a;->aGz()Lio/requery/ReferentialAction;

    move-result-object p3

    invoke-direct {p0, p1, p3}, Lio/requery/sql/bc;->a(Lio/requery/sql/av;Lio/requery/ReferentialAction;)V

    .line 508
    :cond_7
    iget-object p3, p0, Lio/requery/sql/bc;->platform:Lio/requery/sql/aq;

    invoke-interface {p3}, Lio/requery/sql/aq;->aKC()Z

    move-result p3

    if-eqz p3, :cond_8

    if-eqz v1, :cond_8

    .line 509
    invoke-interface {v1}, Lio/requery/meta/a;->aGQ()Z

    move-result p3

    if-nez p3, :cond_8

    invoke-interface {p2}, Lio/requery/meta/a;->aGN()Lio/requery/ReferentialAction;

    move-result-object p3

    if-eqz p3, :cond_8

    .line 510
    new-array p3, v2, [Lio/requery/sql/Keyword;

    sget-object p4, Lio/requery/sql/Keyword;->ON:Lio/requery/sql/Keyword;

    aput-object p4, p3, v4

    sget-object p4, Lio/requery/sql/Keyword;->UPDATE:Lio/requery/sql/Keyword;

    aput-object p4, p3, v3

    invoke-virtual {p1, p3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 511
    invoke-interface {p2}, Lio/requery/meta/a;->aGN()Lio/requery/ReferentialAction;

    move-result-object p3

    invoke-direct {p0, p1, p3}, Lio/requery/sql/bc;->a(Lio/requery/sql/av;Lio/requery/ReferentialAction;)V

    .line 514
    :cond_8
    iget-object p3, p0, Lio/requery/sql/bc;->platform:Lio/requery/sql/aq;

    invoke-interface {p3}, Lio/requery/sql/aq;->aKx()Z

    move-result p3

    if-eqz p3, :cond_a

    .line 515
    invoke-interface {p2}, Lio/requery/meta/a;->aGU()Z

    move-result p3

    if-nez p3, :cond_9

    .line 516
    new-array p3, v2, [Lio/requery/sql/Keyword;

    sget-object p4, Lio/requery/sql/Keyword;->NOT:Lio/requery/sql/Keyword;

    aput-object p4, p3, v4

    sget-object p4, Lio/requery/sql/Keyword;->NULL:Lio/requery/sql/Keyword;

    aput-object p4, p3, v3

    invoke-virtual {p1, p3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 518
    :cond_9
    invoke-interface {p2}, Lio/requery/meta/a;->aGV()Z

    move-result p2

    if-eqz p2, :cond_a

    .line 519
    new-array p2, v3, [Lio/requery/sql/Keyword;

    sget-object p3, Lio/requery/sql/Keyword;->UNIQUE:Lio/requery/sql/Keyword;

    aput-object p3, p2, v4

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    :cond_a
    return-void
.end method

.method private a(Lio/requery/sql/av;Ljava/lang/String;Ljava/util/Set;Lio/requery/meta/r;Lio/requery/sql/TableCreationMode;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/av;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "+",
            "Lio/requery/meta/a<",
            "**>;>;",
            "Lio/requery/meta/r<",
            "*>;",
            "Lio/requery/sql/TableCreationMode;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 668
    new-array v1, v0, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->CREATE:Lio/requery/sql/Keyword;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p1, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 669
    invoke-interface {p3}, Ljava/util/Set;->size()I

    move-result v1

    if-lt v1, v0, :cond_0

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    invoke-interface {v1}, Lio/requery/meta/a;->aGV()Z

    move-result v1

    if-nez v1, :cond_1

    .line 670
    :cond_0
    invoke-interface {p4}, Lio/requery/meta/r;->aHl()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 671
    invoke-interface {p4}, Lio/requery/meta/r;->aHl()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 672
    :cond_1
    new-array v1, v0, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->UNIQUE:Lio/requery/sql/Keyword;

    aput-object v2, v1, v3

    invoke-virtual {p1, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 674
    :cond_2
    new-array v1, v0, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->INDEX:Lio/requery/sql/Keyword;

    aput-object v2, v1, v3

    invoke-virtual {p1, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 676
    sget-object v1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    if-ne p5, v1, :cond_3

    const/4 p5, 0x3

    .line 677
    new-array p5, p5, [Lio/requery/sql/Keyword;

    sget-object v1, Lio/requery/sql/Keyword;->IF:Lio/requery/sql/Keyword;

    aput-object v1, p5, v3

    sget-object v1, Lio/requery/sql/Keyword;->NOT:Lio/requery/sql/Keyword;

    aput-object v1, p5, v0

    const/4 v1, 0x2

    sget-object v2, Lio/requery/sql/Keyword;->EXISTS:Lio/requery/sql/Keyword;

    aput-object v2, p5, v1

    invoke-virtual {p1, p5}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 679
    :cond_3
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    new-array p2, v0, [Lio/requery/sql/Keyword;

    sget-object p5, Lio/requery/sql/Keyword;->ON:Lio/requery/sql/Keyword;

    aput-object p5, p2, v3

    .line 680
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    .line 681
    invoke-interface {p4}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    .line 682
    invoke-virtual {p1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object p1

    new-instance p2, Lio/requery/sql/bc$3;

    invoke-direct {p2, p0}, Lio/requery/sql/bc$3;-><init>(Lio/requery/sql/bc;)V

    .line 683
    invoke-virtual {p1, p3, p2}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    .line 689
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    return-void
.end method

.method private a(Ljava/sql/Connection;Lio/requery/sql/TableCreationMode;Lio/requery/meta/r;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/sql/Connection;",
            "Lio/requery/sql/TableCreationMode;",
            "Lio/requery/meta/r<",
            "TT;>;)V"
        }
    .end annotation

    .line 639
    invoke-interface {p3}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v0

    .line 640
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 641
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/a;

    .line 642
    invoke-interface {v2}, Lio/requery/meta/a;->aGR()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 643
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-interface {v2}, Lio/requery/meta/a;->aGB()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 644
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 645
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 647
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "_index"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 649
    :cond_1
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    if-nez v5, :cond_2

    .line 651
    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 653
    :cond_2
    invoke-interface {v5, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 657
    :cond_3
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 658
    invoke-direct {p0}, Lio/requery/sql/bc;->aKP()Lio/requery/sql/av;

    move-result-object v8

    .line 659
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Ljava/util/Set;

    move-object v2, p0

    move-object v3, v8

    move-object v6, p3

    move-object v7, p2

    invoke-direct/range {v2 .. v7}, Lio/requery/sql/bc;->a(Lio/requery/sql/av;Ljava/lang/String;Ljava/util/Set;Lio/requery/meta/r;Lio/requery/sql/TableCreationMode;)V

    .line 660
    invoke-direct {p0, p1, v8}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/av;)V

    goto :goto_1

    :cond_4
    return-void
.end method

.method private a(Ljava/sql/Connection;Lio/requery/sql/av;)V
    .locals 2

    .line 323
    :try_start_0
    invoke-interface {p1}, Ljava/sql/Connection;->createStatement()Ljava/sql/Statement;

    move-result-object p1
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v0, 0x0

    .line 324
    :try_start_1
    invoke-virtual {p2}, Lio/requery/sql/av;->toString()Ljava/lang/String;

    move-result-object p2

    .line 325
    iget-object v1, p0, Lio/requery/sql/bc;->dIp:Lio/requery/sql/k;

    invoke-virtual {v1, p1, p2, v0}, Lio/requery/sql/k;->a(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V

    .line 326
    invoke-interface {p1, p2}, Ljava/sql/Statement;->execute(Ljava/lang/String;)Z

    .line 327
    iget-object p2, p0, Lio/requery/sql/bc;->dIp:Lio/requery/sql/k;

    const/4 v1, 0x0

    invoke-virtual {p2, p1, v1}, Lio/requery/sql/k;->a(Ljava/sql/Statement;I)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 328
    :try_start_2
    invoke-interface {p1}, Ljava/sql/Statement;->close()V
    :try_end_2
    .catch Ljava/sql/SQLException; {:try_start_2 .. :try_end_2} :catch_2

    :cond_0
    return-void

    :catchall_0
    move-exception p2

    goto :goto_0

    :catch_0
    move-exception p2

    move-object v0, p2

    .line 323
    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz p1, :cond_2

    if-eqz v0, :cond_1

    .line 328
    :try_start_4
    invoke-interface {p1}, Ljava/sql/Statement;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_1
    move-exception p1

    :try_start_5
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    invoke-interface {p1}, Ljava/sql/Statement;->close()V

    :cond_2
    :goto_1
    throw p2
    :try_end_5
    .catch Ljava/sql/SQLException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception p1

    .line 329
    new-instance p2, Lio/requery/w;

    invoke-direct {p2, p1}, Lio/requery/w;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method private a(Ljava/sql/Statement;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/sql/Statement;",
            "Ljava/util/List<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 224
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/r;

    .line 225
    invoke-direct {p0}, Lio/requery/sql/bc;->aKP()Lio/requery/sql/av;

    move-result-object v1

    const/4 v2, 0x2

    .line 226
    new-array v3, v2, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->DROP:Lio/requery/sql/Keyword;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Lio/requery/sql/Keyword;->TABLE:Lio/requery/sql/Keyword;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v1, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 227
    iget-object v3, p0, Lio/requery/sql/bc;->platform:Lio/requery/sql/aq;

    invoke-interface {v3}, Lio/requery/sql/aq;->aKz()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 228
    new-array v2, v2, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->IF:Lio/requery/sql/Keyword;

    aput-object v3, v2, v5

    sget-object v3, Lio/requery/sql/Keyword;->EXISTS:Lio/requery/sql/Keyword;

    aput-object v3, v2, v6

    invoke-virtual {v1, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 230
    :cond_0
    invoke-interface {v0}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 232
    :try_start_0
    invoke-virtual {v1}, Lio/requery/sql/av;->toString()Ljava/lang/String;

    move-result-object v0

    .line 233
    iget-object v1, p0, Lio/requery/sql/bc;->dIp:Lio/requery/sql/k;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v0, v2}, Lio/requery/sql/k;->a(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V

    .line 234
    invoke-interface {p1, v0}, Ljava/sql/Statement;->execute(Ljava/lang/String;)Z

    .line 235
    iget-object v0, p0, Lio/requery/sql/bc;->dIp:Lio/requery/sql/k;

    invoke-virtual {v0, p1, v5}, Lio/requery/sql/k;->a(Ljava/sql/Statement;I)V
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 237
    iget-object v1, p0, Lio/requery/sql/bc;->platform:Lio/requery/sql/aq;

    invoke-interface {v1}, Lio/requery/sql/aq;->aKz()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 238
    :cond_1
    throw v0

    :cond_2
    return-void
.end method

.method private aKP()Lio/requery/sql/av;
    .locals 10

    .line 103
    iget-object v0, p0, Lio/requery/sql/bc;->dIu:Lio/requery/sql/av$b;

    if-nez v0, :cond_2

    .line 104
    :try_start_0
    invoke-virtual {p0}, Lio/requery/sql/bc;->getConnection()Ljava/sql/Connection;

    move-result-object v0
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v1, 0x0

    .line 105
    :try_start_1
    invoke-interface {v0}, Ljava/sql/Connection;->getMetaData()Ljava/sql/DatabaseMetaData;

    move-result-object v2

    invoke-interface {v2}, Ljava/sql/DatabaseMetaData;->getIdentifierQuoteString()Ljava/lang/String;

    move-result-object v4

    .line 106
    new-instance v2, Lio/requery/sql/av$b;

    const/4 v5, 0x1

    iget-object v3, p0, Lio/requery/sql/bc;->configuration:Lio/requery/sql/m;

    .line 107
    invoke-interface {v3}, Lio/requery/sql/m;->aJO()Ldef/bts;

    move-result-object v6

    iget-object v3, p0, Lio/requery/sql/bc;->configuration:Lio/requery/sql/m;

    .line 108
    invoke-interface {v3}, Lio/requery/sql/m;->aJP()Ldef/bts;

    move-result-object v7

    iget-object v3, p0, Lio/requery/sql/bc;->configuration:Lio/requery/sql/m;

    .line 109
    invoke-interface {v3}, Lio/requery/sql/m;->aJM()Z

    move-result v8

    iget-object v3, p0, Lio/requery/sql/bc;->configuration:Lio/requery/sql/m;

    .line 110
    invoke-interface {v3}, Lio/requery/sql/m;->aJN()Z

    move-result v9

    move-object v3, v2

    invoke-direct/range {v3 .. v9}, Lio/requery/sql/av$b;-><init>(Ljava/lang/String;ZLdef/bts;Ldef/bts;ZZ)V

    iput-object v2, p0, Lio/requery/sql/bc;->dIu:Lio/requery/sql/av$b;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_2

    .line 111
    :try_start_2
    invoke-interface {v0}, Ljava/sql/Connection;->close()V
    :try_end_2
    .catch Ljava/sql/SQLException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catchall_0
    move-exception v2

    goto :goto_0

    :catch_0
    move-exception v1

    .line 104
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz v0, :cond_1

    if-eqz v1, :cond_0

    .line 111
    :try_start_4
    invoke-interface {v0}, Ljava/sql/Connection;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_1
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    invoke-interface {v0}, Ljava/sql/Connection;->close()V

    :cond_1
    :goto_1
    throw v2
    :try_end_5
    .catch Ljava/sql/SQLException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception v0

    .line 112
    new-instance v1, Lio/requery/w;

    invoke-direct {v1, v0}, Lio/requery/w;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 115
    :cond_2
    :goto_2
    new-instance v0, Lio/requery/sql/av;

    iget-object v1, p0, Lio/requery/sql/bc;->dIu:Lio/requery/sql/av$b;

    invoke-direct {v0, v1}, Lio/requery/sql/av;-><init>(Lio/requery/sql/av$b;)V

    return-object v0
.end method

.method private aKR()Ljava/util/ArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lio/requery/meta/r<",
            "*>;>;"
        }
    .end annotation

    .line 336
    new-instance v0, Ljava/util/ArrayDeque;

    iget-object v1, p0, Lio/requery/sql/bc;->model:Lio/requery/meta/f;

    invoke-interface {v1}, Lio/requery/meta/f;->aHm()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(Ljava/util/Collection;)V

    .line 337
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 338
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    .line 339
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/r;

    .line 341
    invoke-interface {v2}, Lio/requery/meta/r;->aHd()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 345
    :cond_0
    invoke-direct {p0, v2}, Lio/requery/sql/bc;->f(Lio/requery/meta/r;)Ljava/util/Set;

    move-result-object v3

    .line 346
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/meta/r;

    .line 347
    invoke-direct {p0, v5}, Lio/requery/sql/bc;->f(Lio/requery/meta/r;)Ljava/util/Set;

    move-result-object v6

    .line 348
    invoke-interface {v6, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_1

    .line 349
    :cond_1
    new-instance v0, Lio/requery/sql/h;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "circular reference detected between "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 350
    invoke-interface {v2}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " and "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v5}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lio/requery/sql/h;-><init>(Ljava/lang/String;)V

    throw v0

    .line 353
    :cond_2
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->containsAll(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_2

    .line 357
    :cond_3
    invoke-virtual {v0, v2}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    goto :goto_0

    .line 354
    :cond_4
    :goto_2
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 355
    invoke-virtual {v0, v2}, Ljava/util/ArrayDeque;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    return-object v1
.end method

.method private c(Lio/requery/sql/av;Lio/requery/meta/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/av;",
            "Lio/requery/meta/a<",
            "**>;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 545
    invoke-direct {p0, p1, p2, v0}, Lio/requery/sql/bc;->a(Lio/requery/sql/av;Lio/requery/meta/a;Z)V

    return-void
.end method

.method private f(Lio/requery/meta/r;)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/r<",
            "*>;)",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;"
        }
    .end annotation

    .line 364
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 365
    invoke-interface {p1}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/a;

    .line 366
    invoke-interface {v2}, Lio/requery/meta/a;->aGP()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 367
    invoke-interface {v2}, Lio/requery/meta/a;->aGM()Ljava/lang/Class;

    move-result-object v3

    if-nez v3, :cond_1

    .line 368
    invoke-interface {v2}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v2

    goto :goto_0

    .line 369
    :cond_1
    invoke-interface {v2}, Lio/requery/meta/a;->aGM()Ljava/lang/Class;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_0

    .line 371
    iget-object v3, p0, Lio/requery/sql/bc;->model:Lio/requery/meta/f;

    invoke-interface {v3}, Lio/requery/meta/f;->aHm()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/meta/r;

    if-eq p1, v4, :cond_2

    .line 372
    invoke-interface {v4}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 373
    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 379
    :cond_3
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public a(Lio/requery/meta/r;Lio/requery/sql/TableCreationMode;)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/meta/r<",
            "TT;>;",
            "Lio/requery/sql/TableCreationMode;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 391
    invoke-interface {p1}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v0

    .line 393
    invoke-direct {p0}, Lio/requery/sql/bc;->aKP()Lio/requery/sql/av;

    move-result-object v1

    const/4 v2, 0x1

    .line 394
    new-array v3, v2, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->CREATE:Lio/requery/sql/Keyword;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 395
    invoke-interface {p1}, Lio/requery/meta/r;->aHk()[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 396
    invoke-interface {p1}, Lio/requery/meta/r;->aHk()[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_0

    aget-object v7, v3, v6

    .line 397
    invoke-virtual {v1, v7, v2}, Lio/requery/sql/av;->e(Ljava/lang/Object;Z)Lio/requery/sql/av;

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 400
    :cond_0
    new-array v3, v2, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->TABLE:Lio/requery/sql/Keyword;

    aput-object v4, v3, v5

    invoke-virtual {v1, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 401
    sget-object v3, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    const/4 v4, 0x2

    if-ne p2, v3, :cond_1

    const/4 p2, 0x3

    .line 402
    new-array p2, p2, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->IF:Lio/requery/sql/Keyword;

    aput-object v3, p2, v5

    sget-object v3, Lio/requery/sql/Keyword;->NOT:Lio/requery/sql/Keyword;

    aput-object v3, p2, v2

    sget-object v3, Lio/requery/sql/Keyword;->EXISTS:Lio/requery/sql/Keyword;

    aput-object v3, p2, v4

    invoke-virtual {v1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 404
    :cond_1
    invoke-virtual {v1, v0}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 405
    invoke-virtual {v1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 409
    new-instance p2, Lio/requery/sql/bc$1;

    invoke-direct {p2, p0}, Lio/requery/sql/bc$1;-><init>(Lio/requery/sql/bc;)V

    .line 424
    invoke-interface {p1}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v0

    .line 425
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v6, 0x0

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lio/requery/meta/a;

    .line 426
    invoke-interface {p2, v7}, Ldef/btt;->test(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    if-lez v6, :cond_3

    .line 428
    invoke-virtual {v1}, Lio/requery/sql/av;->aKN()Lio/requery/sql/av;

    .line 430
    :cond_3
    invoke-direct {p0, v1, v7}, Lio/requery/sql/bc;->c(Lio/requery/sql/av;Lio/requery/meta/a;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 435
    :cond_4
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_5
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/a;

    .line 436
    invoke-interface {v0}, Lio/requery/meta/a;->aGP()Z

    move-result v3

    if-eqz v3, :cond_5

    if-lez v6, :cond_6

    .line 438
    invoke-virtual {v1}, Lio/requery/sql/av;->aKN()Lio/requery/sql/av;

    .line 440
    :cond_6
    invoke-direct {p0, v1, v0, v2, v5}, Lio/requery/sql/bc;->a(Lio/requery/sql/av;Lio/requery/meta/a;ZZ)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 445
    :cond_7
    invoke-interface {p1}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result p2

    if-le p2, v2, :cond_9

    if-lez v6, :cond_8

    .line 447
    invoke-virtual {v1}, Lio/requery/sql/av;->aKN()Lio/requery/sql/av;

    .line 449
    :cond_8
    new-array p2, v4, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->PRIMARY:Lio/requery/sql/Keyword;

    aput-object v0, p2, v5

    sget-object v0, Lio/requery/sql/Keyword;->KEY:Lio/requery/sql/Keyword;

    aput-object v0, p2, v2

    invoke-virtual {v1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 450
    invoke-virtual {v1}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    .line 451
    invoke-interface {p1}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object p1

    new-instance p2, Lio/requery/sql/bc$2;

    invoke-direct {p2, p0}, Lio/requery/sql/bc$2;-><init>(Lio/requery/sql/bc;)V

    invoke-virtual {v1, p1, p2}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    .line 458
    invoke-virtual {v1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    .line 460
    :cond_9
    invoke-virtual {v1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    .line 461
    invoke-virtual {v1}, Lio/requery/sql/av;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public a(Lio/requery/sql/TableCreationMode;)V
    .locals 3

    .line 125
    :try_start_0
    invoke-virtual {p0}, Lio/requery/sql/bc;->getConnection()Ljava/sql/Connection;

    move-result-object v0
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 126
    :try_start_1
    invoke-interface {v0, v2}, Ljava/sql/Connection;->setAutoCommit(Z)V

    const/4 v2, 0x1

    .line 127
    invoke-virtual {p0, v0, p1, v2}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/TableCreationMode;Z)V

    .line 128
    invoke-interface {v0}, Ljava/sql/Connection;->commit()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_0

    .line 129
    :try_start_2
    invoke-interface {v0}, Ljava/sql/Connection;->close()V
    :try_end_2
    .catch Ljava/sql/SQLException; {:try_start_2 .. :try_end_2} :catch_2

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 125
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz v0, :cond_2

    if-eqz v1, :cond_1

    .line 129
    :try_start_4
    invoke-interface {v0}, Ljava/sql/Connection;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_1
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    invoke-interface {v0}, Ljava/sql/Connection;->close()V

    :cond_2
    :goto_1
    throw p1
    :try_end_5
    .catch Ljava/sql/SQLException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception p1

    .line 130
    new-instance v0, Lio/requery/sql/bk;

    invoke-direct {v0, p1}, Lio/requery/sql/bk;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public a(Ljava/sql/Connection;Lio/requery/meta/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/sql/Connection;",
            "Lio/requery/meta/a<",
            "TT;*>;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 267
    invoke-virtual {p0, p1, p2, v0}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/meta/a;Z)V

    return-void
.end method

.method public a(Ljava/sql/Connection;Lio/requery/meta/a;Lio/requery/sql/TableCreationMode;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/sql/Connection;",
            "Lio/requery/meta/a<",
            "**>;",
            "Lio/requery/sql/TableCreationMode;",
            ")V"
        }
    .end annotation

    .line 632
    invoke-direct {p0}, Lio/requery/sql/bc;->aKP()Lio/requery/sql/av;

    move-result-object v6

    .line 633
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p2}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_index"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 634
    invoke-static {p2}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {p2}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v4

    move-object v0, p0

    move-object v1, v6

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lio/requery/sql/bc;->a(Lio/requery/sql/av;Ljava/lang/String;Ljava/util/Set;Lio/requery/meta/r;Lio/requery/sql/TableCreationMode;)V

    .line 635
    invoke-direct {p0, p1, v6}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/av;)V

    return-void
.end method

.method public a(Ljava/sql/Connection;Lio/requery/meta/a;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/sql/Connection;",
            "Lio/requery/meta/a<",
            "TT;*>;Z)V"
        }
    .end annotation

    .line 271
    invoke-interface {p2}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v0

    .line 272
    invoke-direct {p0}, Lio/requery/sql/bc;->aKP()Lio/requery/sql/av;

    move-result-object v1

    const/4 v2, 0x2

    .line 273
    new-array v3, v2, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->ALTER:Lio/requery/sql/Keyword;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Lio/requery/sql/Keyword;->TABLE:Lio/requery/sql/Keyword;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v1, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v3

    invoke-interface {v0}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    .line 274
    invoke-interface {p2}, Lio/requery/meta/a;->aGP()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 275
    iget-object p3, p0, Lio/requery/sql/bc;->platform:Lio/requery/sql/aq;

    invoke-interface {p3}, Lio/requery/sql/aq;->aKy()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 277
    new-array p3, v2, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->ADD:Lio/requery/sql/Keyword;

    aput-object v3, p3, v5

    sget-object v3, Lio/requery/sql/Keyword;->COLUMN:Lio/requery/sql/Keyword;

    aput-object v3, p3, v6

    invoke-virtual {v1, p3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 278
    invoke-direct {p0, v1, p2}, Lio/requery/sql/bc;->c(Lio/requery/sql/av;Lio/requery/meta/a;)V

    .line 279
    invoke-direct {p0, p1, v1}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/av;)V

    .line 280
    invoke-direct {p0}, Lio/requery/sql/bc;->aKP()Lio/requery/sql/av;

    move-result-object v1

    .line 281
    new-array p3, v2, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->ALTER:Lio/requery/sql/Keyword;

    aput-object v2, p3, v5

    sget-object v2, Lio/requery/sql/Keyword;->TABLE:Lio/requery/sql/Keyword;

    aput-object v2, p3, v6

    invoke-virtual {v1, p3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p3

    .line 282
    invoke-interface {v0}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p3

    new-array v0, v6, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->ADD:Lio/requery/sql/Keyword;

    aput-object v2, v0, v5

    invoke-virtual {p3, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 283
    invoke-direct {p0, v1, p2, v5, v5}, Lio/requery/sql/bc;->a(Lio/requery/sql/av;Lio/requery/meta/a;ZZ)V

    goto :goto_0

    .line 286
    :cond_0
    invoke-direct {p0}, Lio/requery/sql/bc;->aKP()Lio/requery/sql/av;

    move-result-object v1

    .line 287
    new-array p3, v2, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->ALTER:Lio/requery/sql/Keyword;

    aput-object v2, p3, v5

    sget-object v2, Lio/requery/sql/Keyword;->TABLE:Lio/requery/sql/Keyword;

    aput-object v2, p3, v6

    invoke-virtual {v1, p3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p3

    .line 288
    invoke-interface {v0}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p3

    new-array v0, v6, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->ADD:Lio/requery/sql/Keyword;

    aput-object v2, v0, v5

    invoke-virtual {p3, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 289
    invoke-direct {p0, v1, p2, v5, v6}, Lio/requery/sql/bc;->a(Lio/requery/sql/av;Lio/requery/meta/a;ZZ)V

    goto :goto_0

    .line 292
    :cond_1
    new-array v0, v2, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->ADD:Lio/requery/sql/Keyword;

    aput-object v2, v0, v5

    sget-object v2, Lio/requery/sql/Keyword;->COLUMN:Lio/requery/sql/Keyword;

    aput-object v2, v0, v6

    invoke-virtual {v1, v0}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 293
    invoke-direct {p0, v1, p2, p3}, Lio/requery/sql/bc;->a(Lio/requery/sql/av;Lio/requery/meta/a;Z)V

    .line 295
    :goto_0
    invoke-direct {p0, p1, v1}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/av;)V

    return-void
.end method

.method public a(Ljava/sql/Connection;Lio/requery/sql/TableCreationMode;)V
    .locals 2

    .line 173
    invoke-direct {p0}, Lio/requery/sql/bc;->aKR()Ljava/util/ArrayList;

    move-result-object v0

    .line 174
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/r;

    .line 175
    invoke-direct {p0, p1, p2, v1}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/TableCreationMode;Lio/requery/meta/r;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Ljava/sql/Connection;Lio/requery/sql/TableCreationMode;Z)V
    .locals 6

    .line 142
    invoke-direct {p0}, Lio/requery/sql/bc;->aKR()Ljava/util/ArrayList;

    move-result-object v0

    .line 143
    :try_start_0
    invoke-interface {p1}, Ljava/sql/Connection;->createStatement()Ljava/sql/Statement;

    move-result-object v1
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v2, 0x0

    .line 144
    :try_start_1
    sget-object v3, Lio/requery/sql/TableCreationMode;->DROP_CREATE:Lio/requery/sql/TableCreationMode;

    if-ne p2, v3, :cond_0

    .line 145
    invoke-direct {p0}, Lio/requery/sql/bc;->aKR()Ljava/util/ArrayList;

    move-result-object v3

    .line 146
    invoke-static {v3}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 147
    invoke-direct {p0, v1, v3}, Lio/requery/sql/bc;->a(Ljava/sql/Statement;Ljava/util/List;)V

    .line 149
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/meta/r;

    .line 150
    invoke-virtual {p0, v4, p2}, Lio/requery/sql/bc;->a(Lio/requery/meta/r;Lio/requery/sql/TableCreationMode;)Ljava/lang/String;

    move-result-object v4

    .line 151
    iget-object v5, p0, Lio/requery/sql/bc;->dIp:Lio/requery/sql/k;

    invoke-virtual {v5, v1, v4, v2}, Lio/requery/sql/k;->a(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V

    .line 152
    invoke-interface {v1, v4}, Ljava/sql/Statement;->execute(Ljava/lang/String;)Z

    .line 153
    iget-object v4, p0, Lio/requery/sql/bc;->dIp:Lio/requery/sql/k;

    const/4 v5, 0x0

    invoke-virtual {v4, v1, v5}, Lio/requery/sql/k;->a(Ljava/sql/Statement;I)V

    goto :goto_0

    :cond_1
    if-eqz p3, :cond_2

    .line 156
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/r;

    .line 157
    invoke-direct {p0, p1, p2, v0}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/TableCreationMode;Lio/requery/meta/r;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :cond_2
    if-eqz v1, :cond_3

    .line 160
    :try_start_2
    invoke-interface {v1}, Ljava/sql/Statement;->close()V
    :try_end_2
    .catch Ljava/sql/SQLException; {:try_start_2 .. :try_end_2} :catch_2

    :cond_3
    return-void

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v2, p1

    .line 143
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_2
    if-eqz v1, :cond_5

    if-eqz v2, :cond_4

    .line 160
    :try_start_4
    invoke-interface {v1}, Ljava/sql/Statement;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_3

    :catch_1
    move-exception p2

    :try_start_5
    invoke-virtual {v2, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_4
    invoke-interface {v1}, Ljava/sql/Statement;->close()V

    :cond_5
    :goto_3
    throw p1
    :try_end_5
    .catch Ljava/sql/SQLException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception p1

    .line 161
    new-instance p2, Lio/requery/sql/bk;

    invoke-direct {p2, p1}, Lio/requery/sql/bk;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public aKQ()V
    .locals 6

    .line 201
    :try_start_0
    invoke-virtual {p0}, Lio/requery/sql/bc;->getConnection()Ljava/sql/Connection;

    move-result-object v0
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_4

    const/4 v1, 0x0

    .line 202
    :try_start_1
    invoke-interface {v0}, Ljava/sql/Connection;->createStatement()Ljava/sql/Statement;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 203
    :try_start_2
    invoke-direct {p0}, Lio/requery/sql/bc;->aKR()Ljava/util/ArrayList;

    move-result-object v3

    .line 204
    invoke-static {v3}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 205
    invoke-direct {p0, v2, v3}, Lio/requery/sql/bc;->a(Ljava/sql/Statement;Ljava/util/List;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v2, :cond_0

    .line 206
    :try_start_3
    invoke-interface {v2}, Ljava/sql/Statement;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_0
    if-eqz v0, :cond_1

    :try_start_4
    invoke-interface {v0}, Ljava/sql/Connection;->close()V
    :try_end_4
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_4

    :cond_1
    return-void

    :catchall_0
    move-exception v3

    move-object v4, v1

    goto :goto_0

    :catch_0
    move-exception v3

    .line 201
    :try_start_5
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v4

    move-object v5, v4

    move-object v4, v3

    move-object v3, v5

    :goto_0
    if-eqz v2, :cond_3

    if-eqz v4, :cond_2

    .line 206
    :try_start_6
    invoke-interface {v2}, Ljava/sql/Statement;->close()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_1

    :catch_1
    move-exception v2

    :try_start_7
    invoke-virtual {v4, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_2
    invoke-interface {v2}, Ljava/sql/Statement;->close()V

    :cond_3
    :goto_1
    throw v3
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v2

    goto :goto_2

    :catch_2
    move-exception v1

    .line 201
    :try_start_8
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :goto_2
    if-eqz v0, :cond_5

    if-eqz v1, :cond_4

    .line 206
    :try_start_9
    invoke-interface {v0}, Ljava/sql/Connection;->close()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_3
    .catch Ljava/sql/SQLException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_3

    :catch_3
    move-exception v0

    :try_start_a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_4
    invoke-interface {v0}, Ljava/sql/Connection;->close()V

    :cond_5
    :goto_3
    throw v2
    :try_end_a
    .catch Ljava/sql/SQLException; {:try_start_a .. :try_end_a} :catch_4

    :catch_4
    move-exception v0

    .line 207
    new-instance v1, Lio/requery/sql/bk;

    invoke-direct {v1, v0}, Lio/requery/sql/bk;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public b(Lio/requery/sql/TableCreationMode;)Ljava/lang/String;
    .locals 3

    .line 186
    invoke-direct {p0}, Lio/requery/sql/bc;->aKR()Ljava/util/ArrayList;

    move-result-object v0

    .line 187
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 188
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/r;

    .line 189
    invoke-virtual {p0, v2, p1}, Lio/requery/sql/bc;->a(Lio/requery/meta/r;Lio/requery/sql/TableCreationMode;)Ljava/lang/String;

    move-result-object v2

    .line 190
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ";\n"

    .line 191
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 193
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public e(Lio/requery/meta/r;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/r<",
            "*>;)V"
        }
    .end annotation

    .line 215
    :try_start_0
    invoke-virtual {p0}, Lio/requery/sql/bc;->getConnection()Ljava/sql/Connection;

    move-result-object v0
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_4

    const/4 v1, 0x0

    .line 216
    :try_start_1
    invoke-interface {v0}, Ljava/sql/Connection;->createStatement()Ljava/sql/Statement;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 217
    :try_start_2
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, v2, p1}, Lio/requery/sql/bc;->a(Ljava/sql/Statement;Ljava/util/List;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v2, :cond_0

    .line 218
    :try_start_3
    invoke-interface {v2}, Ljava/sql/Statement;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_0
    if-eqz v0, :cond_1

    :try_start_4
    invoke-interface {v0}, Ljava/sql/Connection;->close()V
    :try_end_4
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_4

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    move-object v3, v1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 215
    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v3

    move-object v4, v3

    move-object v3, p1

    move-object p1, v4

    :goto_0
    if-eqz v2, :cond_3

    if-eqz v3, :cond_2

    .line 218
    :try_start_6
    invoke-interface {v2}, Ljava/sql/Statement;->close()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_1

    :catch_1
    move-exception v2

    :try_start_7
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_2
    invoke-interface {v2}, Ljava/sql/Statement;->close()V

    :cond_3
    :goto_1
    throw p1
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p1

    goto :goto_2

    :catch_2
    move-exception p1

    move-object v1, p1

    .line 215
    :try_start_8
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :goto_2
    if-eqz v0, :cond_5

    if-eqz v1, :cond_4

    .line 218
    :try_start_9
    invoke-interface {v0}, Ljava/sql/Connection;->close()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_3
    .catch Ljava/sql/SQLException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_3

    :catch_3
    move-exception v0

    :try_start_a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_4
    invoke-interface {v0}, Ljava/sql/Connection;->close()V

    :cond_5
    :goto_3
    throw p1
    :try_end_a
    .catch Ljava/sql/SQLException; {:try_start_a .. :try_end_a} :catch_4

    :catch_4
    move-exception p1

    .line 219
    new-instance v0, Lio/requery/sql/bk;

    invoke-direct {v0, p1}, Lio/requery/sql/bk;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public declared-synchronized getConnection()Ljava/sql/Connection;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    monitor-enter p0

    .line 92
    :try_start_0
    iget-object v0, p0, Lio/requery/sql/bc;->dHN:Lio/requery/sql/p;

    invoke-interface {v0}, Lio/requery/sql/p;->getConnection()Ljava/sql/Connection;

    move-result-object v0

    .line 93
    iget-object v1, p0, Lio/requery/sql/bc;->platform:Lio/requery/sql/aq;

    if-nez v1, :cond_0

    .line 94
    new-instance v1, Ldef/bsn;

    invoke-direct {v1, v0}, Ldef/bsn;-><init>(Ljava/sql/Connection;)V

    iput-object v1, p0, Lio/requery/sql/bc;->platform:Lio/requery/sql/aq;

    .line 96
    :cond_0
    iget-object v1, p0, Lio/requery/sql/bc;->mapping:Lio/requery/sql/ak;

    if-nez v1, :cond_1

    .line 97
    new-instance v1, Lio/requery/sql/ae;

    iget-object v2, p0, Lio/requery/sql/bc;->platform:Lio/requery/sql/aq;

    invoke-direct {v1, v2}, Lio/requery/sql/ae;-><init>(Lio/requery/sql/aq;)V

    iput-object v1, p0, Lio/requery/sql/bc;->mapping:Lio/requery/sql/ak;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    :cond_1
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 91
    monitor-exit p0

    throw v0
.end method

.method public s(Lio/requery/meta/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/meta/a<",
            "TT;*>;)V"
        }
    .end annotation

    .line 252
    :try_start_0
    invoke-virtual {p0}, Lio/requery/sql/bc;->getConnection()Ljava/sql/Connection;

    move-result-object v0
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v1, 0x0

    .line 253
    :try_start_1
    invoke-virtual {p0, v0, p1}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/meta/a;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_0

    .line 254
    :try_start_2
    invoke-interface {v0}, Ljava/sql/Connection;->close()V
    :try_end_2
    .catch Ljava/sql/SQLException; {:try_start_2 .. :try_end_2} :catch_2

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 252
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz v0, :cond_2

    if-eqz v1, :cond_1

    .line 254
    :try_start_4
    invoke-interface {v0}, Ljava/sql/Connection;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_1
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    invoke-interface {v0}, Ljava/sql/Connection;->close()V

    :cond_2
    :goto_1
    throw p1
    :try_end_5
    .catch Ljava/sql/SQLException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception p1

    .line 255
    new-instance v0, Lio/requery/sql/bk;

    invoke-direct {v0, p1}, Lio/requery/sql/bk;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public t(Lio/requery/meta/a;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/meta/a<",
            "TT;*>;)V"
        }
    .end annotation

    .line 306
    invoke-interface {p1}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object v0

    .line 307
    invoke-interface {p1}, Lio/requery/meta/a;->aGP()Z

    .line 310
    invoke-direct {p0}, Lio/requery/sql/bc;->aKP()Lio/requery/sql/av;

    move-result-object v1

    const/4 v2, 0x2

    .line 311
    new-array v3, v2, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->ALTER:Lio/requery/sql/Keyword;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Lio/requery/sql/Keyword;->TABLE:Lio/requery/sql/Keyword;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v1, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v3

    .line 312
    invoke-interface {v0}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object v0

    new-array v2, v2, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->DROP:Lio/requery/sql/Keyword;

    aput-object v3, v2, v5

    sget-object v3, Lio/requery/sql/Keyword;->COLUMN:Lio/requery/sql/Keyword;

    aput-object v3, v2, v6

    .line 313
    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    .line 314
    invoke-virtual {v0, p1}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    .line 315
    :try_start_0
    invoke-virtual {p0}, Lio/requery/sql/bc;->getConnection()Ljava/sql/Connection;

    move-result-object p1
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v0, 0x0

    .line 316
    :try_start_1
    invoke-direct {p0, p1, v1}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/av;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 317
    :try_start_2
    invoke-interface {p1}, Ljava/sql/Connection;->close()V
    :try_end_2
    .catch Ljava/sql/SQLException; {:try_start_2 .. :try_end_2} :catch_2

    :cond_0
    return-void

    :catchall_0
    move-exception v1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 315
    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    if-eqz p1, :cond_2

    if-eqz v0, :cond_1

    .line 317
    :try_start_4
    invoke-interface {p1}, Ljava/sql/Connection;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_1
    move-exception p1

    :try_start_5
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    invoke-interface {p1}, Ljava/sql/Connection;->close()V

    :cond_2
    :goto_1
    throw v1
    :try_end_5
    .catch Ljava/sql/SQLException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception p1

    .line 318
    new-instance v0, Lio/requery/sql/bk;

    invoke-direct {v0, p1}, Lio/requery/sql/bk;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
