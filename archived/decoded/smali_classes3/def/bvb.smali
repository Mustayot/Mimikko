.class public Ldef/bvb;
.super Ljava/lang/Object;

# interfaces
.implements Ldef/buv;


# instance fields
.field a:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/bvb;->a:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public a(Ljp/live2d/b;[Z)I
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v3, v0, Ldef/bvb;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Ljp/live2d/b;->aLr()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    if-lt v6, v3, :cond_0

    return v7

    :cond_0
    iget-object v8, v0, Ldef/bvb;->a:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldef/bva;

    invoke-virtual {v8, v4}, Ldef/bva;->a(I)I

    move-result v9

    const/4 v10, -0x2

    if-ne v9, v10, :cond_1

    invoke-virtual {v8}, Ldef/bva;->a()Ldef/bur;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljp/live2d/b;->b(Ldef/bur;)I

    move-result v9

    invoke-virtual {v8, v9, v4}, Ldef/bva;->a(II)V

    :cond_1
    if-ltz v9, :cond_c

    if-gez v9, :cond_2

    const/4 v9, 0x0

    goto :goto_1

    :cond_2
    invoke-virtual {v1, v9}, Ljp/live2d/b;->qQ(I)F

    move-result v9

    :goto_1
    invoke-virtual {v8}, Ldef/bva;->b()I

    move-result v11

    invoke-virtual {v8}, Ldef/bva;->c()[F

    move-result-object v12

    const/4 v13, -0x1

    const/4 v14, 0x1

    if-lt v11, v14, :cond_b

    const v15, 0x38d1b717    # 1.0E-4f

    if-ne v11, v14, :cond_4

    aget v11, v12, v5

    sub-float v12, v11, v15

    cmpg-float v12, v12, v9

    if-gez v12, :cond_3

    add-float/2addr v11, v15

    cmpg-float v9, v9, v11

    if-gez v9, :cond_3

    :goto_2
    goto :goto_3

    :cond_3
    aput-boolean v14, p2, v5

    :goto_3
    const/4 v10, 0x0

    const/4 v13, 0x0

    goto :goto_8

    :cond_4
    aget v16, v12, v5

    sub-float v17, v16, v15

    cmpg-float v17, v9, v17

    if-gez v17, :cond_5

    aput-boolean v14, p2, v5

    goto :goto_3

    :cond_5
    add-float v17, v16, v15

    cmpg-float v17, v9, v17

    if-gez v17, :cond_6

    goto :goto_2

    :cond_6
    const/4 v10, 0x1

    :goto_4
    if-lt v10, v11, :cond_7

    move v9, v7

    const/4 v7, 0x0

    const/4 v10, 0x0

    goto :goto_6

    :cond_7
    aget v17, v12, v10

    add-float v18, v17, v15

    cmpg-float v18, v9, v18

    if-gez v18, :cond_a

    sub-float v12, v17, v15

    cmpg-float v12, v12, v9

    if-gez v12, :cond_8

    const/4 v9, 0x0

    goto :goto_5

    :cond_8
    add-int/lit8 v10, v10, -0x1

    sub-float v9, v9, v16

    sub-float v17, v17, v16

    div-float v9, v9, v17

    add-int/lit8 v7, v7, 0x1

    :goto_5
    move v13, v10

    move v10, v9

    move v9, v7

    const/4 v7, 0x1

    :goto_6
    if-nez v7, :cond_9

    add-int/lit8 v7, v11, -0x1

    aput-boolean v14, p2, v5

    move v13, v7

    move v7, v9

    goto :goto_7

    :cond_9
    move v7, v9

    goto :goto_8

    :cond_a
    add-int/lit8 v10, v10, 0x1

    move/from16 v16, v17

    goto :goto_4

    :cond_b
    :goto_7
    const/4 v10, 0x0

    :goto_8
    invoke-virtual {v8, v13}, Ldef/bva;->b(I)V

    invoke-virtual {v8, v10}, Ldef/bva;->a(F)V

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_c
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "PivotManager#calcPivotValue() :tmpParamIndex < 0 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ldef/bva;->a()Ldef/bur;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public a()V
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/bvb;->a:Ljava/util/ArrayList;

    return-void
.end method

.method public a(I)V
    .locals 10

    iget-object v0, p0, Ldef/bvb;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, p1

    const/4 p1, 0x0

    :goto_0
    if-lt p1, v0, :cond_0

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "\n"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    return-void

    :cond_0
    iget-object v3, p0, Ldef/bvb;->a:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bva;

    invoke-virtual {v3}, Ldef/bva;->b()I

    move-result v4

    invoke-virtual {v3}, Ldef/bva;->b()I

    move-result v5

    rem-int v5, v2, v5

    invoke-virtual {v3}, Ldef/bva;->c()[F

    move-result-object v6

    aget v6, v6, v5

    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v8, "%s[%d]=%7.2f / "

    const/4 v9, 0x3

    new-array v9, v9, [Ljava/lang/Object;

    invoke-virtual {v3}, Ldef/bva;->a()Ldef/bur;

    move-result-object v3

    aput-object v3, v9, v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v9, v5

    const/4 v3, 0x2

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v9, v3

    invoke-virtual {v7, v8, v9}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    div-int/2addr v2, v4

    add-int/lit8 p1, p1, 0x1

    goto :goto_0
.end method

.method public a(Ldef/bur;I[F)V
    .locals 3

    new-array v0, p2, [F

    const/4 v1, 0x0

    :goto_0
    if-lt v1, p2, :cond_0

    new-instance p3, Ldef/bva;

    invoke-direct {p3}, Ldef/bva;-><init>()V

    invoke-virtual {p3, p1}, Ldef/bva;->a(Ldef/bur;)V

    invoke-virtual {p3, p2, v0}, Ldef/bva;->a(I[F)V

    iget-object p1, p0, Ldef/bvb;->a:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    aget v2, p3, v1

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public a([S[FI)V
    .locals 17

    move-object/from16 v0, p0

    const/4 v3, 0x1

    shl-int v4, v3, p3

    add-int/lit8 v5, v4, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x41

    if-le v5, v7, :cond_0

    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v7, "=================================================\n"

    new-array v8, v6, [Ljava/lang/Object;

    invoke-virtual {v5, v7, v8}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v7, "\u60f3\u5b9a\u30b5\u30a4\u30ba\u3092\u8d85\u3048\u308b\u88dc\u9593\u56de\u6570\u3067\u3059 %d\n "

    new-array v8, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v6

    invoke-virtual {v5, v7, v8}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v7, "Live2D.h / PIVOT_TABLE_SIZE \u3092\u5927\u304d\u304f\u3057\u3066\u4e0b\u3055\u3044\n"

    new-array v8, v6, [Ljava/lang/Object;

    invoke-virtual {v5, v7, v8}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v7, "=================================================\n"

    new-array v8, v6, [Ljava/lang/Object;

    invoke-virtual {v5, v7, v8}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    :cond_0
    iget-object v5, v0, Ldef/bvb;->a:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v7, 0x0

    :goto_0
    if-lt v7, v4, :cond_8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x1

    :goto_1
    if-lt v8, v5, :cond_1

    const/16 v3, 0x7fff

    aput-short v3, p1, v4

    const/high16 v1, -0x40800000    # -1.0f

    aput v1, p2, v9

    return-void

    :cond_1
    iget-object v7, v0, Ldef/bvb;->a:Ljava/util/ArrayList;

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    move-object v12, v7

    check-cast v12, Ldef/bva;

    invoke-virtual {v12}, Ldef/bva;->e()F

    move-result v7

    const/4 v13, 0x0

    cmpl-float v7, v7, v13

    if-nez v7, :cond_5

    invoke-virtual {v12}, Ldef/bva;->d()I

    move-result v7

    mul-int v7, v7, v10

    if-gez v7, :cond_3

    sget-boolean v13, Ljp/live2d/Live2D;->dLy:Z

    if-nez v13, :cond_2

    goto :goto_2

    :cond_2
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "PivotManager#calcPivotIndexies()\u3088\u308a\u524d\u306b tmpPivotIndex\u304c\u9069\u5207\u306b\u8a2d\u5b9a\u3055\u308c\u3066\u3044\u307e\u305b\u3093"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3
    :goto_2
    const/4 v13, 0x0

    :goto_3
    if-lt v13, v4, :cond_4

    goto :goto_5

    :cond_4
    aget-short v14, p1, v13

    add-int/2addr v14, v7

    int-to-short v14, v14

    aput-short v14, p1, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    :cond_5
    invoke-virtual {v12}, Ldef/bva;->d()I

    move-result v7

    mul-int v13, v10, v7

    invoke-virtual {v12}, Ldef/bva;->d()I

    move-result v7

    add-int/2addr v7, v3

    mul-int v14, v10, v7

    const/4 v7, 0x0

    :goto_4
    if-lt v7, v4, :cond_6

    add-int/lit8 v7, v9, 0x1

    invoke-virtual {v12}, Ldef/bva;->e()F

    move-result v13

    aput v13, p2, v9

    mul-int/lit8 v11, v11, 0x2

    move v9, v7

    :goto_5
    invoke-virtual {v12}, Ldef/bva;->b()I

    move-result v7

    mul-int v10, v10, v7

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_6
    aget-short v15, p1, v7

    div-int v16, v7, v11

    rem-int/lit8 v16, v16, 0x2

    if-nez v16, :cond_7

    move/from16 v16, v13

    goto :goto_6

    :cond_7
    move/from16 v16, v14

    :goto_6
    add-int v15, v15, v16

    int-to-short v15, v15

    aput-short v15, p1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_8
    aput-short v6, p1, v7

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0
.end method

.method public a(Ljp/live2d/b;)Z
    .locals 5

    invoke-virtual {p1}, Ljp/live2d/b;->aLs()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Ljp/live2d/b;->aLr()I

    move-result v0

    iget-object v2, p0, Ldef/bvb;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    :goto_0
    if-gez v2, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    iget-object v3, p0, Ldef/bvb;->a:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bva;

    invoke-virtual {v3, v0}, Ldef/bva;->a(I)I

    move-result v3

    const/4 v4, -0x2

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Ldef/bvb;->a:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bva;

    invoke-virtual {v3}, Ldef/bva;->a()Ldef/bur;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljp/live2d/b;->b(Ldef/bur;)I

    move-result v3

    :cond_2
    invoke-virtual {p1, v3}, Ljp/live2d/b;->qW(I)Z

    move-result v3

    if-eqz v3, :cond_3

    return v1

    :cond_3
    add-int/lit8 v2, v2, -0x1

    goto :goto_0
.end method

.method public b()I
    .locals 1

    iget-object v0, p0, Ldef/bvb;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public c()Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Ldef/bvb;->a:Ljava/util/ArrayList;

    return-object v0
.end method

.method public readV2(Ldef/but;)V
    .locals 0

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Ldef/bvb;->a:Ljava/util/ArrayList;

    return-void
.end method
