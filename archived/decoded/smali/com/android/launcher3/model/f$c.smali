.class Lcom/android/launcher3/model/f$c;
.super Ljava/lang/Object;
.source "GridSizeMigrationTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/model/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field private final adG:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/f$a;",
            ">;"
        }
    .end annotation
.end field

.field private final adH:Lcom/android/launcher3/util/h;

.field private final adI:Z

.field adJ:F

.field adK:F

.field adL:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/f$a;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic adM:Lcom/android/launcher3/model/f;

.field private final startY:I


# direct methods
.method public constructor <init>(Lcom/android/launcher3/model/f;Lcom/android/launcher3/util/h;Ljava/util/ArrayList;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/h;",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/f$a;",
            ">;I)V"
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 426
    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/model/f$c;-><init>(Lcom/android/launcher3/model/f;Lcom/android/launcher3/util/h;Ljava/util/ArrayList;IZ)V

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/model/f;Lcom/android/launcher3/util/h;Ljava/util/ArrayList;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/util/h;",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/f$a;",
            ">;IZ)V"
        }
    .end annotation

    .line 430
    iput-object p1, p0, Lcom/android/launcher3/model/f$c;->adM:Lcom/android/launcher3/model/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const p1, 0x7f7fffff    # Float.MAX_VALUE

    .line 420
    iput p1, p0, Lcom/android/launcher3/model/f$c;->adJ:F

    .line 421
    iput p1, p0, Lcom/android/launcher3/model/f$c;->adK:F

    .line 431
    iput-object p2, p0, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    .line 432
    iput-object p3, p0, Lcom/android/launcher3/model/f$c;->adG:Ljava/util/ArrayList;

    .line 433
    iput-boolean p5, p0, Lcom/android/launcher3/model/f$c;->adI:Z

    .line 434
    iput p4, p0, Lcom/android/launcher3/model/f$c;->startY:I

    .line 437
    iget-object p1, p0, Lcom/android/launcher3/model/f$c;->adG:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public a(IFFLjava/util/ArrayList;)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IFF",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/model/f$a;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v0, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    .line 453
    iget v5, v1, Lcom/android/launcher3/model/f$c;->adJ:F

    cmpl-float v5, v2, v5

    if-gez v5, :cond_19

    iget v5, v1, Lcom/android/launcher3/model/f$c;->adJ:F

    cmpl-float v5, v2, v5

    if-nez v5, :cond_0

    iget v5, v1, Lcom/android/launcher3/model/f$c;->adK:F

    cmpl-float v5, v3, v5

    if-ltz v5, :cond_0

    goto/16 :goto_d

    .line 458
    :cond_0
    iget-object v5, v1, Lcom/android/launcher3/model/f$c;->adG:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lt v0, v5, :cond_1

    .line 460
    iput v2, v1, Lcom/android/launcher3/model/f$c;->adJ:F

    .line 461
    iput v3, v1, Lcom/android/launcher3/model/f$c;->adK:F

    .line 464
    invoke-static/range {p4 .. p4}, Lcom/android/launcher3/model/f;->m(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, v1, Lcom/android/launcher3/model/f$c;->adL:Ljava/util/ArrayList;

    return-void

    .line 468
    :cond_1
    iget-object v5, v1, Lcom/android/launcher3/model/f$c;->adG:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/model/f$a;

    .line 469
    iget v6, v5, Lcom/android/launcher3/model/f$a;->tN:I

    .line 470
    iget v7, v5, Lcom/android/launcher3/model/f$a;->tO:I

    .line 473
    new-instance v8, Ljava/util/ArrayList;

    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x1

    add-int/2addr v9, v10

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 474
    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 475
    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 477
    iget v9, v5, Lcom/android/launcher3/model/f$a;->spanX:I

    if-gt v9, v10, :cond_d

    iget v9, v5, Lcom/android/launcher3/model/f$a;->spanY:I

    if-le v9, v10, :cond_2

    goto/16 :goto_6

    .line 554
    :cond_2
    iget v9, v1, Lcom/android/launcher3/model/f$c;->startY:I

    const v13, 0x7fffffff

    const v14, 0x7fffffff

    const v15, 0x7fffffff

    :goto_0
    iget-object v12, v1, Lcom/android/launcher3/model/f$c;->adM:Lcom/android/launcher3/model/f;

    invoke-static {v12}, Lcom/android/launcher3/model/f;->a(Lcom/android/launcher3/model/f;)I

    move-result v12

    if-ge v9, v12, :cond_7

    const/4 v12, 0x0

    .line 555
    :goto_1
    iget-object v10, v1, Lcom/android/launcher3/model/f$c;->adM:Lcom/android/launcher3/model/f;

    invoke-static {v10}, Lcom/android/launcher3/model/f;->b(Lcom/android/launcher3/model/f;)I

    move-result v10

    if-ge v12, v10, :cond_6

    .line 556
    iget-object v10, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    iget-object v10, v10, Lcom/android/launcher3/util/h;->amu:[[Z

    aget-object v10, v10, v12

    aget-boolean v10, v10, v9

    if-nez v10, :cond_4

    .line 557
    iget-boolean v10, v1, Lcom/android/launcher3/model/f$c;->adI:Z

    if-eqz v10, :cond_3

    move/from16 v18, v13

    const/4 v10, 0x0

    goto :goto_2

    :cond_3
    iget v10, v5, Lcom/android/launcher3/model/f$a;->tN:I

    sub-int/2addr v10, v12

    iget v11, v5, Lcom/android/launcher3/model/f$a;->tN:I

    sub-int/2addr v11, v12

    mul-int v10, v10, v11

    iget v11, v5, Lcom/android/launcher3/model/f$a;->tO:I

    sub-int/2addr v11, v9

    move/from16 v18, v13

    iget v13, v5, Lcom/android/launcher3/model/f$a;->tO:I

    sub-int/2addr v13, v9

    mul-int v11, v11, v13

    add-int/2addr v10, v11

    :goto_2
    if-ge v10, v15, :cond_5

    move v14, v9

    move v15, v10

    move v13, v12

    goto :goto_3

    :cond_4
    move/from16 v18, v13

    :cond_5
    move/from16 v13, v18

    :goto_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_6
    move/from16 v18, v13

    add-int/lit8 v9, v9, 0x1

    const/4 v10, 0x1

    goto :goto_0

    .line 568
    :cond_7
    iget-object v9, v1, Lcom/android/launcher3/model/f$c;->adM:Lcom/android/launcher3/model/f;

    invoke-static {v9}, Lcom/android/launcher3/model/f;->b(Lcom/android/launcher3/model/f;)I

    move-result v9

    if-ge v13, v9, :cond_b

    iget-object v9, v1, Lcom/android/launcher3/model/f$c;->adM:Lcom/android/launcher3/model/f;

    invoke-static {v9}, Lcom/android/launcher3/model/f;->a(Lcom/android/launcher3/model/f;)I

    move-result v9

    if-ge v14, v9, :cond_b

    if-eq v13, v6, :cond_8

    .line 571
    iput v13, v5, Lcom/android/launcher3/model/f$a;->tN:I

    const/high16 v9, 0x3f800000    # 1.0f

    add-float v10, v3, v9

    goto :goto_4

    :cond_8
    const/high16 v9, 0x3f800000    # 1.0f

    move v10, v3

    :goto_4
    if-eq v14, v7, :cond_9

    .line 575
    iput v14, v5, Lcom/android/launcher3/model/f$a;->tO:I

    add-float/2addr v10, v9

    .line 578
    :cond_9
    iget-boolean v9, v1, Lcom/android/launcher3/model/f$c;->adI:Z

    if-eqz v9, :cond_a

    move v10, v3

    .line 581
    :cond_a
    iget-object v9, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    const/4 v11, 0x1

    invoke-virtual {v9, v5, v11}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    add-int/2addr v0, v11

    .line 582
    invoke-virtual {v1, v0, v2, v10, v8}, Lcom/android/launcher3/model/f$c;->a(IFFLjava/util/ArrayList;)V

    .line 583
    iget-object v8, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    const/4 v9, 0x0

    invoke-virtual {v8, v5, v9}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    .line 584
    iput v6, v5, Lcom/android/launcher3/model/f$a;->tN:I

    .line 585
    iput v7, v5, Lcom/android/launcher3/model/f$a;->tO:I

    .line 593
    iget-object v6, v1, Lcom/android/launcher3/model/f$c;->adG:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v0, v6, :cond_18

    iget-object v6, v1, Lcom/android/launcher3/model/f$c;->adG:Ljava/util/ArrayList;

    .line 594
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/model/f$a;

    iget v6, v6, Lcom/android/launcher3/model/f$a;->weight:F

    iget v7, v5, Lcom/android/launcher3/model/f$a;->weight:F

    cmpl-float v6, v6, v7

    if-ltz v6, :cond_18

    iget-boolean v6, v1, Lcom/android/launcher3/model/f$c;->adI:Z

    if-nez v6, :cond_18

    .line 595
    iget v5, v5, Lcom/android/launcher3/model/f$a;->weight:F

    add-float/2addr v2, v5

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/android/launcher3/model/f$c;->a(IFFLjava/util/ArrayList;)V

    goto/16 :goto_c

    :cond_b
    const/4 v6, 0x1

    add-int/2addr v0, v6

    .line 599
    :goto_5
    iget-object v6, v1, Lcom/android/launcher3/model/f$c;->adG:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v0, v6, :cond_c

    .line 600
    iget-object v6, v1, Lcom/android/launcher3/model/f$c;->adG:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/model/f$a;

    iget v6, v6, Lcom/android/launcher3/model/f$a;->weight:F

    add-float/2addr v2, v6

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 602
    :cond_c
    iget-object v0, v1, Lcom/android/launcher3/model/f$c;->adG:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget v5, v5, Lcom/android/launcher3/model/f$a;->weight:F

    add-float/2addr v2, v5

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/android/launcher3/model/f$c;->a(IFFLjava/util/ArrayList;)V

    goto/16 :goto_c

    .line 481
    :cond_d
    :goto_6
    iget v9, v5, Lcom/android/launcher3/model/f$a;->spanX:I

    .line 482
    iget v10, v5, Lcom/android/launcher3/model/f$a;->spanY:I

    .line 484
    iget v11, v1, Lcom/android/launcher3/model/f$c;->startY:I

    :goto_7
    iget-object v12, v1, Lcom/android/launcher3/model/f$c;->adM:Lcom/android/launcher3/model/f;

    invoke-static {v12}, Lcom/android/launcher3/model/f;->a(Lcom/android/launcher3/model/f;)I

    move-result v12

    if-ge v11, v12, :cond_17

    const/4 v12, 0x0

    .line 485
    :goto_8
    iget-object v13, v1, Lcom/android/launcher3/model/f$c;->adM:Lcom/android/launcher3/model/f;

    invoke-static {v13}, Lcom/android/launcher3/model/f;->b(Lcom/android/launcher3/model/f;)I

    move-result v13

    if-ge v12, v13, :cond_16

    if-eq v12, v6, :cond_e

    .line 488
    iput v12, v5, Lcom/android/launcher3/model/f$a;->tN:I

    const/high16 v13, 0x3f800000    # 1.0f

    add-float v14, v3, v13

    goto :goto_9

    :cond_e
    const/high16 v13, 0x3f800000    # 1.0f

    move v14, v3

    :goto_9
    if-eq v11, v7, :cond_f

    .line 492
    iput v11, v5, Lcom/android/launcher3/model/f$a;->tO:I

    add-float/2addr v14, v13

    .line 495
    :cond_f
    iget-boolean v13, v1, Lcom/android/launcher3/model/f$c;->adI:Z

    if-eqz v13, :cond_10

    move v14, v3

    .line 499
    :cond_10
    iget-object v13, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    invoke-virtual {v13, v12, v11, v9, v10}, Lcom/android/launcher3/util/h;->b(IIII)Z

    move-result v13

    if-eqz v13, :cond_11

    .line 501
    iget-object v13, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    const/4 v15, 0x1

    invoke-virtual {v13, v5, v15}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    add-int/lit8 v13, v0, 0x1

    .line 502
    invoke-virtual {v1, v13, v2, v14, v8}, Lcom/android/launcher3/model/f$c;->a(IFFLjava/util/ArrayList;)V

    .line 503
    iget-object v13, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    const/4 v15, 0x0

    invoke-virtual {v13, v5, v15}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    .line 507
    :cond_11
    iget v13, v5, Lcom/android/launcher3/model/f$a;->zf:I

    if-le v9, v13, :cond_12

    iget-object v13, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    add-int/lit8 v15, v9, -0x1

    invoke-virtual {v13, v12, v11, v15, v10}, Lcom/android/launcher3/util/h;->b(IIII)Z

    move-result v13

    if-eqz v13, :cond_12

    .line 508
    iget v13, v5, Lcom/android/launcher3/model/f$a;->spanX:I

    const/4 v15, 0x1

    sub-int/2addr v13, v15

    iput v13, v5, Lcom/android/launcher3/model/f$a;->spanX:I

    .line 509
    iget-object v13, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    invoke-virtual {v13, v5, v15}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    add-int/lit8 v13, v0, 0x1

    const/high16 v16, 0x3f800000    # 1.0f

    add-float v15, v14, v16

    .line 511
    invoke-virtual {v1, v13, v2, v15, v8}, Lcom/android/launcher3/model/f$c;->a(IFFLjava/util/ArrayList;)V

    .line 512
    iget-object v13, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    const/4 v15, 0x0

    invoke-virtual {v13, v5, v15}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    .line 513
    iget v13, v5, Lcom/android/launcher3/model/f$a;->spanX:I

    const/4 v15, 0x1

    add-int/2addr v13, v15

    iput v13, v5, Lcom/android/launcher3/model/f$a;->spanX:I

    .line 517
    :cond_12
    iget v13, v5, Lcom/android/launcher3/model/f$a;->zg:I

    if-le v10, v13, :cond_13

    iget-object v13, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    add-int/lit8 v15, v10, -0x1

    invoke-virtual {v13, v12, v11, v9, v15}, Lcom/android/launcher3/util/h;->b(IIII)Z

    move-result v13

    if-eqz v13, :cond_13

    .line 518
    iget v13, v5, Lcom/android/launcher3/model/f$a;->spanY:I

    const/4 v15, 0x1

    sub-int/2addr v13, v15

    iput v13, v5, Lcom/android/launcher3/model/f$a;->spanY:I

    .line 519
    iget-object v13, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    invoke-virtual {v13, v5, v15}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    add-int/lit8 v13, v0, 0x1

    const/high16 v17, 0x3f800000    # 1.0f

    add-float v15, v14, v17

    .line 521
    invoke-virtual {v1, v13, v2, v15, v8}, Lcom/android/launcher3/model/f$c;->a(IFFLjava/util/ArrayList;)V

    .line 522
    iget-object v13, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    const/4 v15, 0x0

    invoke-virtual {v13, v5, v15}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    .line 523
    iget v13, v5, Lcom/android/launcher3/model/f$a;->spanY:I

    const/4 v15, 0x1

    add-int/2addr v13, v15

    iput v13, v5, Lcom/android/launcher3/model/f$a;->spanY:I

    goto :goto_a

    :cond_13
    const/high16 v17, 0x3f800000    # 1.0f

    .line 527
    :goto_a
    iget v13, v5, Lcom/android/launcher3/model/f$a;->zg:I

    if-le v10, v13, :cond_14

    iget v13, v5, Lcom/android/launcher3/model/f$a;->zf:I

    if-le v9, v13, :cond_14

    iget-object v13, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    add-int/lit8 v15, v9, -0x1

    move/from16 v19, v9

    add-int/lit8 v9, v10, -0x1

    .line 528
    invoke-virtual {v13, v12, v11, v15, v9}, Lcom/android/launcher3/util/h;->b(IIII)Z

    move-result v9

    if-eqz v9, :cond_15

    .line 529
    iget v9, v5, Lcom/android/launcher3/model/f$a;->spanX:I

    const/4 v13, 0x1

    sub-int/2addr v9, v13

    iput v9, v5, Lcom/android/launcher3/model/f$a;->spanX:I

    .line 530
    iget v9, v5, Lcom/android/launcher3/model/f$a;->spanY:I

    sub-int/2addr v9, v13

    iput v9, v5, Lcom/android/launcher3/model/f$a;->spanY:I

    .line 531
    iget-object v9, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    invoke-virtual {v9, v5, v13}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    add-int/lit8 v9, v0, 0x1

    const/high16 v15, 0x40000000    # 2.0f

    add-float/2addr v14, v15

    .line 533
    invoke-virtual {v1, v9, v2, v14, v8}, Lcom/android/launcher3/model/f$c;->a(IFFLjava/util/ArrayList;)V

    .line 534
    iget-object v9, v1, Lcom/android/launcher3/model/f$c;->adH:Lcom/android/launcher3/util/h;

    const/4 v14, 0x0

    invoke-virtual {v9, v5, v14}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    .line 535
    iget v9, v5, Lcom/android/launcher3/model/f$a;->spanX:I

    add-int/2addr v9, v13

    iput v9, v5, Lcom/android/launcher3/model/f$a;->spanX:I

    .line 536
    iget v9, v5, Lcom/android/launcher3/model/f$a;->spanY:I

    add-int/2addr v9, v13

    iput v9, v5, Lcom/android/launcher3/model/f$a;->spanY:I

    goto :goto_b

    :cond_14
    move/from16 v19, v9

    :cond_15
    const/4 v14, 0x0

    .line 538
    :goto_b
    iput v6, v5, Lcom/android/launcher3/model/f$a;->tN:I

    .line 539
    iput v7, v5, Lcom/android/launcher3/model/f$a;->tO:I

    add-int/lit8 v12, v12, 0x1

    move/from16 v9, v19

    goto/16 :goto_8

    :cond_16
    move/from16 v19, v9

    const/4 v14, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_7

    :cond_17
    const/4 v9, 0x1

    add-int/2addr v0, v9

    .line 546
    iget v5, v5, Lcom/android/launcher3/model/f$a;->weight:F

    add-float/2addr v2, v5

    :try_start_0
    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/android/launcher3/model/f$c;->a(IFFLjava/util/ArrayList;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_18
    :goto_c
    return-void

    :cond_19
    :goto_d
    return-void

    :catch_0
    move-exception v0

    move-object v2, v0

    throw v2
.end method

.method public ro()V
    .locals 3

    .line 441
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1, v1, v0}, Lcom/android/launcher3/model/f$c;->a(IFFLjava/util/ArrayList;)V

    return-void
.end method
