.class public Ldef/abl;
.super Ljava/lang/Object;
.source "FragmentedMp4Builder.java"

# interfaces
.implements Ldef/abm;


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final aKc:Ljava/util/logging/Logger;


# instance fields
.field protected bbc:Ldef/abk;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 52
    const-class v0, Ldef/abl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Ldef/abl;->aKc:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private c(Ldef/abb;Ldef/abf;)J
    .locals 4

    .line 745
    invoke-interface {p2}, Ldef/abf;->getDuration()J

    move-result-wide v0

    invoke-virtual {p1}, Ldef/abb;->CE()J

    move-result-wide v2

    mul-long v0, v0, v2

    invoke-interface {p2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object p1

    invoke-virtual {p1}, Ldef/abg;->CE()J

    move-result-wide p1

    div-long/2addr v0, p1

    return-wide v0
.end method


# virtual methods
.method public Kd()Ldef/abk;
    .locals 1

    .line 856
    iget-object v0, p0, Ldef/abl;->bbc:Ldef/abk;

    return-object v0
.end method

.method protected a(Ljava/util/List;Ldef/abf;[JII)I
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/sv;",
            ">;",
            "Ldef/abf;",
            "[JII)I"
        }
    .end annotation

    .line 137
    array-length v0, p3

    if-ge p4, v0, :cond_1

    .line 139
    aget-wide v8, p3, p4

    add-int/lit8 p4, p4, 0x1

    .line 141
    array-length v0, p3

    if-ge p4, v0, :cond_0

    aget-wide v0, p3, p4

    move-wide p3, v0

    goto :goto_0

    :cond_0
    invoke-interface {p2}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    add-int/lit8 p3, p3, 0x1

    int-to-long p3, p3

    :goto_0
    cmp-long v0, v8, p3

    if-eqz v0, :cond_1

    move-object v1, p0

    move-wide v2, v8

    move-wide v4, p3

    move-object v6, p2

    move v7, p5

    .line 145
    invoke-virtual/range {v1 .. v7}, Ldef/abl;->d(JJLdef/abf;I)Ldef/sv;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, p5, 0x1

    .line 146
    invoke-virtual/range {v1 .. v7}, Ldef/abl;->a(JJLdef/abf;I)Ldef/sv;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move p5, v0

    :cond_1
    return p5
.end method

.method protected a(JJLdef/abf;I)Ldef/sv;
    .locals 9

    .line 234
    new-instance v8, Ldef/abl$a;

    move-object v0, v8

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Ldef/abl$a;-><init>(Ldef/abl;JJLdef/abf;I)V

    return-object v8
.end method

.method protected a(Ldef/abb;Ldef/abf;)Ldef/sv;
    .locals 3

    .line 681
    new-instance p1, Ldef/vw;

    invoke-direct {p1}, Ldef/vw;-><init>()V

    .line 682
    invoke-interface {p2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->DK()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ldef/vw;->av(J)V

    const-wide/16 v0, 0x1

    .line 683
    invoke-virtual {p1, v0, v1}, Ldef/vw;->ay(J)V

    const-wide/16 v0, 0x0

    .line 684
    invoke-virtual {p1, v0, v1}, Ldef/vw;->az(J)V

    .line 685
    invoke-virtual {p1, v0, v1}, Ldef/vw;->aA(J)V

    .line 686
    new-instance v0, Ldef/vu;

    invoke-direct {v0}, Ldef/vu;-><init>()V

    const-string v1, "soun"

    .line 687
    invoke-interface {p2}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "subt"

    invoke-interface {p2}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    :cond_0
    const/4 p2, 0x2

    .line 691
    invoke-virtual {v0, p2}, Ldef/vu;->dA(I)V

    .line 692
    invoke-virtual {v0, p2}, Ldef/vu;->dY(I)V

    .line 694
    :cond_1
    invoke-virtual {p1, v0}, Ldef/vw;->a(Ldef/vu;)V

    return-object p1
.end method

.method protected a(Ldef/abb;Ldef/tb;)Ldef/sv;
    .locals 3

    .line 669
    new-instance v0, Ldef/vs;

    invoke-direct {v0}, Ldef/vs;-><init>()V

    .line 670
    invoke-virtual {p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 674
    new-instance p1, Ldef/vt;

    invoke-direct {p1}, Ldef/vt;-><init>()V

    .line 675
    invoke-virtual {v0, p1}, Ldef/vs;->b(Ldef/sv;)V

    .line 676
    invoke-virtual {v0}, Ldef/vs;->getSize()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Ldef/vt;->ax(J)V

    return-object v0

    .line 670
    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/abf;

    .line 671
    invoke-virtual {p0, v1, p2}, Ldef/abl;->a(Ldef/abf;Ldef/tb;)Ldef/sv;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/vs;->b(Ldef/sv;)V

    goto :goto_0
.end method

.method protected a(Ldef/abf;Ldef/abb;)Ldef/sv;
    .locals 12

    .line 824
    invoke-interface {p1}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 825
    new-instance v0, Ldef/tj;

    invoke-direct {v0}, Ldef/tj;-><init>()V

    const/4 v1, 0x1

    .line 826
    invoke-virtual {v0, v1}, Ldef/tj;->setVersion(I)V

    .line 827
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 829
    invoke-interface {p1}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 836
    invoke-virtual {v0, v9}, Ldef/tj;->D(Ljava/util/List;)V

    .line 837
    new-instance p1, Ldef/ti;

    invoke-direct {p1}, Ldef/ti;-><init>()V

    .line 838
    invoke-virtual {p1, v0}, Ldef/ti;->b(Ldef/sv;)V

    return-object p1

    .line 829
    :cond_0
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/aba;

    .line 830
    new-instance v11, Ldef/tj$a;

    .line 831
    invoke-virtual {v1}, Ldef/aba;->JW()D

    move-result-wide v2

    invoke-virtual {p2}, Ldef/abb;->CE()J

    move-result-wide v4

    long-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    .line 832
    invoke-virtual {v1}, Ldef/aba;->Ck()J

    move-result-wide v5

    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v2

    invoke-virtual {v2}, Ldef/abg;->CE()J

    move-result-wide v7

    mul-long v5, v5, v7

    invoke-virtual {v1}, Ldef/aba;->JV()J

    move-result-wide v7

    div-long/2addr v5, v7

    .line 833
    invoke-virtual {v1}, Ldef/aba;->Cl()D

    move-result-wide v7

    move-object v1, v11

    move-object v2, v0

    invoke-direct/range {v1 .. v8}, Ldef/tj$a;-><init>(Ldef/tj;JJD)V

    .line 830
    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method protected a(Ldef/abf;Ldef/tb;)Ldef/sv;
    .locals 33

    .line 589
    new-instance v0, Ldef/wa;

    invoke-direct {v0}, Ldef/wa;-><init>()V

    const/4 v1, 0x1

    .line 590
    invoke-virtual {v0, v1}, Ldef/wa;->setVersion(I)V

    .line 591
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    const-string v2, "moov/mvex/trex"

    move-object/from16 v3, p2

    .line 594
    invoke-static {v3, v2}, Ldef/ahf;->b(Ldef/tb;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 595
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_d

    .line 604
    invoke-interface/range {p2 .. p2}, Ldef/tb;->Ch()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-wide/16 v2, 0x0

    move-wide v6, v2

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_0

    .line 654
    invoke-virtual {v0, v1}, Ldef/wa;->D(Ljava/util/List;)V

    .line 655
    invoke-interface/range {p1 .. p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v1

    invoke-virtual {v1}, Ldef/abg;->DK()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ldef/wa;->av(J)V

    return-object v0

    .line 604
    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v15, v8

    check-cast v15, Ldef/sv;

    .line 605
    instance-of v8, v15, Ldef/vq;

    if-eqz v8, :cond_c

    .line 606
    move-object v8, v15

    check-cast v8, Ldef/vq;

    const-class v9, Ldef/vy;

    invoke-virtual {v8, v9}, Ldef/vq;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v13

    const/4 v14, 0x0

    const/4 v11, 0x0

    .line 607
    :goto_2
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v8

    if-lt v11, v8, :cond_1

    goto/16 :goto_b

    .line 608
    :cond_1
    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldef/vy;

    .line 610
    invoke-virtual {v8}, Ldef/vy;->EA()Ldef/vz;

    move-result-object v9

    invoke-virtual {v9}, Ldef/vz;->DK()J

    move-result-wide v9

    invoke-interface/range {p1 .. p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v12

    invoke-virtual {v12}, Ldef/abg;->DK()J

    move-result-wide v16

    cmp-long v12, v9, v16

    if-nez v12, :cond_b

    .line 613
    const-class v9, Ldef/wb;

    invoke-virtual {v8, v9}, Ldef/vy;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v12

    const/4 v9, 0x0

    .line 614
    :goto_3
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v8

    if-lt v9, v8, :cond_2

    goto/16 :goto_a

    .line 615
    :cond_2
    new-instance v10, Ljava/util/LinkedList;

    invoke-direct {v10}, Ljava/util/LinkedList;-><init>()V

    .line 616
    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v17, v8

    check-cast v17, Ldef/wb;

    move-wide/from16 v18, v6

    const/4 v7, 0x0

    .line 617
    :goto_4
    invoke-virtual/range {v17 .. v17}, Ldef/wb;->Cg()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-lt v7, v6, :cond_4

    .line 638
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual/range {v17 .. v17}, Ldef/wb;->Cg()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ne v6, v7, :cond_3

    invoke-virtual/range {v17 .. v17}, Ldef/wb;->Cg()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_3

    .line 642
    invoke-interface {v10, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/wa$a;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 644
    :cond_3
    invoke-interface {v1, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :goto_5
    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v6, v18

    goto :goto_3

    .line 618
    :cond_4
    invoke-virtual/range {v17 .. v17}, Ldef/wb;->Cg()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v20, v6

    check-cast v20, Ldef/wb$a;

    if-nez v7, :cond_5

    .line 620
    invoke-virtual/range {v17 .. v17}, Ldef/wb;->ET()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 621
    invoke-virtual/range {v17 .. v17}, Ldef/wb;->EZ()Ldef/vu;

    move-result-object v6

    goto :goto_6

    .line 622
    :cond_5
    invoke-virtual/range {v17 .. v17}, Ldef/wb;->EW()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 623
    invoke-virtual/range {v20 .. v20}, Ldef/wb$a;->Fb()Ldef/vu;

    move-result-object v6

    goto :goto_6

    .line 625
    :cond_6
    invoke-virtual {v4}, Ldef/vw;->Ex()Ldef/vu;

    move-result-object v6

    :goto_6
    if-nez v6, :cond_8

    .line 627
    invoke-interface/range {p1 .. p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v8

    const-string v14, "vide"

    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    goto :goto_7

    .line 628
    :cond_7
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Cannot find SampleFlags for video track but it\'s required to build tfra"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    :goto_7
    if-eqz v6, :cond_a

    .line 630
    invoke-virtual {v6}, Ldef/vu;->De()I

    move-result v6

    const/4 v8, 0x2

    if-ne v6, v8, :cond_9

    goto :goto_8

    :cond_9
    move-object/from16 v22, v0

    move-object/from16 v23, v1

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    move/from16 v28, v7

    move/from16 v29, v9

    move-object v4, v10

    move/from16 v31, v11

    move-object/from16 v32, v12

    move-object v0, v13

    move-object/from16 v26, v15

    const/16 v21, 0x0

    goto :goto_9

    .line 631
    :cond_a
    :goto_8
    new-instance v14, Ldef/wa$a;

    add-int/lit8 v6, v11, 0x1

    move-object/from16 v22, v0

    move-object/from16 v23, v1

    int-to-long v0, v6

    add-int/lit8 v6, v9, 0x1

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    int-to-long v4, v6

    add-int/lit8 v6, v7, 0x1

    move-wide/from16 v26, v4

    int-to-long v4, v6

    move-object v6, v14

    move/from16 v28, v7

    move-wide/from16 v7, v18

    move/from16 v29, v9

    move-object/from16 v30, v10

    move-wide v9, v2

    move/from16 v31, v11

    move-object/from16 v32, v12

    move-wide v11, v0

    move-object v0, v13

    move-object v1, v14

    const/16 v21, 0x0

    move-wide/from16 v13, v26

    move-object/from16 v26, v15

    move-wide v15, v4

    .line 634
    invoke-direct/range {v6 .. v16}, Ldef/wa$a;-><init>(JJJJJ)V

    move-object/from16 v4, v30

    .line 631
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 636
    :goto_9
    invoke-virtual/range {v20 .. v20}, Ldef/wb$a;->Fa()J

    move-result-wide v5

    add-long v18, v18, v5

    add-int/lit8 v7, v28, 0x1

    move-object v13, v0

    move-object v10, v4

    move-object/from16 v0, v22

    move-object/from16 v1, v23

    move-object/from16 v4, v24

    move-object/from16 v5, v25

    move-object/from16 v15, v26

    move/from16 v9, v29

    move/from16 v11, v31

    move-object/from16 v12, v32

    const/4 v14, 0x0

    goto/16 :goto_4

    :cond_b
    :goto_a
    move-object/from16 v22, v0

    move-object/from16 v23, v1

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    move/from16 v31, v11

    move-object v0, v13

    move-object/from16 v26, v15

    const/16 v21, 0x0

    add-int/lit8 v11, v31, 0x1

    move-object v13, v0

    move-object/from16 v0, v22

    move-object/from16 v1, v23

    move-object/from16 v4, v24

    move-object/from16 v5, v25

    move-object/from16 v15, v26

    const/4 v14, 0x0

    goto/16 :goto_2

    :cond_c
    :goto_b
    move-object/from16 v22, v0

    move-object/from16 v23, v1

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    move-object/from16 v26, v15

    .line 652
    invoke-interface/range {v26 .. v26}, Ldef/sv;->getSize()J

    move-result-wide v0

    add-long/2addr v2, v0

    move-object/from16 v0, v22

    move-object/from16 v1, v23

    move-object/from16 v4, v24

    move-object/from16 v5, v25

    goto/16 :goto_1

    :cond_d
    move-object/from16 v22, v0

    move-object/from16 v23, v1

    move-object/from16 v24, v4

    .line 595
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ldef/vw;

    .line 596
    invoke-virtual {v4}, Ldef/vw;->DK()J

    move-result-wide v0

    invoke-interface/range {p1 .. p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v5

    invoke-virtual {v5}, Ldef/abg;->DK()J

    move-result-wide v5

    cmp-long v7, v0, v5

    if-nez v7, :cond_e

    move-object/from16 v0, v22

    move-object/from16 v1, v23

    goto/16 :goto_0

    :cond_e
    move-object/from16 v0, v22

    move-object/from16 v1, v23

    move-object/from16 v4, v24

    goto/16 :goto_0
.end method

.method public a(Ldef/abb;)Ldef/tb;
    .locals 5

    .line 156
    sget-object v0, Ldef/abl;->aKc:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Creating movie "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 157
    iget-object v0, p0, Ldef/abl;->bbc:Ldef/abk;

    if-nez v0, :cond_2

    const/4 v0, 0x0

    .line 159
    invoke-virtual {p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/abf;

    .line 160
    invoke-interface {v2}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v3

    const-string v4, "vide"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v0, v2

    .line 165
    :goto_0
    new-instance v1, Ldef/abo;

    const/4 v2, -0x1

    invoke-direct {v1, p1, v0, v2}, Ldef/abo;-><init>(Ldef/abb;Ldef/abf;I)V

    iput-object v1, p0, Ldef/abl;->bbc:Ldef/abk;

    .line 167
    :cond_2
    new-instance v0, Ldef/aao;

    invoke-direct {v0}, Ldef/aao;-><init>()V

    .line 170
    invoke-virtual {p0, p1}, Ldef/abl;->e(Ldef/abb;)Ldef/sv;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/aao;->b(Ldef/sv;)V

    .line 172
    invoke-virtual {p0, p1}, Ldef/abl;->h(Ldef/abb;)Ldef/sv;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/aao;->b(Ldef/sv;)V

    .line 174
    invoke-virtual {p0, p1}, Ldef/abl;->f(Ldef/abb;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3

    .line 177
    invoke-virtual {p0, p1, v0}, Ldef/abl;->a(Ldef/abb;Ldef/tb;)Ldef/sv;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/aao;->b(Ldef/sv;)V

    return-object v0

    .line 174
    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/sv;

    .line 175
    invoke-virtual {v0, v2}, Ldef/aao;->b(Ldef/sv;)V

    goto :goto_1
.end method

.method protected a(Ljava/util/List;ILjava/util/Map;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/abf;",
            ">;I",
            "Ljava/util/Map<",
            "Ldef/abf;",
            "[J>;)",
            "Ljava/util/List<",
            "Ldef/abf;",
            ">;"
        }
    .end annotation

    .line 80
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0, p1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    .line 81
    new-instance p1, Ldef/abl$1;

    invoke-direct {p1, p0, p3, p2}, Ldef/abl$1;-><init>(Ldef/abl;Ljava/util/Map;I)V

    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method protected a(JJLcom/googlecode/mp4parser/authoring/tracks/h;ILdef/vy;)V
    .locals 2

    .line 312
    new-instance p6, Ldef/aeo;

    invoke-direct {p6}, Ldef/aeo;-><init>()V

    .line 313
    invoke-interface {p5}, Lcom/googlecode/mp4parser/authoring/tracks/h;->JQ()Z

    move-result v0

    invoke-virtual {p6, v0}, Ldef/aeo;->bR(Z)V

    .line 314
    invoke-interface {p5}, Lcom/googlecode/mp4parser/authoring/tracks/h;->JR()Ljava/util/List;

    move-result-object p5

    const-wide/16 v0, 0x1

    sub-long/2addr p1, v0

    invoke-static {p1, p2}, Ldef/agv;->bA(J)I

    move-result p1

    sub-long/2addr p3, v0

    invoke-static {p3, p4}, Ldef/agv;->bA(J)I

    move-result p2

    invoke-interface {p5, p1, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p6, p1}, Ldef/aeo;->D(Ljava/util/List;)V

    .line 315
    invoke-virtual {p7, p6}, Ldef/vy;->b(Ldef/sv;)V

    return-void
.end method

.method protected a(JJLdef/abf;ILdef/vq;)V
    .locals 0

    .line 249
    new-instance p1, Ldef/vr;

    invoke-direct {p1}, Ldef/vr;-><init>()V

    int-to-long p2, p6

    .line 250
    invoke-virtual {p1, p2, p3}, Ldef/vr;->setSequenceNumber(J)V

    .line 251
    invoke-virtual {p7, p1}, Ldef/vq;->b(Ldef/sv;)V

    return-void
.end method

.method protected a(JJLdef/abf;ILdef/vy;)V
    .locals 0

    .line 238
    new-instance p1, Ldef/vz;

    invoke-direct {p1}, Ldef/vz;-><init>()V

    .line 239
    new-instance p2, Ldef/vu;

    invoke-direct {p2}, Ldef/vu;-><init>()V

    .line 241
    invoke-virtual {p1, p2}, Ldef/vz;->a(Ldef/vu;)V

    const-wide/16 p2, -0x1

    .line 242
    invoke-virtual {p1, p2, p3}, Ldef/vz;->aC(J)V

    .line 243
    invoke-interface {p5}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object p2

    invoke-virtual {p2}, Ldef/abg;->DK()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Ldef/vz;->av(J)V

    const/4 p2, 0x1

    .line 244
    invoke-virtual {p1, p2}, Ldef/vz;->bv(Z)V

    .line 245
    invoke-virtual {p7, p1}, Ldef/vy;->b(Ldef/sv;)V

    return-void
.end method

.method protected a(JLdef/abf;Ldef/vy;)V
    .locals 7

    .line 410
    new-instance v0, Ldef/vx;

    invoke-direct {v0}, Ldef/vx;-><init>()V

    const/4 v1, 0x1

    .line 411
    invoke-virtual {v0, v1}, Ldef/vx;->setVersion(I)V

    .line 413
    invoke-interface {p3}, Ldef/abf;->JZ()[J

    move-result-object p3

    const-wide/16 v2, 0x0

    :goto_0
    int-to-long v4, v1

    cmp-long v6, v4, p1

    if-ltz v6, :cond_0

    .line 417
    invoke-virtual {v0, v2, v3}, Ldef/vx;->aB(J)V

    .line 418
    invoke-virtual {p4, v0}, Ldef/vy;->b(Ldef/sv;)V

    return-void

    :cond_0
    add-int/lit8 v4, v1, -0x1

    .line 415
    aget-wide v4, p3, v4

    add-long/2addr v2, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public a(Ldef/abk;)V
    .locals 0

    .line 860
    iput-object p1, p0, Ldef/abl;->bbc:Ldef/abk;

    return-void
.end method

.method protected b(Ldef/abb;Ldef/abf;)Ldef/sv;
    .locals 2

    .line 725
    new-instance p1, Ldef/uy;

    invoke-direct {p1}, Ldef/uy;-><init>()V

    const/4 v0, 0x1

    .line 726
    invoke-virtual {p1, v0}, Ldef/uy;->setVersion(I)V

    const/4 v0, 0x7

    .line 727
    invoke-virtual {p1, v0}, Ldef/uy;->setFlags(I)V

    .line 729
    invoke-interface {p2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->getGroup()I

    move-result v0

    invoke-virtual {p1, v0}, Ldef/uy;->dJ(I)V

    .line 730
    invoke-interface {p2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->getCreationTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/uy;->setCreationTime(Ljava/util/Date;)V

    const-wide/16 v0, 0x0

    .line 734
    invoke-virtual {p1, v0, v1}, Ldef/uy;->setDuration(J)V

    .line 735
    invoke-interface {p2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->DM()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ldef/uy;->m(D)V

    .line 736
    invoke-interface {p2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->cw()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ldef/uy;->l(D)V

    .line 737
    invoke-interface {p2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->getLayer()I

    move-result v0

    invoke-virtual {p1, v0}, Ldef/uy;->dI(I)V

    .line 738
    invoke-virtual {p0}, Ldef/abl;->getDate()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/uy;->b(Ljava/util/Date;)V

    .line 739
    invoke-interface {p2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->DK()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ldef/uy;->av(J)V

    .line 740
    invoke-interface {p2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object p2

    invoke-virtual {p2}, Ldef/abg;->getVolume()F

    move-result p2

    invoke-virtual {p1, p2}, Ldef/uy;->setVolume(F)V

    return-object p1
.end method

.method protected b(JJLdef/abf;I)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ldef/abf;",
            "I)",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    .line 387
    invoke-interface {p5}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object p5

    invoke-static {p1, p2}, Ldef/agv;->bA(J)I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-static {p3, p4}, Ldef/agv;->bA(J)I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-interface {p5, p1, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected b(JJLcom/googlecode/mp4parser/authoring/tracks/h;ILdef/vy;)V
    .locals 2

    .line 319
    invoke-interface {p5}, Lcom/googlecode/mp4parser/authoring/tracks/h;->Dk()Ldef/uk;

    move-result-object p1

    const-string p2, "enc.[0]/sinf[0]/schm[0]"

    invoke-static {p1, p2}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object p1

    check-cast p1, Ldef/up;

    .line 321
    new-instance p1, Ldef/bmq;

    invoke-direct {p1}, Ldef/bmq;-><init>()V

    .line 322
    invoke-virtual {p7, p1}, Ldef/vy;->b(Ldef/sv;)V

    const-string p2, "cenc"

    .line 324
    invoke-virtual {p1, p2}, Ldef/bmq;->lS(Ljava/lang/String;)V

    const/4 p2, 0x1

    .line 325
    invoke-virtual {p1, p2}, Ldef/bmq;->setFlags(I)V

    const-wide/16 p3, 0x8

    .line 328
    invoke-virtual {p7}, Ldef/vy;->Ch()Ljava/util/List;

    move-result-object p5

    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :goto_0
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result p6

    if-nez p6, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Ldef/sv;

    .line 329
    instance-of v0, p6, Ldef/aeo;

    if-eqz v0, :cond_3

    .line 330
    check-cast p6, Ldef/aeo;

    invoke-virtual {p6}, Ldef/aeo;->KO()I

    move-result p5

    int-to-long p5, p5

    add-long/2addr p3, p5

    .line 336
    :goto_1
    invoke-virtual {p7}, Ldef/vy;->BV()Ldef/tb;

    move-result-object p5

    check-cast p5, Ldef/vq;

    const-wide/16 v0, 0x10

    add-long/2addr p3, v0

    .line 338
    invoke-virtual {p5}, Ldef/vq;->Ch()Ljava/util/List;

    move-result-object p5

    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-nez p5, :cond_1

    goto :goto_3

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ldef/sv;

    if-ne p5, p7, :cond_2

    .line 347
    :goto_3
    new-array p2, p2, [J

    const/4 p5, 0x0

    aput-wide p3, p2, p5

    invoke-virtual {p1, p2}, Ldef/bmq;->i([J)V

    return-void

    .line 342
    :cond_2
    invoke-interface {p5}, Ldef/sv;->getSize()J

    move-result-wide p5

    add-long/2addr p3, p5

    goto :goto_2

    .line 333
    :cond_3
    invoke-interface {p6}, Ldef/sv;->getSize()J

    move-result-wide v0

    add-long/2addr p3, v0

    goto :goto_0
.end method

.method protected b(JJLdef/abf;ILdef/vq;)V
    .locals 18

    move-wide/from16 v8, p1

    move-object/from16 v10, p5

    .line 255
    new-instance v11, Ldef/vy;

    invoke-direct {v11}, Ldef/vy;-><init>()V

    move-object/from16 v0, p7

    .line 256
    invoke-virtual {v0, v11}, Ldef/vq;->b(Ldef/sv;)V

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move-object/from16 v5, p5

    move/from16 v6, p6

    move-object v7, v11

    .line 257
    invoke-virtual/range {v0 .. v7}, Ldef/abl;->a(JJLdef/abf;ILdef/vy;)V

    move-object/from16 v12, p0

    .line 258
    invoke-virtual {v12, v8, v9, v10, v11}, Ldef/abl;->a(JLdef/abf;Ldef/vy;)V

    .line 259
    invoke-virtual/range {v0 .. v7}, Ldef/abl;->b(JJLdef/abf;ILdef/vy;)V

    .line 261
    instance-of v0, v10, Lcom/googlecode/mp4parser/authoring/tracks/h;

    if-eqz v0, :cond_0

    .line 262
    move-object v13, v10

    check-cast v13, Lcom/googlecode/mp4parser/authoring/tracks/h;

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move-object v5, v13

    move/from16 v6, p6

    move-object v7, v11

    invoke-virtual/range {v0 .. v7}, Ldef/abl;->c(JJLcom/googlecode/mp4parser/authoring/tracks/h;ILdef/vy;)V

    .line 263
    invoke-virtual/range {v0 .. v7}, Ldef/abl;->a(JJLcom/googlecode/mp4parser/authoring/tracks/h;ILdef/vy;)V

    .line 264
    invoke-virtual/range {v0 .. v7}, Ldef/abl;->b(JJLcom/googlecode/mp4parser/authoring/tracks/h;ILdef/vy;)V

    .line 268
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 269
    invoke-interface/range {p5 .. p5}, Ldef/abf;->JO()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_7

    .line 280
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/util/Map$Entry;

    .line 281
    new-instance v4, Ldef/afn;

    invoke-direct {v4}, Ldef/afn;-><init>()V

    .line 282
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 283
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-virtual {v4, v1}, Ldef/afn;->T(Ljava/util/List;)V

    .line 284
    new-instance v5, Ldef/afo;

    invoke-direct {v5}, Ldef/afo;-><init>()V

    .line 285
    invoke-virtual {v5, v0}, Ldef/afo;->cZ(Ljava/lang/String;)V

    const/4 v0, 0x0

    const-wide/16 v6, 0x1

    sub-long v13, v8, v6

    .line 287
    invoke-static {v13, v14}, Ldef/agv;->bA(J)I

    move-result v1

    move-object v14, v0

    move v13, v1

    :goto_2
    const/4 v0, 0x0

    sub-long v0, p3, v6

    invoke-static {v0, v1}, Ldef/agv;->bA(J)I

    move-result v0

    if-lt v13, v0, :cond_2

    .line 303
    invoke-virtual {v11, v4}, Ldef/vy;->b(Ldef/sv;)V

    .line 304
    invoke-virtual {v11, v5}, Ldef/vy;->b(Ldef/sv;)V

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 289
    :goto_3
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v6

    if-lt v0, v6, :cond_5

    if-eqz v14, :cond_4

    .line 296
    invoke-virtual {v14}, Ldef/afo$a;->NH()I

    move-result v0

    if-eq v0, v1, :cond_3

    goto :goto_4

    .line 300
    :cond_3
    invoke-virtual {v14}, Ldef/afo$a;->Di()J

    move-result-wide v0

    const-wide/16 v6, 0x1

    add-long/2addr v0, v6

    invoke-virtual {v14, v0, v1}, Ldef/afo$a;->bu(J)V

    goto :goto_5

    :cond_4
    :goto_4
    const-wide/16 v6, 0x1

    .line 297
    new-instance v0, Ldef/afo$a;

    invoke-direct {v0, v6, v7, v1}, Ldef/afo$a;-><init>(JI)V

    .line 298
    invoke-virtual {v5}, Ldef/afo;->Cg()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v14, v0

    :goto_5
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_5
    const-wide/16 v6, 0x1

    .line 290
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    move-object v6, v15

    check-cast v6, Ljava/util/List;

    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/afk;

    .line 291
    invoke-interface/range {p5 .. p5}, Ldef/abf;->JO()Ljava/util/Map;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [J

    move/from16 v17, v1

    move-object/from16 v16, v2

    int-to-long v1, v13

    .line 292
    invoke-static {v6, v1, v2}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result v1

    if-ltz v1, :cond_6

    add-int/lit8 v1, v0, 0x1

    goto :goto_6

    :cond_6
    move/from16 v1, v17

    :goto_6
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v2, v16

    const-wide/16 v6, 0x1

    goto :goto_3

    .line 269
    :cond_7
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 270
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/afk;

    invoke-virtual {v3}, Ldef/afk;->getType()Ljava/lang/String;

    move-result-object v3

    .line 271
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-nez v4, :cond_8

    .line 273
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 274
    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    :cond_8
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/afk;

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0
.end method

.method protected b(JJLdef/abf;ILdef/vy;)V
    .locals 20

    .line 431
    new-instance v0, Ldef/wb;

    invoke-direct {v0}, Ldef/wb;-><init>()V

    const/4 v1, 0x1

    .line 432
    invoke-virtual {v0, v1}, Ldef/wb;->setVersion(I)V

    .line 433
    invoke-virtual/range {p0 .. p6}, Ldef/abl;->c(JJLdef/abf;I)[J

    move-result-object v2

    .line 435
    invoke-virtual {v0, v1}, Ldef/wb;->by(Z)V

    .line 436
    invoke-virtual {v0, v1}, Ldef/wb;->bx(Z)V

    .line 437
    new-instance v3, Ljava/util/ArrayList;

    sub-long v4, p3, p1

    invoke-static {v4, v5}, Ldef/agv;->bA(J)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 440
    invoke-interface/range {p5 .. p5}, Ldef/abf;->JJ()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 443
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_0

    .line 444
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [Ldef/ta$a;

    invoke-interface {v4, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ldef/ta$a;

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x0

    if-eqz v4, :cond_1

    .line 445
    aget-object v6, v4, v5

    invoke-virtual {v6}, Ldef/ta$a;->getCount()I

    move-result v6

    goto :goto_1

    :cond_1
    const/4 v6, -0x1

    :goto_1
    int-to-long v6, v6

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-lez v10, :cond_2

    const/4 v10, 0x1

    goto :goto_2

    :cond_2
    const/4 v10, 0x0

    .line 448
    :goto_2
    invoke-virtual {v0, v10}, Ldef/wb;->bA(Z)V

    move-wide v12, v6

    const-wide/16 v6, 0x1

    const/4 v14, 0x0

    :goto_3
    cmp-long v15, v6, p1

    if-ltz v15, :cond_c

    .line 461
    invoke-interface/range {p5 .. p5}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_3

    invoke-interface/range {p5 .. p5}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 462
    :cond_3
    invoke-interface/range {p5 .. p5}, Ldef/abf;->JK()[J

    move-result-object v6

    if-eqz v6, :cond_5

    invoke-interface/range {p5 .. p5}, Ldef/abf;->JK()[J

    move-result-object v6

    array-length v6, v6

    if-nez v6, :cond_4

    goto :goto_4

    :cond_4
    const/4 v6, 0x1

    goto :goto_5

    :cond_5
    :goto_4
    const/4 v6, 0x0

    .line 464
    :goto_5
    invoke-virtual {v0, v6}, Ldef/wb;->bz(Z)V

    const/4 v7, 0x0

    .line 466
    :goto_6
    array-length v8, v2

    if-lt v7, v8, :cond_6

    .line 506
    invoke-virtual {v0, v3}, Ldef/wb;->D(Ljava/util/List;)V

    move-object/from16 v8, p7

    .line 508
    invoke-virtual {v8, v0}, Ldef/vy;->b(Ldef/sv;)V

    return-void

    :cond_6
    move-object/from16 v8, p7

    .line 467
    new-instance v9, Ldef/wb$a;

    invoke-direct {v9}, Ldef/wb$a;-><init>()V

    .line 468
    aget-wide v10, v2, v7

    invoke-virtual {v9, v10, v11}, Ldef/wb$a;->am(J)V

    if-eqz v6, :cond_a

    .line 471
    new-instance v10, Ldef/vu;

    invoke-direct {v10}, Ldef/vu;-><init>()V

    .line 473
    invoke-interface/range {p5 .. p5}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v11

    if-eqz v11, :cond_7

    invoke-interface/range {p5 .. p5}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_7

    .line 474
    invoke-interface/range {p5 .. p5}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldef/uj$a;

    .line 475
    invoke-virtual {v11}, Ldef/uj$a;->De()I

    move-result v1

    invoke-virtual {v10, v1}, Ldef/vu;->dA(I)V

    .line 476
    invoke-virtual {v11}, Ldef/uj$a;->Df()I

    move-result v1

    invoke-virtual {v10, v1}, Ldef/vu;->dY(I)V

    .line 477
    invoke-virtual {v11}, Ldef/uj$a;->Dg()I

    move-result v1

    invoke-virtual {v10, v1}, Ldef/vu;->dC(I)V

    .line 479
    :cond_7
    invoke-interface/range {p5 .. p5}, Ldef/abf;->JK()[J

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-interface/range {p5 .. p5}, Ldef/abf;->JK()[J

    move-result-object v1

    array-length v1, v1

    if-lez v1, :cond_9

    .line 481
    invoke-interface/range {p5 .. p5}, Ldef/abf;->JK()[J

    move-result-object v1

    move/from16 v19, v6

    int-to-long v5, v7

    add-long v5, p1, v5

    invoke-static {v1, v5, v6}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result v1

    if-ltz v1, :cond_8

    const/4 v1, 0x0

    .line 482
    invoke-virtual {v10, v1}, Ldef/vu;->bt(Z)V

    const/4 v5, 0x2

    .line 483
    invoke-virtual {v10, v5}, Ldef/vu;->dA(I)V

    goto :goto_7

    :cond_8
    const/4 v1, 0x0

    const/4 v5, 0x1

    .line 485
    invoke-virtual {v10, v5}, Ldef/vu;->bt(Z)V

    .line 486
    invoke-virtual {v10, v5}, Ldef/vu;->dA(I)V

    goto :goto_7

    :cond_9
    move/from16 v19, v6

    const/4 v1, 0x0

    .line 490
    :goto_7
    invoke-virtual {v9, v10}, Ldef/wb$a;->c(Ldef/vu;)V

    goto :goto_8

    :cond_a
    move/from16 v19, v6

    const/4 v1, 0x0

    .line 494
    :goto_8
    invoke-interface/range {p5 .. p5}, Ldef/abf;->JZ()[J

    move-result-object v5

    int-to-long v10, v7

    add-long v10, p1, v10

    const-wide/16 v17, 0x1

    sub-long v10, v10, v17

    invoke-static {v10, v11}, Ldef/agv;->bA(J)I

    move-result v6

    aget-wide v10, v5, v6

    invoke-virtual {v9, v10, v11}, Ldef/wb$a;->aH(J)V

    if-eqz v4, :cond_b

    .line 497
    aget-object v5, v4, v14

    invoke-virtual {v5}, Ldef/ta$a;->getOffset()I

    move-result v5

    invoke-virtual {v9, v5}, Ldef/wb$a;->ef(I)V

    sub-long v12, v12, v17

    const-wide/16 v5, 0x0

    cmp-long v10, v12, v5

    if-nez v10, :cond_b

    .line 498
    array-length v5, v4

    sub-int/2addr v5, v14

    const/4 v6, 0x1

    if-le v5, v6, :cond_b

    add-int/lit8 v14, v14, 0x1

    .line 500
    aget-object v5, v4, v14

    invoke-virtual {v5}, Ldef/ta$a;->getCount()I

    move-result v5

    int-to-long v5, v5

    move-wide v12, v5

    .line 503
    :cond_b
    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    move/from16 v6, v19

    const/4 v1, 0x1

    const/4 v5, 0x0

    goto/16 :goto_6

    :cond_c
    move-object/from16 v8, p7

    const/4 v1, 0x0

    if-eqz v4, :cond_d

    const-wide/16 v9, 0x1

    sub-long/2addr v12, v9

    const-wide/16 v9, 0x0

    cmp-long v5, v12, v9

    if-nez v5, :cond_e

    .line 454
    array-length v5, v4

    sub-int/2addr v5, v14

    const/4 v11, 0x1

    if-le v5, v11, :cond_f

    add-int/lit8 v14, v14, 0x1

    .line 456
    aget-object v5, v4, v14

    invoke-virtual {v5}, Ldef/ta$a;->getCount()I

    move-result v5

    int-to-long v12, v5

    goto :goto_9

    :cond_d
    const-wide/16 v9, 0x0

    :cond_e
    const/4 v11, 0x1

    :cond_f
    :goto_9
    const/4 v5, 0x0

    const-wide/16 v15, 0x1

    add-long/2addr v6, v15

    move-wide v8, v9

    const/4 v1, 0x1

    const/4 v5, 0x0

    goto/16 :goto_3
.end method

.method protected b(Ldef/abf;Ldef/um;)V
    .locals 0

    .line 770
    invoke-interface {p1}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object p1

    invoke-virtual {p2, p1}, Ldef/um;->b(Ldef/sv;)V

    return-void
.end method

.method protected c(Ldef/abf;Ldef/abb;)Ldef/sv;
    .locals 3

    .line 774
    new-instance v0, Ldef/tx;

    invoke-direct {v0}, Ldef/tx;-><init>()V

    .line 775
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v1

    const-string v2, "vide"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 776
    new-instance v1, Ldef/ve;

    invoke-direct {v1}, Ldef/ve;-><init>()V

    invoke-virtual {v0, v1}, Ldef/tx;->b(Ldef/sv;)V

    goto :goto_0

    .line 777
    :cond_0
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v1

    const-string v2, "soun"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 778
    new-instance v1, Ldef/uq;

    invoke-direct {v1}, Ldef/uq;-><init>()V

    invoke-virtual {v0, v1}, Ldef/tx;->b(Ldef/sv;)V

    goto :goto_0

    .line 779
    :cond_1
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v1

    const-string v2, "text"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 780
    new-instance v1, Ldef/ub;

    invoke-direct {v1}, Ldef/ub;-><init>()V

    invoke-virtual {v0, v1}, Ldef/tx;->b(Ldef/sv;)V

    goto :goto_0

    .line 781
    :cond_2
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v1

    const-string v2, "subt"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 782
    new-instance v1, Ldef/ut;

    invoke-direct {v1}, Ldef/ut;-><init>()V

    invoke-virtual {v0, v1}, Ldef/tx;->b(Ldef/sv;)V

    goto :goto_0

    .line 783
    :cond_3
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v1

    const-string v2, "hint"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 784
    new-instance v1, Ldef/tq;

    invoke-direct {v1}, Ldef/tq;-><init>()V

    invoke-virtual {v0, v1}, Ldef/tx;->b(Ldef/sv;)V

    goto :goto_0

    .line 785
    :cond_4
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sbtl"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 786
    new-instance v1, Ldef/ub;

    invoke-direct {v1}, Ldef/ub;-><init>()V

    invoke-virtual {v0, v1}, Ldef/tx;->b(Ldef/sv;)V

    .line 788
    :cond_5
    :goto_0
    invoke-virtual {p0, p2, p1}, Ldef/abl;->f(Ldef/abb;Ldef/abf;)Ldef/tf;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/tx;->b(Ldef/sv;)V

    .line 789
    invoke-virtual {p0, p2, p1}, Ldef/abl;->e(Ldef/abb;Ldef/abf;)Ldef/sv;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/tx;->b(Ldef/sv;)V

    return-object v0
.end method

.method protected c(JJLcom/googlecode/mp4parser/authoring/tracks/h;ILdef/vy;)V
    .locals 4

    .line 352
    invoke-interface {p5}, Lcom/googlecode/mp4parser/authoring/tracks/h;->Dk()Ldef/uk;

    move-result-object p6

    const-string v0, "enc.[0]/sinf[0]/schm[0]"

    .line 353
    invoke-static {p6, v0}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v0

    check-cast v0, Ldef/up;

    const-string v0, "enc.[0]/sinf[0]/schi[0]/tenc[0]"

    .line 354
    invoke-static {p6, v0}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object p6

    check-cast p6, Ldef/bnk;

    .line 356
    new-instance v0, Ldef/bmr;

    invoke-direct {v0}, Ldef/bmr;-><init>()V

    const-string v1, "cenc"

    .line 357
    invoke-virtual {v0, v1}, Ldef/bmr;->lS(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 358
    invoke-virtual {v0, v1}, Ldef/bmr;->setFlags(I)V

    .line 359
    invoke-interface {p5}, Lcom/googlecode/mp4parser/authoring/tracks/h;->JQ()Z

    move-result v1

    if-eqz v1, :cond_1

    sub-long v1, p3, p1

    .line 360
    invoke-static {v1, v2}, Ldef/agv;->bA(J)I

    move-result p6

    new-array v1, p6, [S

    .line 362
    invoke-interface {p5}, Lcom/googlecode/mp4parser/authoring/tracks/h;->JR()Ljava/util/List;

    move-result-object p5

    const-wide/16 v2, 0x1

    sub-long/2addr p1, v2

    invoke-static {p1, p2}, Ldef/agv;->bA(J)I

    move-result p1

    sub-long/2addr p3, v2

    invoke-static {p3, p4}, Ldef/agv;->bA(J)I

    move-result p2

    invoke-interface {p5, p1, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p5

    const/4 p1, 0x0

    .line 363
    :goto_0
    array-length p2, v1

    if-lt p1, p2, :cond_0

    .line 366
    invoke-virtual {v0, v1}, Ldef/bmr;->c([S)V

    goto :goto_1

    .line 364
    :cond_0
    invoke-interface {p5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/bni;

    invoke-virtual {p2}, Ldef/bni;->getSize()I

    move-result p2

    int-to-short p2, p2

    aput-short p2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 368
    :cond_1
    invoke-virtual {p6}, Ldef/bnk;->KT()I

    move-result p5

    invoke-virtual {v0, p5}, Ldef/bmr;->pA(I)V

    sub-long/2addr p3, p1

    .line 369
    invoke-static {p3, p4}, Ldef/agv;->bA(J)I

    move-result p1

    invoke-virtual {v0, p1}, Ldef/bmr;->pB(I)V

    .line 371
    :goto_1
    invoke-virtual {p7, v0}, Ldef/vy;->b(Ldef/sv;)V

    return-void
.end method

.method protected c(JJLdef/abf;I)[J
    .locals 0

    .line 400
    invoke-virtual/range {p0 .. p6}, Ldef/abl;->b(JJLdef/abf;I)Ljava/util/List;

    move-result-object p1

    .line 402
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [J

    const/4 p3, 0x0

    .line 403
    :goto_0
    array-length p4, p2

    if-lt p3, p4, :cond_0

    return-object p2

    .line 404
    :cond_0
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ldef/abd;

    invoke-interface {p4}, Ldef/abd;->getSize()J

    move-result-wide p4

    aput-wide p4, p2, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_0
.end method

.method protected d(JJLdef/abf;I)Ldef/sv;
    .locals 9

    .line 521
    new-instance v8, Ldef/vq;

    invoke-direct {v8}, Ldef/vq;-><init>()V

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    move v6, p6

    move-object v7, v8

    .line 522
    invoke-virtual/range {v0 .. v7}, Ldef/abl;->a(JJLdef/abf;ILdef/vq;)V

    .line 523
    invoke-virtual/range {v0 .. v7}, Ldef/abl;->b(JJLdef/abf;ILdef/vq;)V

    .line 525
    invoke-virtual {v8}, Ldef/vq;->En()Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/wb;

    const/4 p2, 0x1

    .line 526
    invoke-virtual {p1, p2}, Ldef/wb;->ee(I)V

    .line 527
    invoke-virtual {v8}, Ldef/vq;->getSize()J

    move-result-wide p2

    const-wide/16 p4, 0x8

    add-long/2addr p2, p4

    long-to-int p2, p2

    invoke-virtual {p1, p2}, Ldef/wb;->ee(I)V

    return-object v8
.end method

.method protected d(Ldef/abb;Ldef/abf;)Ldef/sv;
    .locals 2

    .line 749
    new-instance p1, Ldef/tw;

    invoke-direct {p1}, Ldef/tw;-><init>()V

    .line 750
    invoke-interface {p2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->getCreationTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/tw;->setCreationTime(Ljava/util/Date;)V

    .line 751
    invoke-virtual {p0}, Ldef/abl;->getDate()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/tw;->b(Ljava/util/Date;)V

    const-wide/16 v0, 0x0

    .line 752
    invoke-virtual {p1, v0, v1}, Ldef/tw;->setDuration(J)V

    .line 753
    invoke-interface {p2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->CE()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ldef/tw;->ai(J)V

    .line 754
    invoke-interface {p2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object p2

    invoke-virtual {p2}, Ldef/abg;->getLanguage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/tw;->setLanguage(Ljava/lang/String;)V

    return-object p1
.end method

.method protected d(Ldef/abf;Ldef/abb;)Ldef/sv;
    .locals 0

    .line 794
    new-instance p2, Ldef/tp;

    invoke-direct {p2}, Ldef/tp;-><init>()V

    .line 795
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ldef/tp;->bt(Ljava/lang/String;)V

    return-object p2
.end method

.method public e(Ldef/abb;)Ldef/sv;
    .locals 4

    .line 64
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    const-string v0, "isom"

    .line 65
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v0, "iso2"

    .line 66
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v0, "avc1"

    .line 67
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 68
    new-instance v0, Ldef/tk;

    const-string v1, "isom"

    const-wide/16 v2, 0x0

    invoke-direct {v0, v1, v2, v3, p1}, Ldef/tk;-><init>(Ljava/lang/String;JLjava/util/List;)V

    return-object v0
.end method

.method protected e(Ldef/abb;Ldef/abf;)Ldef/sv;
    .locals 0

    .line 759
    new-instance p1, Ldef/um;

    invoke-direct {p1}, Ldef/um;-><init>()V

    .line 761
    invoke-virtual {p0, p2, p1}, Ldef/abl;->b(Ldef/abf;Ldef/um;)V

    .line 762
    new-instance p2, Ldef/uv;

    invoke-direct {p2}, Ldef/uv;-><init>()V

    invoke-virtual {p1, p2}, Ldef/um;->b(Ldef/sv;)V

    .line 763
    new-instance p2, Ldef/un;

    invoke-direct {p2}, Ldef/un;-><init>()V

    invoke-virtual {p1, p2}, Ldef/um;->b(Ldef/sv;)V

    .line 764
    new-instance p2, Ldef/ul;

    invoke-direct {p2}, Ldef/ul;-><init>()V

    invoke-virtual {p1, p2}, Ldef/um;->b(Ldef/sv;)V

    .line 765
    new-instance p2, Ldef/ur;

    invoke-direct {p2}, Ldef/ur;-><init>()V

    invoke-virtual {p1, p2}, Ldef/um;->b(Ldef/sv;)V

    return-object p1
.end method

.method protected e(Ldef/abf;Ldef/abb;)Ldef/sv;
    .locals 2

    .line 800
    new-instance v0, Ldef/tv;

    invoke-direct {v0}, Ldef/tv;-><init>()V

    .line 801
    invoke-virtual {p0, p2, p1}, Ldef/abl;->d(Ldef/abb;Ldef/abf;)Ldef/sv;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/tv;->b(Ldef/sv;)V

    .line 804
    invoke-virtual {p0, p1, p2}, Ldef/abl;->d(Ldef/abf;Ldef/abb;)Ldef/sv;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/tv;->b(Ldef/sv;)V

    .line 807
    invoke-virtual {p0, p1, p2}, Ldef/abl;->c(Ldef/abf;Ldef/abb;)Ldef/sv;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/tv;->b(Ldef/sv;)V

    return-object v0
.end method

.method protected f(Ldef/abf;Ldef/abb;)Ldef/sv;
    .locals 3

    .line 812
    sget-object v0, Ldef/abl;->aKc:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Creating Track "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 813
    new-instance v0, Ldef/ux;

    invoke-direct {v0}, Ldef/ux;-><init>()V

    .line 814
    invoke-virtual {p0, p2, p1}, Ldef/abl;->b(Ldef/abb;Ldef/abf;)Ldef/sv;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/ux;->b(Ldef/sv;)V

    .line 815
    invoke-virtual {p0, p1, p2}, Ldef/abl;->a(Ldef/abf;Ldef/abb;)Ldef/sv;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 817
    invoke-virtual {v0, v1}, Ldef/ux;->b(Ldef/sv;)V

    .line 819
    :cond_0
    invoke-virtual {p0, p1, p2}, Ldef/abl;->e(Ldef/abf;Ldef/abb;)Ldef/sv;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/ux;->b(Ldef/sv;)V

    return-object v0
.end method

.method protected f(Ldef/abb;Ldef/abf;)Ldef/tf;
    .locals 2

    .line 846
    new-instance p1, Ldef/tf;

    invoke-direct {p1}, Ldef/tf;-><init>()V

    .line 847
    new-instance p2, Ldef/tg;

    invoke-direct {p2}, Ldef/tg;-><init>()V

    .line 848
    invoke-virtual {p1, p2}, Ldef/tf;->b(Ldef/sv;)V

    .line 849
    new-instance v0, Ldef/td;

    invoke-direct {v0}, Ldef/td;-><init>()V

    const/4 v1, 0x1

    .line 850
    invoke-virtual {v0, v1}, Ldef/td;->setFlags(I)V

    .line 851
    invoke-virtual {p2, v0}, Ldef/tg;->b(Ldef/sv;)V

    return-object p1
.end method

.method protected f(Ldef/abb;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/abb;",
            ")",
            "Ljava/util/List<",
            "Ldef/sv;",
            ">;"
        }
    .end annotation

    .line 110
    new-instance v6, Ljava/util/LinkedList;

    invoke-direct {v6}, Ljava/util/LinkedList;-><init>()V

    .line 111
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 113
    invoke-virtual {p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v8, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    const/4 v0, 0x1

    const/4 v9, 0x0

    :goto_1
    if-lt v9, v8, :cond_0

    return-object v6

    .line 125
    :cond_0
    invoke-virtual {p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, v1, v9, v7}, Ldef/abl;->a(Ljava/util/List;ILjava/util/Map;)Ljava/util/List;

    move-result-object v1

    .line 127
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move v5, v0

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    add-int/lit8 v9, v9, 0x1

    move v0, v5

    goto :goto_1

    :cond_1
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ldef/abf;

    .line 128
    invoke-virtual {v7, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [J

    move-object v0, p0

    move-object v1, v6

    move v4, v9

    .line 129
    invoke-virtual/range {v0 .. v5}, Ldef/abl;->a(Ljava/util/List;Ldef/abf;[JII)I

    move-result v5

    goto :goto_2

    .line 113
    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/abf;

    .line 114
    iget-object v3, p0, Ldef/abl;->bbc:Ldef/abk;

    invoke-interface {v3, v2}, Ldef/abk;->b(Ldef/abf;)[J

    move-result-object v3

    .line 115
    invoke-virtual {v7, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    array-length v2, v3

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v8

    goto :goto_0
.end method

.method protected g(Ldef/abb;)Ldef/sv;
    .locals 7

    .line 539
    new-instance v0, Ldef/ua;

    invoke-direct {v0}, Ldef/ua;-><init>()V

    const/4 v1, 0x1

    .line 540
    invoke-virtual {v0, v1}, Ldef/ua;->setVersion(I)V

    .line 541
    invoke-virtual {p0}, Ldef/abl;->getDate()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/ua;->setCreationTime(Ljava/util/Date;)V

    .line 542
    invoke-virtual {p0}, Ldef/abl;->getDate()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/ua;->b(Ljava/util/Date;)V

    const-wide/16 v1, 0x0

    .line 543
    invoke-virtual {v0, v1, v2}, Ldef/ua;->setDuration(J)V

    .line 544
    invoke-virtual {p1}, Ldef/abb;->CE()J

    move-result-wide v3

    .line 545
    invoke-virtual {v0, v3, v4}, Ldef/ua;->ai(J)V

    .line 548
    invoke-virtual {p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    .line 551
    invoke-virtual {v0, v1, v2}, Ldef/ua;->aj(J)V

    return-object v0

    .line 548
    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/abf;

    .line 549
    invoke-interface {v3}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v4

    invoke-virtual {v4}, Ldef/abg;->DK()J

    move-result-wide v4

    cmp-long v6, v1, v4

    if-gez v6, :cond_0

    invoke-interface {v3}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v1

    invoke-virtual {v1}, Ldef/abg;->DK()J

    move-result-wide v1

    goto :goto_0
.end method

.method public getDate()Ljava/util/Date;
    .locals 1

    .line 60
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    return-object v0
.end method

.method protected h(Ldef/abb;)Ldef/sv;
    .locals 3

    .line 567
    new-instance v0, Ldef/tz;

    invoke-direct {v0}, Ldef/tz;-><init>()V

    .line 569
    invoke-virtual {p0, p1}, Ldef/abl;->g(Ldef/abb;)Ldef/sv;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/tz;->b(Ldef/sv;)V

    .line 570
    invoke-virtual {p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 573
    invoke-virtual {p0, p1}, Ldef/abl;->i(Ldef/abb;)Ldef/sv;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/tz;->b(Ldef/sv;)V

    return-object v0

    .line 570
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/abf;

    .line 571
    invoke-virtual {p0, v2, p1}, Ldef/abl;->f(Ldef/abf;Ldef/abb;)Ldef/sv;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldef/tz;->b(Ldef/sv;)V

    goto :goto_0
.end method

.method protected i(Ldef/abb;)Ldef/sv;
    .locals 8

    .line 707
    new-instance v0, Ldef/vo;

    invoke-direct {v0}, Ldef/vo;-><init>()V

    .line 708
    new-instance v1, Ldef/vp;

    invoke-direct {v1}, Ldef/vp;-><init>()V

    const/4 v2, 0x1

    .line 709
    invoke-virtual {v1, v2}, Ldef/vp;->setVersion(I)V

    .line 710
    invoke-virtual {p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2

    .line 716
    invoke-virtual {v0, v1}, Ldef/vo;->b(Ldef/sv;)V

    .line 718
    invoke-virtual {p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/abf;

    .line 719
    invoke-virtual {p0, p1, v1}, Ldef/abl;->a(Ldef/abb;Ldef/abf;)Ldef/sv;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/vo;->b(Ldef/sv;)V

    goto :goto_1

    .line 710
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/abf;

    .line 711
    invoke-direct {p0, p1, v3}, Ldef/abl;->c(Ldef/abb;Ldef/abf;)J

    move-result-wide v3

    .line 712
    invoke-virtual {v1}, Ldef/vp;->El()J

    move-result-wide v5

    cmp-long v7, v5, v3

    if-gez v7, :cond_0

    .line 713
    invoke-virtual {v1, v3, v4}, Ldef/vp;->aw(J)V

    goto :goto_0
.end method
