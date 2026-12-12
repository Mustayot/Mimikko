.class Lcom/android/launcher3/CellLayout$e;
.super Ljava/lang/Object;
.source "CellLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/CellLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/CellLayout$e$a;
    }
.end annotation


# static fields
.field static final BOTTOM:I = 0x8

.field static final LEFT:I = 0x1

.field static final RIGHT:I = 0x4

.field static final TOP:I = 0x2


# instance fields
.field final synthetic tz:Lcom/android/launcher3/CellLayout;

.field final un:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final uo:Lcom/android/launcher3/CellLayout$c;

.field final uq:Landroid/graphics/Rect;

.field final ur:[I

.field final us:[I

.field final ut:[I

.field final uu:[I

.field uv:I

.field uw:Z

.field final ux:Lcom/android/launcher3/CellLayout$e$a;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/CellLayout;Ljava/util/ArrayList;Lcom/android/launcher3/CellLayout$c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;",
            "Lcom/android/launcher3/CellLayout$c;",
            ")V"
        }
    .end annotation

    .line 1511
    iput-object p1, p0, Lcom/android/launcher3/CellLayout$e;->tz:Lcom/android/launcher3/CellLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1501
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/CellLayout$e;->uq:Landroid/graphics/Rect;

    .line 1503
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$e;->tz:Lcom/android/launcher3/CellLayout;

    invoke-static {p1}, Lcom/android/launcher3/CellLayout;->a(Lcom/android/launcher3/CellLayout;)I

    move-result p1

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/android/launcher3/CellLayout$e;->ur:[I

    .line 1504
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$e;->tz:Lcom/android/launcher3/CellLayout;

    invoke-static {p1}, Lcom/android/launcher3/CellLayout;->a(Lcom/android/launcher3/CellLayout;)I

    move-result p1

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/android/launcher3/CellLayout$e;->us:[I

    .line 1505
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$e;->tz:Lcom/android/launcher3/CellLayout;

    invoke-static {p1}, Lcom/android/launcher3/CellLayout;->b(Lcom/android/launcher3/CellLayout;)I

    move-result p1

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/android/launcher3/CellLayout$e;->ut:[I

    .line 1506
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$e;->tz:Lcom/android/launcher3/CellLayout;

    invoke-static {p1}, Lcom/android/launcher3/CellLayout;->b(Lcom/android/launcher3/CellLayout;)I

    move-result p1

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/android/launcher3/CellLayout$e;->uu:[I

    .line 1646
    new-instance p1, Lcom/android/launcher3/CellLayout$e$a;

    invoke-direct {p1, p0}, Lcom/android/launcher3/CellLayout$e$a;-><init>(Lcom/android/launcher3/CellLayout$e;)V

    iput-object p1, p0, Lcom/android/launcher3/CellLayout$e;->ux:Lcom/android/launcher3/CellLayout$e$a;

    .line 1512
    invoke-virtual {p2}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/android/launcher3/CellLayout$e;->un:Ljava/util/ArrayList;

    .line 1513
    iput-object p3, p0, Lcom/android/launcher3/CellLayout$e;->uo:Lcom/android/launcher3/CellLayout$c;

    .line 1514
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout$e;->hM()V

    return-void
.end method


# virtual methods
.method Q(I)V
    .locals 7

    .line 1531
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e;->un:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_9

    .line 1533
    iget-object v2, p0, Lcom/android/launcher3/CellLayout$e;->uo:Lcom/android/launcher3/CellLayout$c;

    iget-object v2, v2, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    iget-object v3, p0, Lcom/android/launcher3/CellLayout$e;->un:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/util/a;

    const/4 v3, 0x4

    if-eq p1, v3, :cond_6

    const/16 v3, 0x8

    if-eq p1, v3, :cond_4

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_5

    .line 1552
    :pswitch_0
    iget v3, v2, Lcom/android/launcher3/util/a;->tO:I

    .line 1553
    iget v4, v2, Lcom/android/launcher3/util/a;->tN:I

    :goto_1
    iget v5, v2, Lcom/android/launcher3/util/a;->tN:I

    iget v6, v2, Lcom/android/launcher3/util/a;->spanX:I

    add-int/2addr v5, v6

    if-ge v4, v5, :cond_8

    .line 1554
    iget-object v5, p0, Lcom/android/launcher3/CellLayout$e;->ut:[I

    aget v5, v5, v4

    if-lt v3, v5, :cond_0

    iget-object v5, p0, Lcom/android/launcher3/CellLayout$e;->ut:[I

    aget v5, v5, v4

    if-gez v5, :cond_1

    .line 1555
    :cond_0
    iget-object v5, p0, Lcom/android/launcher3/CellLayout$e;->ut:[I

    aput v3, v5, v4

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1536
    :pswitch_1
    iget v3, v2, Lcom/android/launcher3/util/a;->tN:I

    .line 1537
    iget v4, v2, Lcom/android/launcher3/util/a;->tO:I

    :goto_2
    iget v5, v2, Lcom/android/launcher3/util/a;->tO:I

    iget v6, v2, Lcom/android/launcher3/util/a;->spanY:I

    add-int/2addr v5, v6

    if-ge v4, v5, :cond_8

    .line 1538
    iget-object v5, p0, Lcom/android/launcher3/CellLayout$e;->ur:[I

    aget v5, v5, v4

    if-lt v3, v5, :cond_2

    iget-object v5, p0, Lcom/android/launcher3/CellLayout$e;->ur:[I

    aget v5, v5, v4

    if-gez v5, :cond_3

    .line 1539
    :cond_2
    iget-object v5, p0, Lcom/android/launcher3/CellLayout$e;->ur:[I

    aput v3, v5, v4

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 1560
    :cond_4
    iget v3, v2, Lcom/android/launcher3/util/a;->tO:I

    iget v4, v2, Lcom/android/launcher3/util/a;->spanY:I

    add-int/2addr v3, v4

    .line 1561
    iget v4, v2, Lcom/android/launcher3/util/a;->tN:I

    :goto_3
    iget v5, v2, Lcom/android/launcher3/util/a;->tN:I

    iget v6, v2, Lcom/android/launcher3/util/a;->spanX:I

    add-int/2addr v5, v6

    if-ge v4, v5, :cond_8

    .line 1562
    iget-object v5, p0, Lcom/android/launcher3/CellLayout$e;->uu:[I

    aget v5, v5, v4

    if-le v3, v5, :cond_5

    .line 1563
    iget-object v5, p0, Lcom/android/launcher3/CellLayout$e;->uu:[I

    aput v3, v5, v4

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 1544
    :cond_6
    iget v3, v2, Lcom/android/launcher3/util/a;->tN:I

    iget v4, v2, Lcom/android/launcher3/util/a;->spanX:I

    add-int/2addr v3, v4

    .line 1545
    iget v4, v2, Lcom/android/launcher3/util/a;->tO:I

    :goto_4
    iget v5, v2, Lcom/android/launcher3/util/a;->tO:I

    iget v6, v2, Lcom/android/launcher3/util/a;->spanY:I

    add-int/2addr v5, v6

    if-ge v4, v5, :cond_8

    .line 1546
    iget-object v5, p0, Lcom/android/launcher3/CellLayout$e;->us:[I

    aget v5, v5, v4

    if-le v3, v5, :cond_7

    .line 1547
    iget-object v5, p0, Lcom/android/launcher3/CellLayout$e;->us:[I

    aput v3, v5, v4

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_8
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_9
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public R(I)V
    .locals 1

    .line 1667
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e;->ux:Lcom/android/launcher3/CellLayout$e$a;

    iput p1, v0, Lcom/android/launcher3/CellLayout$e$a;->uy:I

    .line 1668
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$e;->uo:Lcom/android/launcher3/CellLayout$c;

    iget-object p1, p1, Lcom/android/launcher3/CellLayout$c;->tK:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e;->ux:Lcom/android/launcher3/CellLayout$e$a;

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method a(Landroid/view/View;I)Z
    .locals 4

    .line 1572
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e;->uo:Lcom/android/launcher3/CellLayout$c;

    iget-object v0, v0, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/util/a;

    .line 1574
    iget v0, p0, Lcom/android/launcher3/CellLayout$e;->uv:I

    and-int/2addr v0, p2

    if-ne v0, p2, :cond_0

    .line 1575
    invoke-virtual {p0, p2}, Lcom/android/launcher3/CellLayout$e;->Q(I)V

    .line 1576
    iget v0, p0, Lcom/android/launcher3/CellLayout$e;->uv:I

    xor-int/lit8 v1, p2, -0x1

    and-int/2addr v0, v1

    iput v0, p0, Lcom/android/launcher3/CellLayout$e;->uv:I

    :cond_0
    const/4 v0, 0x4

    const/4 v1, 0x1

    if-eq p2, v0, :cond_5

    const/16 v0, 0x8

    if-eq p2, v0, :cond_3

    packed-switch p2, :pswitch_data_0

    goto :goto_4

    .line 1595
    :pswitch_0
    iget p2, p1, Lcom/android/launcher3/util/a;->tN:I

    :goto_0
    iget v0, p1, Lcom/android/launcher3/util/a;->tN:I

    iget v2, p1, Lcom/android/launcher3/util/a;->spanX:I

    add-int/2addr v0, v2

    if-ge p2, v0, :cond_7

    .line 1596
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e;->ut:[I

    aget v0, v0, p2

    iget v2, p1, Lcom/android/launcher3/util/a;->tO:I

    iget v3, p1, Lcom/android/launcher3/util/a;->spanY:I

    add-int/2addr v2, v3

    if-ne v0, v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 1581
    :pswitch_1
    iget p2, p1, Lcom/android/launcher3/util/a;->tO:I

    :goto_1
    iget v0, p1, Lcom/android/launcher3/util/a;->tO:I

    iget v2, p1, Lcom/android/launcher3/util/a;->spanY:I

    add-int/2addr v0, v2

    if-ge p2, v0, :cond_7

    .line 1582
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e;->ur:[I

    aget v0, v0, p2

    iget v2, p1, Lcom/android/launcher3/util/a;->tN:I

    iget v3, p1, Lcom/android/launcher3/util/a;->spanX:I

    add-int/2addr v2, v3

    if-ne v0, v2, :cond_2

    return v1

    :cond_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 1602
    :cond_3
    iget p2, p1, Lcom/android/launcher3/util/a;->tN:I

    :goto_2
    iget v0, p1, Lcom/android/launcher3/util/a;->tN:I

    iget v2, p1, Lcom/android/launcher3/util/a;->spanX:I

    add-int/2addr v0, v2

    if-ge p2, v0, :cond_7

    .line 1603
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e;->uu:[I

    aget v0, v0, p2

    iget v2, p1, Lcom/android/launcher3/util/a;->tO:I

    if-ne v0, v2, :cond_4

    return v1

    :cond_4
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 1588
    :cond_5
    iget p2, p1, Lcom/android/launcher3/util/a;->tO:I

    :goto_3
    iget v0, p1, Lcom/android/launcher3/util/a;->tO:I

    iget v2, p1, Lcom/android/launcher3/util/a;->spanY:I

    add-int/2addr v0, v2

    if-ge p2, v0, :cond_7

    .line 1589
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e;->us:[I

    aget v0, v0, p2

    iget v2, p1, Lcom/android/launcher3/util/a;->tN:I

    if-ne v0, v2, :cond_6

    return v1

    :cond_6
    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    :cond_7
    :goto_4
    const/4 p1, 0x0

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public addView(Landroid/view/View;)V
    .locals 1

    .line 1635
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e;->un:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1636
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout$e;->hM()V

    return-void
.end method

.method hM()V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1518
    :goto_0
    iget-object v2, p0, Lcom/android/launcher3/CellLayout$e;->tz:Lcom/android/launcher3/CellLayout;

    invoke-static {v2}, Lcom/android/launcher3/CellLayout;->b(Lcom/android/launcher3/CellLayout;)I

    move-result v2

    const/4 v3, -0x1

    if-ge v1, v2, :cond_0

    .line 1519
    iget-object v2, p0, Lcom/android/launcher3/CellLayout$e;->ut:[I

    aput v3, v2, v1

    .line 1520
    iget-object v2, p0, Lcom/android/launcher3/CellLayout$e;->uu:[I

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1522
    :cond_0
    :goto_1
    iget-object v1, p0, Lcom/android/launcher3/CellLayout$e;->tz:Lcom/android/launcher3/CellLayout;

    invoke-static {v1}, Lcom/android/launcher3/CellLayout;->a(Lcom/android/launcher3/CellLayout;)I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1523
    iget-object v1, p0, Lcom/android/launcher3/CellLayout$e;->ur:[I

    aput v3, v1, v0

    .line 1524
    iget-object v1, p0, Lcom/android/launcher3/CellLayout$e;->us:[I

    aput v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    const/16 v0, 0xf

    .line 1526
    iput v0, p0, Lcom/android/launcher3/CellLayout$e;->uv:I

    const/4 v0, 0x1

    .line 1527
    iput-boolean v0, p0, Lcom/android/launcher3/CellLayout$e;->uw:Z

    return-void
.end method

.method public hN()Landroid/graphics/Rect;
    .locals 3

    .line 1640
    iget-boolean v0, p0, Lcom/android/launcher3/CellLayout$e;->uw:Z

    if-eqz v0, :cond_0

    .line 1641
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e;->uo:Lcom/android/launcher3/CellLayout$c;

    iget-object v1, p0, Lcom/android/launcher3/CellLayout$e;->un:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/launcher3/CellLayout$e;->uq:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/CellLayout$c;->a(Ljava/util/ArrayList;Landroid/graphics/Rect;)V

    .line 1643
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e;->uq:Landroid/graphics/Rect;

    return-object v0
.end method

.method m(II)V
    .locals 3

    .line 1613
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$e;->un:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 1614
    iget-object v2, p0, Lcom/android/launcher3/CellLayout$e;->uo:Lcom/android/launcher3/CellLayout$c;

    iget-object v2, v2, Lcom/android/launcher3/CellLayout$c;->tI:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/util/a;

    const/4 v2, 0x4

    if-eq p1, v2, :cond_0

    packed-switch p1, :pswitch_data_0

    .line 1627
    iget v2, v1, Lcom/android/launcher3/util/a;->tO:I

    add-int/2addr v2, p2

    iput v2, v1, Lcom/android/launcher3/util/a;->tO:I

    goto :goto_0

    .line 1623
    :pswitch_0
    iget v2, v1, Lcom/android/launcher3/util/a;->tO:I

    sub-int/2addr v2, p2

    iput v2, v1, Lcom/android/launcher3/util/a;->tO:I

    goto :goto_0

    .line 1617
    :pswitch_1
    iget v2, v1, Lcom/android/launcher3/util/a;->tN:I

    sub-int/2addr v2, p2

    iput v2, v1, Lcom/android/launcher3/util/a;->tN:I

    goto :goto_0

    .line 1620
    :cond_0
    iget v2, v1, Lcom/android/launcher3/util/a;->tN:I

    add-int/2addr v2, p2

    iput v2, v1, Lcom/android/launcher3/util/a;->tN:I

    goto :goto_0

    .line 1631
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout$e;->hM()V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
