.class public Lcom/google/android/flexbox/FlexboxLayout;
.super Landroid/view/ViewGroup;
.source "FlexboxLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/flexbox/FlexboxLayout$d;,
        Lcom/google/android/flexbox/FlexboxLayout$g;,
        Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;,
        Lcom/google/android/flexbox/FlexboxLayout$a;,
        Lcom/google/android/flexbox/FlexboxLayout$b;,
        Lcom/google/android/flexbox/FlexboxLayout$f;,
        Lcom/google/android/flexbox/FlexboxLayout$e;,
        Lcom/google/android/flexbox/FlexboxLayout$c;
    }
.end annotation


# static fields
.field public static final aTB:I = 0x0

.field public static final aTC:I = 0x1

.field public static final aTD:I = 0x2

.field public static final aTE:I = 0x3

.field public static final aTF:I = 0x4

.field public static final aTG:I = 0x5

.field public static final aTg:I = 0x0

.field public static final aTh:I = 0x1

.field public static final aTi:I = 0x2

.field public static final aTj:I = 0x3

.field public static final aTl:I = 0x0

.field public static final aTm:I = 0x1

.field public static final aTn:I = 0x2

.field public static final aTp:I = 0x0

.field public static final aTq:I = 0x1

.field public static final aTr:I = 0x2

.field public static final aTs:I = 0x3

.field public static final aTt:I = 0x4

.field public static final aTv:I = 0x0

.field public static final aTw:I = 0x1

.field public static final aTx:I = 0x2

.field public static final aTy:I = 0x3

.field public static final aTz:I = 0x4


# instance fields
.field private aTA:I

.field private aTH:I

.field private aTI:[I

.field private aTJ:Landroid/util/SparseIntArray;

.field private aTK:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/flexbox/FlexboxLayout$d;",
            ">;"
        }
    .end annotation
.end field

.field private aTL:[Z

.field private aTk:I

.field private aTo:I

.field private aTu:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 236
    invoke-direct {p0, p1, v0}, Lcom/google/android/flexbox/FlexboxLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 240
    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/flexbox/FlexboxLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 244
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 226
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    .line 246
    sget-object v0, Lcom/google/android/flexbox/b$l;->FlexboxLayout:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 248
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_flexDirection:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    .line 249
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_flexWrap:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    .line 250
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_justifyContent:I

    .line 251
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTu:I

    .line 252
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_alignItems:I

    const/4 p3, 0x4

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    .line 253
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_alignContent:I

    const/4 p3, 0x5

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTH:I

    .line 254
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private Hb()[I
    .locals 2

    .line 361
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getChildCount()I

    move-result v0

    .line 362
    invoke-direct {p0, v0}, Lcom/google/android/flexbox/FlexboxLayout;->eD(I)Ljava/util/List;

    move-result-object v1

    .line 363
    invoke-direct {p0, v0, v1}, Lcom/google/android/flexbox/FlexboxLayout;->c(ILjava/util/List;)[I

    move-result-object v0

    return-object v0
.end method

.method private Hc()Z
    .locals 6

    .line 403
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getChildCount()I

    move-result v0

    .line 404
    iget-object v1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTJ:Landroid/util/SparseIntArray;

    if-nez v1, :cond_0

    .line 405
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1, v0}, Landroid/util/SparseIntArray;-><init>(I)V

    iput-object v1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTJ:Landroid/util/SparseIntArray;

    .line 407
    :cond_0
    iget-object v1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTJ:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v0, :cond_1

    return v2

    :cond_1
    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_4

    .line 411
    invoke-virtual {p0, v3}, Lcom/google/android/flexbox/FlexboxLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_2

    goto :goto_1

    .line 415
    :cond_2
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    .line 416
    iget v4, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->order:I

    iget-object v5, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTJ:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v3}, Landroid/util/SparseIntArray;->get(I)I

    move-result v5

    if-eq v4, v5, :cond_3

    return v2

    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return v1
.end method

.method private a(Lcom/google/android/flexbox/FlexboxLayout$d;IIII)I
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 798
    iget v4, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTO:F

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-lez v4, :cond_11

    iget v4, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    if-ge v3, v4, :cond_0

    goto/16 :goto_8

    .line 802
    :cond_0
    iget v4, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    .line 804
    iget v6, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int v6, v3, v6

    int-to-float v6, v6

    iget v7, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTO:F

    div-float/2addr v6, v7

    move/from16 v7, p4

    .line 805
    iput v7, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    const/4 v8, 0x0

    move/from16 v9, p5

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 807
    :goto_0
    iget v12, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    if-ge v8, v12, :cond_f

    .line 808
    invoke-virtual {v0, v9}, Lcom/google/android/flexbox/FlexboxLayout;->eC(I)Landroid/view/View;

    move-result-object v12

    if-nez v12, :cond_1

    goto/16 :goto_7

    .line 811
    :cond_1
    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v13

    const/16 v14, 0x8

    if-ne v13, v14, :cond_2

    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_7

    .line 815
    :cond_2
    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    check-cast v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    const/4 v5, 0x1

    if-eqz v2, :cond_9

    if-ne v2, v5, :cond_3

    goto/16 :goto_3

    .line 854
    :cond_3
    iget-object v14, v0, Lcom/google/android/flexbox/FlexboxLayout;->aTL:[Z

    aget-boolean v14, v14, v9

    if-nez v14, :cond_8

    .line 855
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v14

    int-to-float v14, v14

    iget v15, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUc:F

    mul-float v15, v15, v6

    add-float/2addr v14, v15

    .line 856
    iget v15, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    sub-int/2addr v15, v5

    if-ne v8, v15, :cond_4

    add-float/2addr v14, v11

    const/4 v11, 0x0

    .line 860
    :cond_4
    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v15

    .line 861
    iget v5, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxHeight:I

    if-le v15, v5, :cond_5

    .line 869
    iget v15, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxHeight:I

    .line 870
    iget-object v5, v0, Lcom/google/android/flexbox/FlexboxLayout;->aTL:[Z

    const/4 v10, 0x1

    aput-boolean v10, v5, v9

    .line 871
    iget v5, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTO:F

    iget v10, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUc:F

    sub-float/2addr v5, v10

    iput v5, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTO:F

    const/4 v10, 0x1

    goto :goto_2

    :cond_5
    int-to-float v5, v15

    sub-float/2addr v14, v5

    add-float/2addr v11, v14

    float-to-double v2, v11

    cmpl-double v5, v2, v16

    if-lez v5, :cond_6

    add-int/lit8 v15, v15, 0x1

    .line 876
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double v2, v2, v16

    double-to-float v2, v2

    :goto_1
    move v11, v2

    goto :goto_2

    :cond_6
    const-wide/high16 v18, -0x4010000000000000L    # -1.0

    cmpg-double v5, v2, v18

    if-gez v5, :cond_7

    add-int/lit8 v15, v15, -0x1

    .line 879
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    add-double v2, v2, v16

    double-to-float v2, v2

    goto :goto_1

    .line 882
    :cond_7
    :goto_2
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 884
    invoke-static {v15, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 882
    invoke-virtual {v12, v2, v3}, Landroid/view/View;->measure(II)V

    .line 886
    :cond_8
    iget v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    iget v5, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr v3, v5

    iget v5, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v3, v5

    add-int/2addr v2, v3

    iput v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    goto/16 :goto_6

    .line 819
    :cond_9
    :goto_3
    iget-object v2, v0, Lcom/google/android/flexbox/FlexboxLayout;->aTL:[Z

    aget-boolean v2, v2, v9

    if-nez v2, :cond_e

    .line 820
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    iget v3, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUc:F

    mul-float v3, v3, v6

    add-float/2addr v2, v3

    .line 821
    iget v3, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    const/4 v5, 0x1

    sub-int/2addr v3, v5

    if-ne v8, v3, :cond_a

    add-float/2addr v2, v11

    const/4 v11, 0x0

    .line 825
    :cond_a
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 826
    iget v14, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxWidth:I

    if-le v3, v14, :cond_b

    .line 833
    iget v3, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxWidth:I

    .line 834
    iget-object v2, v0, Lcom/google/android/flexbox/FlexboxLayout;->aTL:[Z

    aput-boolean v5, v2, v9

    .line 835
    iget v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTO:F

    iget v10, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUc:F

    sub-float/2addr v2, v10

    iput v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTO:F

    const/high16 v2, 0x40000000    # 2.0f

    const/4 v10, 0x1

    goto :goto_5

    :cond_b
    int-to-float v5, v3

    sub-float/2addr v2, v5

    add-float/2addr v11, v2

    float-to-double v14, v11

    cmpl-double v2, v14, v16

    if-lez v2, :cond_d

    add-int/lit8 v3, v3, 0x1

    .line 840
    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    sub-double v14, v14, v16

    double-to-float v2, v14

    :goto_4
    move v11, v2

    :cond_c
    const/high16 v2, 0x40000000    # 2.0f

    goto :goto_5

    :cond_d
    const-wide/high16 v18, -0x4010000000000000L    # -1.0

    cmpg-double v2, v14, v18

    if-gez v2, :cond_c

    add-int/lit8 v3, v3, -0x1

    .line 843
    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    add-double v14, v14, v16

    double-to-float v2, v14

    goto :goto_4

    .line 846
    :goto_5
    invoke-static {v3, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 848
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    invoke-static {v5, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 846
    invoke-virtual {v12, v3, v2}, Landroid/view/View;->measure(II)V

    .line 851
    :cond_e
    iget v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    iget v5, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr v3, v5

    iget v5, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    add-int/2addr v3, v5

    add-int/2addr v2, v3

    iput v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    :goto_6
    add-int/lit8 v9, v9, 0x1

    :goto_7
    add-int/lit8 v8, v8, 0x1

    move/from16 v2, p2

    move/from16 v3, p3

    const/4 v5, 0x0

    goto/16 :goto_0

    :cond_f
    if-eqz v10, :cond_10

    .line 891
    iget v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    if-eq v4, v2, :cond_10

    .line 894
    invoke-direct/range {p0 .. p5}, Lcom/google/android/flexbox/FlexboxLayout;->a(Lcom/google/android/flexbox/FlexboxLayout$d;IIII)I

    :cond_10
    return v9

    .line 799
    :cond_11
    :goto_8
    iget v1, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    add-int v1, p5, v1

    return v1
.end method

.method private a(IILcom/google/android/flexbox/FlexboxLayout$d;)V
    .locals 0

    add-int/lit8 p2, p2, -0x1

    if-ne p1, p2, :cond_0

    .line 719
    iget p1, p3, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    if-eqz p1, :cond_0

    .line 721
    iget-object p1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private a(Landroid/view/View;Lcom/google/android/flexbox/FlexboxLayout$d;IIIIII)V
    .locals 3

    .line 1576
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    .line 1577
    iget v1, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 1580
    iget p4, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    .line 1582
    :cond_0
    iget v1, p2, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    const/4 v2, 0x2

    packed-switch p4, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    if-eq p3, v2, :cond_1

    .line 1594
    iget p2, p2, Lcom/google/android/flexbox/FlexboxLayout$d;->aTQ:I

    invoke-virtual {p1}, Landroid/view/View;->getBaseline()I

    move-result p3

    sub-int/2addr p2, p3

    .line 1595
    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    add-int/2addr p6, p2

    add-int/2addr p8, p2

    .line 1596
    invoke-virtual {p1, p5, p6, p7, p8}, Landroid/view/View;->layout(IIII)V

    goto/16 :goto_0

    .line 1598
    :cond_1
    iget p2, p2, Lcom/google/android/flexbox/FlexboxLayout$d;->aTQ:I

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    sub-int/2addr p2, p3

    .line 1599
    invoke-virtual {p1}, Landroid/view/View;->getBaseline()I

    move-result p3

    add-int/2addr p2, p3

    .line 1600
    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    sub-int/2addr p6, p2

    sub-int/2addr p8, p2

    .line 1601
    invoke-virtual {p1, p5, p6, p7, p8}, Landroid/view/View;->layout(IIII)V

    goto/16 :goto_0

    .line 1617
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    sub-int/2addr v1, p2

    div-int/2addr v1, v2

    if-eq p3, v2, :cond_2

    add-int/2addr p6, v1

    .line 1619
    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr p2, p6

    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr p2, p3

    .line 1620
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    add-int/2addr p6, p3

    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr p6, p3

    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr p6, p3

    .line 1619
    invoke-virtual {p1, p5, p2, p7, p6}, Landroid/view/View;->layout(IIII)V

    goto :goto_0

    :cond_2
    sub-int/2addr p6, v1

    .line 1623
    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr p2, p6

    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr p2, p3

    .line 1624
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    add-int/2addr p6, p3

    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr p6, p3

    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr p6, p3

    .line 1623
    invoke-virtual {p1, p5, p2, p7, p6}, Landroid/view/View;->layout(IIII)V

    goto :goto_0

    :pswitch_2
    if-eq p3, v2, :cond_3

    add-int/2addr p6, v1

    .line 1607
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    sub-int p2, p6, p2

    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr p2, p3

    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr p6, p3

    .line 1606
    invoke-virtual {p1, p5, p2, p7, p6}, Landroid/view/View;->layout(IIII)V

    goto :goto_0

    :cond_3
    sub-int/2addr p6, v1

    .line 1612
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    add-int/2addr p6, p2

    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr p6, p2

    sub-int/2addr p8, v1

    .line 1613
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    add-int/2addr p8, p2

    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr p8, p2

    .line 1612
    invoke-virtual {p1, p5, p6, p7, p8}, Landroid/view/View;->layout(IIII)V

    goto :goto_0

    :pswitch_3
    if-eq p3, v2, :cond_4

    .line 1587
    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr p6, p2

    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr p8, p2

    invoke-virtual {p1, p5, p6, p7, p8}, Landroid/view/View;->layout(IIII)V

    goto :goto_0

    .line 1589
    :cond_4
    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr p6, p2

    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr p8, p2

    invoke-virtual {p1, p5, p6, p7, p8}, Landroid/view/View;->layout(IIII)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method private a(Landroid/view/View;Lcom/google/android/flexbox/FlexboxLayout$d;ZIIIII)V
    .locals 3

    .line 1777
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    .line 1778
    iget v1, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 1781
    iget p4, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    .line 1783
    :cond_0
    iget p2, p2, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    packed-switch p4, :pswitch_data_0

    goto/16 :goto_0

    .line 1808
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p4

    sub-int/2addr p2, p4

    div-int/lit8 p2, p2, 0x2

    if-nez p3, :cond_1

    add-int/2addr p5, p2

    .line 1810
    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr p5, p3

    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    sub-int/2addr p5, p3

    add-int/2addr p7, p2

    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr p7, p2

    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    sub-int/2addr p7, p2

    invoke-virtual {p1, p5, p6, p7, p8}, Landroid/view/View;->layout(IIII)V

    goto :goto_0

    :cond_1
    sub-int/2addr p5, p2

    .line 1814
    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr p5, p3

    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    sub-int/2addr p5, p3

    sub-int/2addr p7, p2

    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr p7, p2

    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    sub-int/2addr p7, p2

    invoke-virtual {p1, p5, p6, p7, p8}, Landroid/view/View;->layout(IIII)V

    goto :goto_0

    :pswitch_1
    if-nez p3, :cond_2

    add-int/2addr p5, p2

    .line 1796
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    sub-int/2addr p5, p3

    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    sub-int/2addr p5, p3

    add-int/2addr p7, p2

    .line 1797
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    sub-int/2addr p7, p2

    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    sub-int/2addr p7, p2

    .line 1796
    invoke-virtual {p1, p5, p6, p7, p8}, Landroid/view/View;->layout(IIII)V

    goto :goto_0

    :cond_2
    sub-int/2addr p5, p2

    .line 1802
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    add-int/2addr p5, p3

    iget p3, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr p5, p3

    sub-int/2addr p7, p2

    .line 1803
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    add-int/2addr p7, p2

    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr p7, p2

    .line 1802
    invoke-virtual {p1, p5, p6, p7, p8}, Landroid/view/View;->layout(IIII)V

    goto :goto_0

    :pswitch_2
    if-nez p3, :cond_3

    .line 1789
    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr p5, p2

    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr p7, p2

    invoke-virtual {p1, p5, p6, p7, p8}, Landroid/view/View;->layout(IIII)V

    goto :goto_0

    .line 1791
    :cond_3
    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    sub-int/2addr p5, p2

    iget p2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    sub-int/2addr p7, p2

    invoke-virtual {p1, p5, p6, p7, p8}, Landroid/view/View;->layout(IIII)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method private a(ZZIIII)V
    .locals 25

    move-object/from16 v9, p0

    .line 1655
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingTop()I

    move-result v10

    .line 1656
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingBottom()I

    move-result v11

    .line 1658
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingRight()I

    move-result v0

    .line 1659
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingLeft()I

    move-result v1

    sub-int v2, p5, p3

    sub-int v12, p6, p4

    sub-int/2addr v2, v0

    .line 1674
    iget-object v0, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    move v15, v1

    move/from16 v16, v2

    const/4 v0, 0x0

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/google/android/flexbox/FlexboxLayout$d;

    .line 1676
    iget v1, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTu:I

    const/4 v2, 0x0

    const/high16 v3, 0x40000000    # 2.0f

    packed-switch v1, :pswitch_data_0

    .line 1704
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid justifyContent is set: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTu:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1690
    :pswitch_0
    iget v1, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    if-eqz v1, :cond_0

    .line 1691
    iget v1, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int v1, v12, v1

    int-to-float v1, v1

    iget v4, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    int-to-float v4, v4

    div-float/2addr v1, v4

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_1
    int-to-float v4, v10

    div-float v3, v1, v3

    add-float/2addr v4, v3

    sub-int v5, v12, v11

    int-to-float v5, v5

    sub-float/2addr v5, v3

    goto :goto_4

    :pswitch_1
    int-to-float v4, v10

    .line 1699
    iget v1, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    const/4 v3, 0x1

    if-eq v1, v3, :cond_1

    iget v1, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    goto :goto_2

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    .line 1700
    :goto_2
    iget v3, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int v3, v12, v3

    int-to-float v3, v3

    div-float v1, v3, v1

    sub-int v3, v12, v11

    int-to-float v5, v3

    goto :goto_4

    :pswitch_2
    int-to-float v1, v10

    .line 1686
    iget v4, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int v4, v12, v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    add-float/2addr v4, v1

    sub-int v1, v12, v11

    int-to-float v1, v1

    .line 1687
    iget v5, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int v5, v12, v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    sub-float v5, v1, v5

    goto :goto_3

    .line 1682
    :pswitch_3
    iget v1, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int v1, v12, v1

    add-int/2addr v1, v11

    int-to-float v4, v1

    .line 1683
    iget v1, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int/2addr v1, v10

    int-to-float v5, v1

    goto :goto_3

    :pswitch_4
    int-to-float v4, v10

    sub-int v1, v12, v11

    int-to-float v5, v1

    :goto_3
    const/4 v1, 0x0

    .line 1707
    :goto_4
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v17

    move v6, v0

    const/4 v7, 0x0

    .line 1709
    :goto_5
    iget v0, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    if-ge v7, v0, :cond_7

    .line 1710
    invoke-virtual {v9, v6}, Lcom/google/android/flexbox/FlexboxLayout;->eC(I)Landroid/view/View;

    move-result-object v18

    if-nez v18, :cond_2

    :goto_6
    move/from16 v22, v7

    move-object/from16 v24, v8

    goto/16 :goto_8

    .line 1713
    :cond_2
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_3

    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 1717
    :cond_3
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    .line 1718
    iget v0, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    int-to-float v0, v0

    add-float v19, v4, v0

    .line 1719
    iget v0, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    int-to-float v0, v0

    sub-float v20, v5, v0

    if-eqz p1, :cond_5

    if-eqz p2, :cond_4

    const/4 v4, 0x1

    .line 1722
    iget v5, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    .line 1723
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    sub-int v21, v16, v0

    .line 1724
    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    sub-int v22, v0, v1

    .line 1725
    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v23

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object v2, v8

    move-object v14, v3

    move v3, v4

    move v4, v5

    move/from16 v5, v21

    move/from16 v21, v6

    move/from16 v6, v22

    move/from16 v22, v7

    move/from16 v7, v16

    move-object/from16 v24, v8

    move/from16 v8, v23

    .line 1722
    invoke-direct/range {v0 .. v8}, Lcom/google/android/flexbox/FlexboxLayout;->a(Landroid/view/View;Lcom/google/android/flexbox/FlexboxLayout$d;ZIIIII)V

    goto/16 :goto_7

    :cond_4
    move-object v14, v3

    move/from16 v21, v6

    move/from16 v22, v7

    move-object/from16 v24, v8

    const/4 v3, 0x1

    .line 1727
    iget v4, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    .line 1728
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    sub-int v5, v16, v0

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 1729
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    add-int v8, v0, v1

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v24

    move/from16 v7, v16

    .line 1727
    invoke-direct/range {v0 .. v8}, Lcom/google/android/flexbox/FlexboxLayout;->a(Landroid/view/View;Lcom/google/android/flexbox/FlexboxLayout$d;ZIIIII)V

    goto :goto_7

    :cond_5
    move-object v14, v3

    move/from16 v21, v6

    move/from16 v22, v7

    move-object/from16 v24, v8

    if-eqz p2, :cond_6

    const/4 v3, 0x0

    .line 1733
    iget v4, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    .line 1734
    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    sub-int v6, v0, v1

    .line 1735
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    add-int v7, v15, v0

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v8

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v24

    move v5, v15

    .line 1733
    invoke-direct/range {v0 .. v8}, Lcom/google/android/flexbox/FlexboxLayout;->a(Landroid/view/View;Lcom/google/android/flexbox/FlexboxLayout$d;ZIIIII)V

    goto :goto_7

    :cond_6
    const/4 v3, 0x0

    .line 1737
    iget v4, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    .line 1738
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 1739
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    add-int v7, v15, v0

    .line 1740
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    add-int v8, v0, v1

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v24

    move v5, v15

    .line 1737
    invoke-direct/range {v0 .. v8}, Lcom/google/android/flexbox/FlexboxLayout;->a(Landroid/view/View;Lcom/google/android/flexbox/FlexboxLayout$d;ZIIIII)V

    .line 1743
    :goto_7
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    add-float v0, v0, v17

    iget v1, v14, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    add-float v19, v19, v0

    .line 1744
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    add-float v0, v0, v17

    iget v1, v14, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    sub-float v20, v20, v0

    add-int/lit8 v6, v21, 0x1

    move/from16 v4, v19

    move/from16 v5, v20

    :goto_8
    add-int/lit8 v7, v22, 0x1

    move-object/from16 v8, v24

    goto/16 :goto_5

    :cond_7
    move/from16 v21, v6

    move-object v1, v8

    .line 1747
    iget v0, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    add-int/2addr v15, v0

    .line 1748
    iget v0, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    sub-int v16, v16, v0

    move/from16 v0, v21

    goto/16 :goto_0

    :cond_8
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a(IIIIILcom/google/android/flexbox/FlexboxLayout$LayoutParams;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1371
    :cond_0
    iget-boolean p1, p6, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUg:Z

    const/4 p6, 0x1

    if-eqz p1, :cond_1

    return p6

    :cond_1
    const/high16 p1, 0x40000000    # 2.0f

    if-eq p2, p1, :cond_2

    const/high16 p1, -0x80000000

    if-ne p2, p1, :cond_3

    :cond_2
    add-int/2addr p4, p5

    if-ge p3, p4, :cond_3

    goto :goto_0

    :cond_3
    const/4 p6, 0x0

    :goto_0
    return p6
.end method

.method private a(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)[I
    .locals 4

    .line 327
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getChildCount()I

    move-result v0

    .line 328
    invoke-direct {p0, v0}, Lcom/google/android/flexbox/FlexboxLayout;->eD(I)Ljava/util/List;

    move-result-object v1

    .line 329
    new-instance v2, Lcom/google/android/flexbox/FlexboxLayout$g;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/google/android/flexbox/FlexboxLayout$g;-><init>(Lcom/google/android/flexbox/FlexboxLayout$1;)V

    const/4 v3, 0x1

    if-eqz p1, :cond_0

    .line 330
    instance-of p1, p3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    if-eqz p1, :cond_0

    .line 332
    check-cast p3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    iget p1, p3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->order:I

    iput p1, v2, Lcom/google/android/flexbox/FlexboxLayout$g;->order:I

    goto :goto_0

    .line 334
    :cond_0
    iput v3, v2, Lcom/google/android/flexbox/FlexboxLayout$g;->order:I

    :goto_0
    const/4 p1, -0x1

    if-eq p2, p1, :cond_3

    if-ne p2, v0, :cond_1

    goto :goto_2

    .line 339
    :cond_1
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getChildCount()I

    move-result p1

    if-ge p2, p1, :cond_2

    .line 340
    iput p2, v2, Lcom/google/android/flexbox/FlexboxLayout$g;->index:I

    :goto_1
    if-ge p2, v0, :cond_4

    .line 342
    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/flexbox/FlexboxLayout$g;

    iget p3, p1, Lcom/google/android/flexbox/FlexboxLayout$g;->index:I

    add-int/2addr p3, v3

    iput p3, p1, Lcom/google/android/flexbox/FlexboxLayout$g;->index:I

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 347
    :cond_2
    iput v0, v2, Lcom/google/android/flexbox/FlexboxLayout$g;->index:I

    goto :goto_3

    .line 338
    :cond_3
    :goto_2
    iput v0, v2, Lcom/google/android/flexbox/FlexboxLayout$g;->index:I

    .line 349
    :cond_4
    :goto_3
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/2addr v0, v3

    .line 351
    invoke-direct {p0, v0, v1}, Lcom/google/android/flexbox/FlexboxLayout;->c(ILjava/util/List;)[I

    move-result-object p1

    return-object p1
.end method

.method private aA(II)V
    .locals 9

    const/4 v0, 0x4

    if-ne p2, v0, :cond_2

    .line 1180
    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/flexbox/FlexboxLayout$d;

    move v4, v2

    const/4 v2, 0x0

    .line 1181
    :goto_1
    iget v5, v3, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    if-ge v2, v5, :cond_1

    .line 1182
    invoke-virtual {p0, v4}, Lcom/google/android/flexbox/FlexboxLayout;->eC(I)Landroid/view/View;

    move-result-object v5

    .line 1183
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    .line 1184
    iget v7, v6, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    const/4 v8, -0x1

    if-eq v7, v8, :cond_0

    iget v6, v6, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    if-eq v6, v0, :cond_0

    goto :goto_2

    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 1198
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid flex direction: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1195
    :pswitch_0
    iget v6, v3, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    invoke-direct {p0, v5, v6}, Lcom/google/android/flexbox/FlexboxLayout;->j(Landroid/view/View;I)V

    goto :goto_2

    .line 1191
    :pswitch_1
    iget v6, v3, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    invoke-direct {p0, v5, v6}, Lcom/google/android/flexbox/FlexboxLayout;->i(Landroid/view/View;I)V

    :goto_2
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    move v2, v4

    goto :goto_0

    .line 1204
    :cond_2
    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/flexbox/FlexboxLayout$d;

    .line 1205
    iget-object v1, v0, Lcom/google/android/flexbox/FlexboxLayout$d;->aTR:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 1206
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/google/android/flexbox/FlexboxLayout;->eC(I)Landroid/view/View;

    move-result-object v2

    packed-switch p1, :pswitch_data_1

    .line 1217
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid flex direction: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1214
    :pswitch_2
    iget v3, v0, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    invoke-direct {p0, v2, v3}, Lcom/google/android/flexbox/FlexboxLayout;->j(Landroid/view/View;I)V

    goto :goto_3

    .line 1210
    :pswitch_3
    iget v3, v0, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    invoke-direct {p0, v2, v3}, Lcom/google/android/flexbox/FlexboxLayout;->i(Landroid/view/View;I)V

    goto :goto_3

    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method private ab(Landroid/view/View;)V
    .locals 6

    .line 693
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    .line 694
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    .line 695
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    .line 697
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    iget v4, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minWidth:I

    const/4 v5, 0x1

    if-ge v3, v4, :cond_0

    .line 699
    iget v1, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minWidth:I

    :goto_0
    const/4 v3, 0x1

    goto :goto_1

    .line 700
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    iget v4, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxWidth:I

    if-le v3, v4, :cond_1

    .line 702
    iget v1, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxWidth:I

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 705
    :goto_1
    iget v4, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minHeight:I

    if-ge v2, v4, :cond_2

    .line 707
    iget v2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minHeight:I

    goto :goto_2

    .line 708
    :cond_2
    iget v4, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxHeight:I

    if-le v2, v4, :cond_3

    .line 710
    iget v2, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxHeight:I

    goto :goto_2

    :cond_3
    move v5, v3

    :goto_2
    if-eqz v5, :cond_4

    const/high16 v0, 0x40000000    # 2.0f

    .line 713
    invoke-static {v1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 714
    invoke-static {v2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 713
    invoke-virtual {p1, v1, v0}, Landroid/view/View;->measure(II)V

    :cond_4
    return-void
.end method

.method private b(Lcom/google/android/flexbox/FlexboxLayout$d;IIII)I
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 918
    iget v4, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    .line 919
    iget v5, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTP:F

    const/4 v6, 0x0

    cmpg-float v5, v5, v6

    if-lez v5, :cond_11

    iget v5, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    if-le v3, v5, :cond_0

    goto/16 :goto_7

    .line 924
    :cond_0
    iget v5, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int/2addr v5, v3

    int-to-float v5, v5

    iget v7, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTP:F

    div-float/2addr v5, v7

    move/from16 v7, p4

    .line 926
    iput v7, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    const/4 v8, 0x0

    move/from16 v9, p5

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 927
    :goto_0
    iget v12, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    if-ge v8, v12, :cond_f

    .line 928
    invoke-virtual {v0, v9}, Lcom/google/android/flexbox/FlexboxLayout;->eC(I)Landroid/view/View;

    move-result-object v12

    if-nez v12, :cond_1

    goto/16 :goto_6

    .line 931
    :cond_1
    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v13

    const/16 v14, 0x8

    if-ne v13, v14, :cond_2

    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_6

    .line 935
    :cond_2
    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    check-cast v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    const/high16 v18, 0x3f800000    # 1.0f

    const/4 v6, 0x1

    if-eqz v2, :cond_9

    if-ne v2, v6, :cond_3

    goto :goto_2

    .line 974
    :cond_3
    iget-object v14, v0, Lcom/google/android/flexbox/FlexboxLayout;->aTL:[Z

    aget-boolean v14, v14, v9

    if-nez v14, :cond_8

    .line 975
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v14

    int-to-float v14, v14

    iget v15, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUd:F

    mul-float v15, v15, v5

    sub-float/2addr v14, v15

    .line 977
    iget v15, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    sub-int/2addr v15, v6

    if-ne v8, v15, :cond_4

    add-float/2addr v14, v11

    const/4 v11, 0x0

    .line 981
    :cond_4
    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v15

    .line 982
    iget v6, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minHeight:I

    if-ge v15, v6, :cond_5

    .line 985
    iget v15, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minHeight:I

    .line 986
    iget-object v6, v0, Lcom/google/android/flexbox/FlexboxLayout;->aTL:[Z

    const/4 v10, 0x1

    aput-boolean v10, v6, v9

    .line 987
    iget v6, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTP:F

    iget v10, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUd:F

    sub-float/2addr v6, v10

    iput v6, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTP:F

    const/4 v10, 0x1

    goto :goto_1

    :cond_5
    int-to-float v6, v15

    sub-float/2addr v14, v6

    add-float/2addr v11, v14

    float-to-double v2, v11

    cmpl-double v6, v2, v16

    if-lez v6, :cond_6

    add-int/lit8 v15, v15, 0x1

    sub-float v11, v11, v18

    goto :goto_1

    :cond_6
    const-wide/high16 v16, -0x4010000000000000L    # -1.0

    cmpg-double v6, v2, v16

    if-gez v6, :cond_7

    add-int/lit8 v15, v15, -0x1

    add-float v11, v11, v18

    .line 998
    :cond_7
    :goto_1
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 1000
    invoke-static {v15, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 998
    invoke-virtual {v12, v2, v3}, Landroid/view/View;->measure(II)V

    .line 1002
    :cond_8
    iget v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    iget v6, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr v3, v6

    iget v6, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v3, v6

    add-int/2addr v2, v3

    iput v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    goto :goto_5

    .line 939
    :cond_9
    :goto_2
    iget-object v2, v0, Lcom/google/android/flexbox/FlexboxLayout;->aTL:[Z

    aget-boolean v2, v2, v9

    if-nez v2, :cond_e

    .line 940
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    iget v3, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUd:F

    mul-float v3, v3, v5

    sub-float/2addr v2, v3

    .line 942
    iget v3, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    const/4 v6, 0x1

    sub-int/2addr v3, v6

    if-ne v8, v3, :cond_a

    add-float/2addr v2, v11

    const/4 v11, 0x0

    .line 946
    :cond_a
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 947
    iget v14, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minWidth:I

    if-ge v3, v14, :cond_b

    .line 954
    iget v3, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minWidth:I

    .line 955
    iget-object v2, v0, Lcom/google/android/flexbox/FlexboxLayout;->aTL:[Z

    aput-boolean v6, v2, v9

    .line 956
    iget v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTP:F

    iget v10, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUd:F

    sub-float/2addr v2, v10

    iput v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTP:F

    const/high16 v2, 0x40000000    # 2.0f

    const/4 v10, 0x1

    goto :goto_4

    :cond_b
    int-to-float v6, v3

    sub-float/2addr v2, v6

    add-float/2addr v11, v2

    float-to-double v14, v11

    cmpl-double v2, v14, v16

    if-lez v2, :cond_d

    add-int/lit8 v3, v3, 0x1

    sub-float v11, v11, v18

    :cond_c
    :goto_3
    const/high16 v2, 0x40000000    # 2.0f

    goto :goto_4

    :cond_d
    const-wide/high16 v16, -0x4010000000000000L    # -1.0

    cmpg-double v2, v14, v16

    if-gez v2, :cond_c

    add-int/lit8 v3, v3, -0x1

    add-float v11, v11, v18

    goto :goto_3

    .line 967
    :goto_4
    invoke-static {v3, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 968
    invoke-virtual {v12}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    invoke-static {v6, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 967
    invoke-virtual {v12, v3, v2}, Landroid/view/View;->measure(II)V

    .line 971
    :cond_e
    iget v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    invoke-virtual {v12}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    iget v6, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr v3, v6

    iget v6, v13, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    add-int/2addr v3, v6

    add-int/2addr v2, v3

    iput v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    :goto_5
    add-int/lit8 v9, v9, 0x1

    :goto_6
    add-int/lit8 v8, v8, 0x1

    move/from16 v2, p2

    move/from16 v3, p3

    const/4 v6, 0x0

    goto/16 :goto_0

    :cond_f
    if-eqz v10, :cond_10

    .line 1007
    iget v2, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    if-eq v4, v2, :cond_10

    .line 1010
    invoke-direct/range {p0 .. p5}, Lcom/google/android/flexbox/FlexboxLayout;->b(Lcom/google/android/flexbox/FlexboxLayout$d;IIII)I

    :cond_10
    return v9

    .line 920
    :cond_11
    :goto_7
    iget v1, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    add-int v1, p5, v1

    return v1
.end method

.method private b(ZIIII)V
    .locals 25

    move-object/from16 v9, p0

    .line 1456
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingLeft()I

    move-result v10

    .line 1457
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingRight()I

    move-result v11

    sub-int v0, p5, p3

    sub-int v12, p4, p2

    .line 1467
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    .line 1468
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingTop()I

    move-result v1

    .line 1474
    iget-object v2, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    move v15, v0

    move/from16 v16, v1

    const/4 v0, 0x0

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/google/android/flexbox/FlexboxLayout$d;

    .line 1476
    iget v1, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTu:I

    const/4 v2, 0x0

    const/high16 v3, 0x40000000    # 2.0f

    packed-switch v1, :pswitch_data_0

    .line 1503
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid justifyContent is set: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTu:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1490
    :pswitch_0
    iget v1, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    if-eqz v1, :cond_0

    .line 1491
    iget v1, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int v1, v12, v1

    int-to-float v1, v1

    iget v4, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    int-to-float v4, v4

    div-float/2addr v1, v4

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_1
    int-to-float v4, v10

    div-float v3, v1, v3

    add-float/2addr v4, v3

    sub-int v5, v12, v11

    int-to-float v5, v5

    sub-float/2addr v5, v3

    goto :goto_4

    :pswitch_1
    int-to-float v4, v10

    .line 1498
    iget v1, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    const/4 v3, 0x1

    if-eq v1, v3, :cond_1

    iget v1, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    goto :goto_2

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    .line 1499
    :goto_2
    iget v3, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int v3, v12, v3

    int-to-float v3, v3

    div-float v1, v3, v1

    sub-int v3, v12, v11

    int-to-float v5, v3

    goto :goto_4

    :pswitch_2
    int-to-float v1, v10

    .line 1486
    iget v4, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int v4, v12, v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    add-float/2addr v4, v1

    sub-int v1, v12, v11

    int-to-float v1, v1

    .line 1487
    iget v5, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int v5, v12, v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    sub-float v5, v1, v5

    goto :goto_3

    .line 1482
    :pswitch_3
    iget v1, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int v1, v12, v1

    add-int/2addr v1, v11

    int-to-float v4, v1

    .line 1483
    iget v1, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    sub-int/2addr v1, v10

    int-to-float v5, v1

    goto :goto_3

    :pswitch_4
    int-to-float v4, v10

    sub-int v1, v12, v11

    int-to-float v5, v1

    :goto_3
    const/4 v1, 0x0

    .line 1506
    :goto_4
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v17

    move v6, v0

    const/4 v7, 0x0

    .line 1508
    :goto_5
    iget v0, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    if-ge v7, v0, :cond_7

    .line 1509
    invoke-virtual {v9, v6}, Lcom/google/android/flexbox/FlexboxLayout;->eC(I)Landroid/view/View;

    move-result-object v18

    if-nez v18, :cond_2

    :goto_6
    move/from16 v22, v7

    move-object/from16 v24, v8

    goto/16 :goto_8

    .line 1512
    :cond_2
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_3

    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 1516
    :cond_3
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    .line 1517
    iget v0, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    int-to-float v0, v0

    add-float v19, v4, v0

    .line 1518
    iget v0, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    int-to-float v0, v0

    sub-float v20, v5, v0

    .line 1519
    iget v0, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_5

    if-eqz p1, :cond_4

    .line 1521
    iget v4, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    iget v5, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    .line 1522
    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    sub-int v21, v0, v1

    .line 1523
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    sub-int v22, v15, v0

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v23

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object v2, v8

    move-object v14, v3

    move v3, v4

    move v4, v5

    move/from16 v5, v21

    move/from16 v21, v6

    move/from16 v6, v22

    move/from16 v22, v7

    move/from16 v7, v23

    move-object/from16 v24, v8

    move v8, v15

    .line 1521
    invoke-direct/range {v0 .. v8}, Lcom/google/android/flexbox/FlexboxLayout;->a(Landroid/view/View;Lcom/google/android/flexbox/FlexboxLayout$d;IIIIII)V

    goto/16 :goto_7

    :cond_4
    move-object v14, v3

    move/from16 v21, v6

    move/from16 v22, v7

    move-object/from16 v24, v8

    .line 1526
    iget v3, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    iget v4, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    .line 1527
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    sub-int v6, v15, v0

    .line 1528
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    add-int v7, v0, v1

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v24

    move v8, v15

    .line 1526
    invoke-direct/range {v0 .. v8}, Lcom/google/android/flexbox/FlexboxLayout;->a(Landroid/view/View;Lcom/google/android/flexbox/FlexboxLayout$d;IIIIII)V

    goto :goto_7

    :cond_5
    move-object v14, v3

    move/from16 v21, v6

    move/from16 v22, v7

    move-object/from16 v24, v8

    if-eqz p1, :cond_6

    .line 1533
    iget v3, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    iget v4, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    .line 1534
    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    sub-int v5, v0, v1

    .line 1535
    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    add-int v8, v16, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v24

    move/from16 v6, v16

    .line 1533
    invoke-direct/range {v0 .. v8}, Lcom/google/android/flexbox/FlexboxLayout;->a(Landroid/view/View;Lcom/google/android/flexbox/FlexboxLayout$d;IIIIII)V

    goto :goto_7

    .line 1537
    :cond_6
    iget v3, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    iget v4, v9, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    .line 1538
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 1539
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    add-int v7, v0, v1

    .line 1540
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    add-int v8, v16, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v24

    move/from16 v6, v16

    .line 1537
    invoke-direct/range {v0 .. v8}, Lcom/google/android/flexbox/FlexboxLayout;->a(Landroid/view/View;Lcom/google/android/flexbox/FlexboxLayout$d;IIIIII)V

    .line 1543
    :goto_7
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    add-float v0, v0, v17

    iget v1, v14, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    add-float v19, v19, v0

    .line 1544
    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    add-float v0, v0, v17

    iget v1, v14, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    sub-float v20, v20, v0

    add-int/lit8 v6, v21, 0x1

    move/from16 v4, v19

    move/from16 v5, v20

    :goto_8
    add-int/lit8 v7, v22, 0x1

    move-object/from16 v8, v24

    goto/16 :goto_5

    :cond_7
    move/from16 v21, v6

    move-object v1, v8

    .line 1547
    iget v0, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    add-int v16, v16, v0

    .line 1548
    iget v0, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    sub-int/2addr v15, v0

    move/from16 v0, v21

    goto/16 :goto_0

    :cond_8
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private c(ILjava/util/List;)[I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/google/android/flexbox/FlexboxLayout$g;",
            ">;)[I"
        }
    .end annotation

    .line 367
    invoke-static {p2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 368
    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTJ:Landroid/util/SparseIntArray;

    if-nez v0, :cond_0

    .line 369
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0, p1}, Landroid/util/SparseIntArray;-><init>(I)V

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTJ:Landroid/util/SparseIntArray;

    .line 371
    :cond_0
    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTJ:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    .line 372
    new-array p1, p1, [I

    const/4 v0, 0x0

    .line 374
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/flexbox/FlexboxLayout$g;

    .line 375
    iget v2, v1, Lcom/google/android/flexbox/FlexboxLayout$g;->index:I

    aput v2, p1, v0

    .line 376
    iget-object v2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTJ:Landroid/util/SparseIntArray;

    iget v1, v1, Lcom/google/android/flexbox/FlexboxLayout$g;->order:I

    invoke-virtual {v2, v0, v1}, Landroid/util/SparseIntArray;->append(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method private eD(I)Ljava/util/List;
    .locals 5
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/google/android/flexbox/FlexboxLayout$g;",
            ">;"
        }
    .end annotation

    .line 384
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    .line 386
    invoke-virtual {p0, v1}, Lcom/google/android/flexbox/FlexboxLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 387
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    .line 388
    new-instance v3, Lcom/google/android/flexbox/FlexboxLayout$g;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/google/android/flexbox/FlexboxLayout$g;-><init>(Lcom/google/android/flexbox/FlexboxLayout$1;)V

    .line 389
    iget v2, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->order:I

    iput v2, v3, Lcom/google/android/flexbox/FlexboxLayout$g;->order:I

    .line 390
    iput v1, v3, Lcom/google/android/flexbox/FlexboxLayout$g;->index:I

    .line 391
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private getLargestMainSize()I
    .locals 3

    .line 1385
    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/high16 v1, -0x80000000

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/flexbox/FlexboxLayout$d;

    .line 1386
    iget v2, v2, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_0

    :cond_0
    return v1
.end method

.method private getSumOfCrossSize()I
    .locals 3

    .line 1398
    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/flexbox/FlexboxLayout$d;

    .line 1399
    iget v2, v2, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    return v1
.end method

.method private i(Landroid/view/View;I)V
    .locals 2

    .line 1232
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    .line 1233
    iget v1, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    sub-int/2addr p2, v1

    iget v0, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr p2, v0

    const/4 v0, 0x0

    .line 1234
    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 1236
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 1237
    invoke-static {p2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 1235
    invoke-virtual {p1, v0, p2}, Landroid/view/View;->measure(II)V

    return-void
.end method

.method private j(Landroid/view/View;I)V
    .locals 2

    .line 1247
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    .line 1248
    iget v1, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    sub-int/2addr p2, v1

    iget v0, v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    sub-int/2addr p2, v0

    const/4 v0, 0x0

    .line 1249
    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    .line 1251
    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 1252
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-static {v1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 1250
    invoke-virtual {p1, p2, v0}, Landroid/view/View;->measure(II)V

    return-void
.end method

.method private k(IIII)V
    .locals 8

    packed-switch p1, :pswitch_data_0

    .line 1047
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Invalid flex direction: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1043
    :pswitch_0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    .line 1044
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    goto :goto_0

    .line 1038
    :pswitch_1
    invoke-static {p3}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    .line 1039
    invoke-static {p3}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    :goto_0
    const/high16 p3, 0x40000000    # 2.0f

    if-ne p1, p3, :cond_d

    .line 1050
    invoke-direct {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getSumOfCrossSize()I

    move-result p1

    add-int/2addr p1, p4

    .line 1051
    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p3, v1, :cond_0

    .line 1052
    iget-object p1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/flexbox/FlexboxLayout$d;

    sub-int/2addr p2, p4

    iput p2, p1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    goto/16 :goto_8

    .line 1054
    :cond_0
    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    const/4 p4, 0x2

    if-lt p3, p4, :cond_d

    if-ge p1, p2, :cond_d

    .line 1055
    iget p3, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTH:I

    const/high16 v2, -0x40800000    # -1.0f

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    packed-switch p3, :pswitch_data_1

    goto/16 :goto_8

    :pswitch_2
    sub-int/2addr p2, p1

    int-to-float p1, p2

    .line 1057
    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/4 p2, 0x0

    .line 1059
    :goto_1
    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge v0, p3, :cond_d

    .line 1060
    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/google/android/flexbox/FlexboxLayout$d;

    .line 1061
    iget p4, p3, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    int-to-float p4, p4

    add-float/2addr p4, p1

    .line 1062
    iget-object v4, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v1

    if-ne v0, v4, :cond_1

    add-float/2addr p4, p2

    const/4 p2, 0x0

    .line 1066
    :cond_1
    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-float v6, v4

    sub-float/2addr p4, v6

    add-float/2addr p2, p4

    cmpl-float p4, p2, v5

    if-lez p4, :cond_2

    add-int/lit8 v4, v4, 0x1

    sub-float/2addr p2, v5

    goto :goto_2

    :cond_2
    cmpg-float p4, p2, v2

    if-gez p4, :cond_3

    add-int/lit8 v4, v4, -0x1

    add-float/2addr p2, v5

    .line 1075
    :cond_3
    :goto_2
    iput v4, p3, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :pswitch_3
    sub-int/2addr p2, p1

    .line 1084
    iget-object p1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    mul-int/lit8 p1, p1, 0x2

    .line 1085
    div-int/2addr p2, p1

    .line 1086
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1087
    new-instance p3, Lcom/google/android/flexbox/FlexboxLayout$d;

    invoke-direct {p3, v4}, Lcom/google/android/flexbox/FlexboxLayout$d;-><init>(Lcom/google/android/flexbox/FlexboxLayout$1;)V

    .line 1088
    iput p2, p3, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    .line 1089
    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/google/android/flexbox/FlexboxLayout$d;

    .line 1090
    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1091
    invoke-interface {p1, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1092
    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1094
    :cond_4
    iput-object p1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    goto/16 :goto_8

    :pswitch_4
    sub-int/2addr p2, p1

    int-to-float p1, p2

    .line 1100
    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    sub-int/2addr p2, v1

    int-to-float p2, p2

    div-float/2addr p1, p2

    .line 1103
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const/4 p3, 0x0

    .line 1104
    :goto_4
    iget-object v6, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v0, v6, :cond_9

    .line 1105
    iget-object v6, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/flexbox/FlexboxLayout$d;

    .line 1106
    invoke-interface {p2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1108
    iget-object v6, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v1

    if-eq v0, v6, :cond_8

    .line 1109
    new-instance v6, Lcom/google/android/flexbox/FlexboxLayout$d;

    invoke-direct {v6, v4}, Lcom/google/android/flexbox/FlexboxLayout$d;-><init>(Lcom/google/android/flexbox/FlexboxLayout$1;)V

    .line 1110
    iget-object v7, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, p4

    if-ne v0, v7, :cond_5

    add-float/2addr p3, p1

    .line 1114
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    iput p3, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    const/4 p3, 0x0

    goto :goto_5

    .line 1117
    :cond_5
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    .line 1119
    :goto_5
    iget v7, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    int-to-float v7, v7

    sub-float v7, p1, v7

    add-float/2addr p3, v7

    cmpl-float v7, p3, v5

    if-lez v7, :cond_6

    .line 1122
    iget v7, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    add-int/2addr v7, v1

    iput v7, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    sub-float/2addr p3, v5

    goto :goto_6

    :cond_6
    cmpg-float v7, p3, v2

    if-gez v7, :cond_7

    .line 1125
    iget v7, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    sub-int/2addr v7, v1

    iput v7, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    add-float/2addr p3, v5

    .line 1128
    :cond_7
    :goto_6
    invoke-interface {p2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 1131
    :cond_9
    iput-object p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    goto :goto_8

    :pswitch_5
    sub-int/2addr p2, p1

    .line 1136
    div-int/2addr p2, p4

    .line 1137
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1138
    new-instance p3, Lcom/google/android/flexbox/FlexboxLayout$d;

    invoke-direct {p3, v4}, Lcom/google/android/flexbox/FlexboxLayout$d;-><init>(Lcom/google/android/flexbox/FlexboxLayout$1;)V

    .line 1139
    iput p2, p3, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    .line 1140
    :goto_7
    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge v0, p2, :cond_c

    if-nez v0, :cond_a

    .line 1142
    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1144
    :cond_a
    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/google/android/flexbox/FlexboxLayout$d;

    .line 1145
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1146
    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    sub-int/2addr p2, v1

    if-ne v0, p2, :cond_b

    .line 1147
    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 1150
    :cond_c
    iput-object p1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    goto :goto_8

    :pswitch_6
    sub-int/2addr p2, p1

    .line 1155
    new-instance p1, Lcom/google/android/flexbox/FlexboxLayout$d;

    invoke-direct {p1, v4}, Lcom/google/android/flexbox/FlexboxLayout$d;-><init>(Lcom/google/android/flexbox/FlexboxLayout$1;)V

    .line 1156
    iput p2, p1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    .line 1157
    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {p2, v0, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_d
    :goto_8
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method private l(III)V
    .locals 7

    const/high16 v0, 0x40000000    # 2.0f

    packed-switch p1, :pswitch_data_0

    .line 764
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid flex direction: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 754
    :pswitch_0
    invoke-static {p3}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p2

    .line 755
    invoke-static {p3}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p3

    if-ne p2, v0, :cond_0

    goto :goto_0

    .line 759
    :cond_0
    invoke-direct {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getLargestMainSize()I

    move-result p3

    .line 761
    :goto_0
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingTop()I

    move-result p2

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingBottom()I

    move-result v0

    add-int/2addr p2, v0

    goto :goto_3

    .line 743
    :pswitch_1
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p3

    .line 744
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    if-ne p3, v0, :cond_1

    :goto_1
    move p3, p2

    goto :goto_2

    .line 748
    :cond_1
    invoke-direct {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getLargestMainSize()I

    move-result p2

    goto :goto_1

    .line 750
    :goto_2
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingLeft()I

    move-result p2

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingRight()I

    move-result v0

    add-int/2addr p2, v0

    :goto_3
    const/4 v0, 0x0

    .line 768
    iget-object v1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v5, 0x0

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/google/android/flexbox/FlexboxLayout$d;

    .line 769
    iget v0, v1, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    if-ge v0, p3, :cond_2

    move-object v0, p0

    move v2, p1

    move v3, p3

    move v4, p2

    .line 770
    invoke-direct/range {v0 .. v5}, Lcom/google/android/flexbox/FlexboxLayout;->a(Lcom/google/android/flexbox/FlexboxLayout$d;IIII)I

    move-result v0

    :goto_5
    move v5, v0

    goto :goto_4

    :cond_2
    move-object v0, p0

    move v2, p1

    move v3, p3

    move v4, p2

    .line 773
    invoke-direct/range {v0 .. v5}, Lcom/google/android/flexbox/FlexboxLayout;->b(Lcom/google/android/flexbox/FlexboxLayout$d;IIII)I

    move-result v0

    goto :goto_5

    :cond_3
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private l(IIII)V
    .locals 8

    .line 1268
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 1269
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 1270
    invoke-static {p3}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    .line 1271
    invoke-static {p3}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    packed-switch p1, :pswitch_data_0

    .line 1286
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Invalid flex direction: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1282
    :pswitch_0
    invoke-direct {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getLargestMainSize()I

    move-result p1

    .line 1283
    invoke-direct {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getSumOfCrossSize()I

    move-result v4

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingLeft()I

    move-result v5

    add-int/2addr v4, v5

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingRight()I

    move-result v5

    add-int/2addr v4, v5

    goto :goto_0

    .line 1277
    :pswitch_1
    invoke-direct {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getSumOfCrossSize()I

    move-result p1

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingTop()I

    move-result v4

    add-int/2addr p1, v4

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingBottom()I

    move-result v4

    add-int/2addr p1, v4

    .line 1278
    invoke-direct {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getLargestMainSize()I

    move-result v4

    :goto_0
    const/high16 v5, 0x1000000

    const/high16 v6, 0x40000000    # 2.0f

    const/high16 v7, -0x80000000

    if-eq v0, v7, :cond_3

    if-eqz v0, :cond_2

    if-ne v0, v6, :cond_1

    if-ge v1, v4, :cond_0

    .line 1294
    invoke-static {p4, v5}, Landroid/support/v4/view/ViewCompat;->combineMeasuredStates(II)I

    move-result p4

    .line 1296
    :cond_0
    invoke-static {v1, p2, p4}, Landroid/support/v4/view/ViewCompat;->resolveSizeAndState(III)I

    move-result p2

    goto :goto_2

    .line 1316
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Unknown width mode is set: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1312
    :cond_2
    invoke-static {v4, p2, p4}, Landroid/support/v4/view/ViewCompat;->resolveSizeAndState(III)I

    move-result p2

    goto :goto_2

    :cond_3
    if-ge v1, v4, :cond_4

    .line 1302
    invoke-static {p4, v5}, Landroid/support/v4/view/ViewCompat;->combineMeasuredStates(II)I

    move-result p4

    goto :goto_1

    :cond_4
    move v1, v4

    .line 1306
    :goto_1
    invoke-static {v1, p2, p4}, Landroid/support/v4/view/ViewCompat;->resolveSizeAndState(III)I

    move-result p2

    :goto_2
    const/16 v0, 0x100

    if-eq v2, v7, :cond_8

    if-eqz v2, :cond_7

    if-ne v2, v6, :cond_6

    if-ge v3, p1, :cond_5

    .line 1322
    invoke-static {p4, v0}, Landroid/support/v4/view/ViewCompat;->combineMeasuredStates(II)I

    move-result p4

    .line 1326
    :cond_5
    invoke-static {v3, p3, p4}, Landroid/support/v4/view/ViewCompat;->resolveSizeAndState(III)I

    move-result p1

    goto :goto_3

    .line 1347
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Unknown height mode is set: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1342
    :cond_7
    invoke-static {p1, p3, p4}, Landroid/support/v4/view/ViewCompat;->resolveSizeAndState(III)I

    move-result p1

    goto :goto_3

    :cond_8
    if-ge v3, p1, :cond_9

    .line 1331
    invoke-static {p4, v0}, Landroid/support/v4/view/ViewCompat;->combineMeasuredStates(II)I

    move-result p4

    move p1, v3

    .line 1337
    :cond_9
    invoke-static {p1, p3, p4}, Landroid/support/v4/view/ViewCompat;->resolveSizeAndState(III)I

    move-result p1

    .line 1349
    :goto_3
    invoke-virtual {p0, p2, p1}, Lcom/google/android/flexbox/FlexboxLayout;->setMeasuredDimension(II)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private measureHorizontal(II)V
    .locals 23

    move-object/from16 v7, p0

    move/from16 v8, p1

    move/from16 v9, p2

    .line 436
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v10

    .line 437
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v11

    .line 440
    iget-object v0, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 446
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getChildCount()I

    move-result v12

    .line 447
    invoke-static/range {p0 .. p0}, Landroid/support/v4/view/ViewCompat;->getPaddingStart(Landroid/view/View;)I

    move-result v0

    .line 448
    invoke-static/range {p0 .. p0}, Landroid/support/v4/view/ViewCompat;->getPaddingEnd(Landroid/view/View;)I

    move-result v1

    .line 450
    new-instance v2, Lcom/google/android/flexbox/FlexboxLayout$d;

    const/4 v13, 0x0

    invoke-direct {v2, v13}, Lcom/google/android/flexbox/FlexboxLayout$d;-><init>(Lcom/google/android/flexbox/FlexboxLayout$1;)V

    add-int v14, v0, v1

    .line 451
    iput v14, v2, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    const/16 v16, 0x0

    move-object v5, v2

    const/4 v0, 0x0

    const/high16 v1, -0x80000000

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v12, :cond_6

    .line 453
    invoke-virtual {v7, v6}, Lcom/google/android/flexbox/FlexboxLayout;->eC(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_0

    .line 455
    invoke-direct {v7, v6, v12, v5}, Lcom/google/android/flexbox/FlexboxLayout;->a(IILcom/google/android/flexbox/FlexboxLayout$d;)V

    goto :goto_1

    .line 457
    :cond_0
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v4, 0x8

    const/4 v15, 0x1

    if-ne v2, v4, :cond_1

    .line 458
    iget v2, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    add-int/2addr v2, v15

    iput v2, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    .line 459
    invoke-direct {v7, v6, v12, v5}, Lcom/google/android/flexbox/FlexboxLayout;->a(IILcom/google/android/flexbox/FlexboxLayout$d;)V

    :goto_1
    move v15, v1

    move/from16 v21, v10

    move/from16 v22, v11

    move-object v1, v13

    move v11, v6

    goto/16 :goto_4

    .line 463
    :cond_1
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    .line 464
    iget v2, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    const/4 v15, 0x4

    if-ne v2, v15, :cond_2

    .line 465
    iget-object v2, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTR:Ljava/util/List;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v2, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 468
    :cond_2
    iget v2, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->width:I

    .line 469
    iget v15, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUf:F

    const/high16 v17, -0x40800000    # -1.0f

    cmpl-float v15, v15, v17

    if-eqz v15, :cond_3

    const/high16 v15, 0x40000000    # 2.0f

    if-ne v10, v15, :cond_3

    int-to-float v2, v11

    .line 471
    iget v15, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUf:F

    mul-float v2, v2, v15

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 480
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingLeft()I

    move-result v15

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingRight()I

    move-result v17

    add-int v15, v15, v17

    iget v13, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr v15, v13

    iget v13, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    add-int/2addr v15, v13

    .line 479
    invoke-static {v8, v15, v2}, Lcom/google/android/flexbox/FlexboxLayout;->getChildMeasureSpec(III)I

    move-result v2

    .line 483
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingTop()I

    move-result v13

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingBottom()I

    move-result v15

    add-int/2addr v13, v15

    iget v15, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr v13, v15

    iget v15, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v13, v15

    iget v15, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->height:I

    .line 482
    invoke-static {v9, v13, v15}, Lcom/google/android/flexbox/FlexboxLayout;->getChildMeasureSpec(III)I

    move-result v13

    .line 485
    invoke-virtual {v3, v2, v13}, Landroid/view/View;->measure(II)V

    .line 493
    invoke-direct {v7, v3}, Lcom/google/android/flexbox/FlexboxLayout;->ab(Landroid/view/View;)V

    .line 496
    invoke-static {v3}, Landroid/support/v4/view/ViewCompat;->getMeasuredState(Landroid/view/View;)I

    move-result v2

    invoke-static {v0, v2}, Landroid/support/v4/view/ViewCompat;->combineMeasuredStates(II)I

    move-result v13

    .line 498
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iget v2, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr v0, v2

    iget v2, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v0, v2

    .line 497
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 500
    iget v1, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    iget v2, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    .line 501
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    move/from16 v18, v2

    iget v2, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr v0, v2

    iget v2, v4, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    add-int v17, v0, v2

    move-object/from16 v0, p0

    move v2, v10

    move-object/from16 v19, v3

    move v3, v11

    move-object/from16 v20, v4

    move/from16 v21, v10

    const/4 v10, 0x2

    move/from16 v4, v18

    move-object v10, v5

    move/from16 v5, v17

    move/from16 v22, v11

    move v11, v6

    move-object/from16 v6, v20

    .line 500
    invoke-direct/range {v0 .. v6}, Lcom/google/android/flexbox/FlexboxLayout;->a(IIIIILcom/google/android/flexbox/FlexboxLayout$LayoutParams;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 502
    iget-object v0, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 504
    new-instance v5, Lcom/google/android/flexbox/FlexboxLayout$d;

    const/4 v1, 0x0

    invoke-direct {v5, v1}, Lcom/google/android/flexbox/FlexboxLayout$d;-><init>(Lcom/google/android/flexbox/FlexboxLayout$1;)V

    const/4 v0, 0x1

    .line 505
    iput v0, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    .line 506
    iput v14, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    .line 507
    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    move-object/from16 v2, v20

    iget v3, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr v0, v3

    iget v3, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    add-int v15, v0, v3

    goto :goto_2

    :cond_4
    move-object/from16 v2, v20

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 509
    iget v3, v10, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    add-int/2addr v3, v0

    iput v3, v10, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    move-object v5, v10

    .line 511
    :goto_2
    iget v0, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    iget v4, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr v3, v4

    iget v4, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    add-int/2addr v3, v4

    add-int/2addr v0, v3

    iput v0, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    .line 513
    iget v0, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTO:F

    iget v3, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUc:F

    add-float/2addr v0, v3

    iput v0, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTO:F

    .line 514
    iget v0, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTP:F

    iget v3, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUd:F

    add-float/2addr v0, v3

    iput v0, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTP:F

    .line 518
    iget v0, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    invoke-static {v0, v15}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    .line 520
    iget v0, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    const/4 v3, 0x2

    if-eq v0, v3, :cond_5

    .line 521
    iget v0, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTQ:I

    .line 522
    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->getBaseline()I

    move-result v3

    iget v2, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr v3, v2

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTQ:I

    goto :goto_3

    .line 527
    :cond_5
    iget v0, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTQ:I

    .line 529
    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    invoke-virtual/range {v19 .. v19}, Landroid/view/View;->getBaseline()I

    move-result v4

    sub-int/2addr v3, v4

    iget v2, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v3, v2

    .line 528
    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v5, Lcom/google/android/flexbox/FlexboxLayout$d;->aTQ:I

    .line 532
    :goto_3
    invoke-direct {v7, v11, v12, v5}, Lcom/google/android/flexbox/FlexboxLayout;->a(IILcom/google/android/flexbox/FlexboxLayout$d;)V

    move v0, v13

    :goto_4
    add-int/lit8 v6, v11, 0x1

    move-object v13, v1

    move v1, v15

    move/from16 v10, v21

    move/from16 v11, v22

    goto/16 :goto_0

    .line 536
    :cond_6
    iget v1, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    invoke-direct {v7, v1, v8, v9}, Lcom/google/android/flexbox/FlexboxLayout;->l(III)V

    .line 539
    iget v1, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_9

    .line 541
    iget-object v1, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/flexbox/FlexboxLayout$d;

    move/from16 v3, v16

    const/high16 v4, -0x80000000

    .line 544
    :goto_6
    iget v5, v2, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    add-int v5, v16, v5

    if-ge v3, v5, :cond_8

    .line 545
    invoke-virtual {v7, v3}, Lcom/google/android/flexbox/FlexboxLayout;->eC(I)Landroid/view/View;

    move-result-object v5

    .line 546
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    .line 547
    iget v10, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    const/4 v11, 0x2

    if-eq v10, v11, :cond_7

    .line 548
    iget v10, v2, Lcom/google/android/flexbox/FlexboxLayout$d;->aTQ:I

    invoke-virtual {v5}, Landroid/view/View;->getBaseline()I

    move-result v12

    sub-int/2addr v10, v12

    .line 549
    iget v12, v6, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    invoke-static {v10, v12}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 551
    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    add-int/2addr v5, v10

    iget v6, v6, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v5, v6

    .line 550
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_7

    .line 553
    :cond_7
    iget v10, v2, Lcom/google/android/flexbox/FlexboxLayout$d;->aTQ:I

    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v12

    sub-int/2addr v10, v12

    .line 554
    invoke-virtual {v5}, Landroid/view/View;->getBaseline()I

    move-result v12

    add-int/2addr v10, v12

    .line 555
    iget v12, v6, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    invoke-static {v10, v12}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 557
    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    iget v6, v6, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr v5, v6

    add-int/2addr v5, v10

    .line 556
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    :goto_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_8
    const/4 v11, 0x2

    .line 560
    iput v4, v2, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    .line 561
    iget v2, v2, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    add-int v16, v16, v2

    goto :goto_5

    .line 565
    :cond_9
    iget v1, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    .line 566
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingTop()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingBottom()I

    move-result v3

    add-int/2addr v2, v3

    .line 565
    invoke-direct {v7, v1, v8, v9, v2}, Lcom/google/android/flexbox/FlexboxLayout;->k(IIII)V

    .line 569
    iget v1, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    iget v2, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    invoke-direct {v7, v1, v2}, Lcom/google/android/flexbox/FlexboxLayout;->aA(II)V

    .line 570
    iget v1, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    invoke-direct {v7, v1, v8, v9, v0}, Lcom/google/android/flexbox/FlexboxLayout;->l(IIII)V

    return-void
.end method

.method private measureVertical(II)V
    .locals 21

    move-object/from16 v7, p0

    move/from16 v8, p1

    move/from16 v9, p2

    .line 588
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v10

    .line 589
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v11

    .line 592
    iget-object v0, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 597
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getChildCount()I

    move-result v12

    .line 598
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingTop()I

    move-result v0

    .line 599
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingBottom()I

    move-result v1

    .line 601
    new-instance v2, Lcom/google/android/flexbox/FlexboxLayout$d;

    const/4 v13, 0x0

    invoke-direct {v2, v13}, Lcom/google/android/flexbox/FlexboxLayout$d;-><init>(Lcom/google/android/flexbox/FlexboxLayout$1;)V

    add-int v14, v0, v1

    .line 602
    iput v14, v2, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    const/4 v0, 0x0

    const/high16 v1, -0x80000000

    move-object v6, v2

    const/4 v15, 0x0

    :goto_0
    if-ge v15, v12, :cond_5

    .line 604
    invoke-virtual {v7, v15}, Lcom/google/android/flexbox/FlexboxLayout;->eC(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_0

    .line 606
    invoke-direct {v7, v15, v12, v6}, Lcom/google/android/flexbox/FlexboxLayout;->a(IILcom/google/android/flexbox/FlexboxLayout$d;)V

    goto :goto_1

    .line 608
    :cond_0
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    const/4 v4, 0x1

    if-ne v2, v3, :cond_1

    .line 609
    iget v2, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    add-int/2addr v2, v4

    iput v2, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    .line 610
    invoke-direct {v7, v15, v12, v6}, Lcom/google/android/flexbox/FlexboxLayout;->a(IILcom/google/android/flexbox/FlexboxLayout$d;)V

    :goto_1
    move-object/from16 v20, v13

    move v13, v1

    move-object/from16 v1, v20

    goto/16 :goto_3

    .line 614
    :cond_1
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    .line 615
    iget v2, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    const/4 v4, 0x4

    if-ne v2, v4, :cond_2

    .line 616
    iget-object v2, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTR:Ljava/util/List;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 619
    :cond_2
    iget v2, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->height:I

    .line 620
    iget v4, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUf:F

    const/high16 v17, -0x40800000    # -1.0f

    cmpl-float v4, v4, v17

    if-eqz v4, :cond_3

    const/high16 v4, 0x40000000    # 2.0f

    if-ne v10, v4, :cond_3

    int-to-float v2, v11

    .line 622
    iget v4, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUf:F

    mul-float v2, v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 631
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingLeft()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingRight()I

    move-result v17

    add-int v4, v4, v17

    iget v13, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr v4, v13

    iget v13, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    add-int/2addr v4, v13

    iget v13, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->width:I

    .line 630
    invoke-static {v8, v4, v13}, Lcom/google/android/flexbox/FlexboxLayout;->getChildMeasureSpec(III)I

    move-result v4

    .line 634
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingTop()I

    move-result v13

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingBottom()I

    move-result v17

    add-int v13, v13, v17

    iget v8, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr v13, v8

    iget v8, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v13, v8

    .line 633
    invoke-static {v9, v13, v2}, Lcom/google/android/flexbox/FlexboxLayout;->getChildMeasureSpec(III)I

    move-result v2

    .line 636
    invoke-virtual {v5, v4, v2}, Landroid/view/View;->measure(II)V

    .line 644
    invoke-direct {v7, v5}, Lcom/google/android/flexbox/FlexboxLayout;->ab(Landroid/view/View;)V

    .line 647
    invoke-static {v5}, Landroid/support/v4/view/ViewCompat;->getMeasuredState(Landroid/view/View;)I

    move-result v2

    invoke-static {v0, v2}, Landroid/support/v4/view/ViewCompat;->combineMeasuredStates(II)I

    move-result v8

    .line 649
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    iget v2, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr v0, v2

    iget v2, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    add-int/2addr v0, v2

    .line 648
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 651
    iget v1, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    iget v4, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    .line 652
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iget v2, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr v0, v2

    iget v2, v3, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    add-int v17, v0, v2

    move-object/from16 v0, p0

    move v2, v10

    move-object/from16 v18, v3

    move v3, v11

    move/from16 v19, v8

    const/4 v8, 0x1

    move-object/from16 v16, v5

    move/from16 v5, v17

    move-object v8, v6

    move-object/from16 v6, v18

    .line 651
    invoke-direct/range {v0 .. v6}, Lcom/google/android/flexbox/FlexboxLayout;->a(IIIIILcom/google/android/flexbox/FlexboxLayout$LayoutParams;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 653
    iget-object v0, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTK:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 655
    new-instance v6, Lcom/google/android/flexbox/FlexboxLayout$d;

    const/4 v1, 0x0

    invoke-direct {v6, v1}, Lcom/google/android/flexbox/FlexboxLayout$d;-><init>(Lcom/google/android/flexbox/FlexboxLayout$1;)V

    const/4 v0, 0x1

    .line 656
    iput v0, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    .line 657
    iput v14, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    .line 658
    invoke-virtual/range {v16 .. v16}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    move-object/from16 v2, v18

    iget v3, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->leftMargin:I

    add-int/2addr v0, v3

    iget v3, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->rightMargin:I

    add-int v13, v0, v3

    goto :goto_2

    :cond_4
    move-object/from16 v2, v18

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 661
    iget v3, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    add-int/2addr v3, v0

    iput v3, v8, Lcom/google/android/flexbox/FlexboxLayout$d;->itemCount:I

    move-object v6, v8

    .line 663
    :goto_2
    iget v0, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    invoke-virtual/range {v16 .. v16}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    iget v4, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->topMargin:I

    add-int/2addr v3, v4

    iget v4, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v3, v4

    add-int/2addr v0, v3

    iput v0, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTM:I

    .line 664
    iget v0, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTO:F

    iget v3, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUc:F

    add-float/2addr v0, v3

    iput v0, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTO:F

    .line 665
    iget v0, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTP:F

    iget v2, v2, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUd:F

    add-float/2addr v0, v2

    iput v0, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTP:F

    .line 669
    iget v0, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    invoke-static {v0, v13}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v6, Lcom/google/android/flexbox/FlexboxLayout$d;->aTN:I

    .line 671
    invoke-direct {v7, v15, v12, v6}, Lcom/google/android/flexbox/FlexboxLayout;->a(IILcom/google/android/flexbox/FlexboxLayout$d;)V

    move/from16 v0, v19

    :goto_3
    add-int/lit8 v15, v15, 0x1

    move/from16 v8, p1

    move/from16 v20, v13

    move-object v13, v1

    move/from16 v1, v20

    goto/16 :goto_0

    .line 674
    :cond_5
    iget v1, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    move/from16 v2, p1

    invoke-direct {v7, v1, v2, v9}, Lcom/google/android/flexbox/FlexboxLayout;->l(III)V

    .line 675
    iget v1, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    .line 676
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingLeft()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayout;->getPaddingRight()I

    move-result v4

    add-int/2addr v3, v4

    .line 675
    invoke-direct {v7, v1, v2, v9, v3}, Lcom/google/android/flexbox/FlexboxLayout;->k(IIII)V

    .line 679
    iget v1, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    iget v3, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    invoke-direct {v7, v1, v3}, Lcom/google/android/flexbox/FlexboxLayout;->aA(II)V

    .line 680
    iget v1, v7, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    invoke-direct {v7, v1, v2, v9, v0}, Lcom/google/android/flexbox/FlexboxLayout;->l(IIII)V

    return-void
.end method


# virtual methods
.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    .line 308
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/flexbox/FlexboxLayout;->a(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTI:[I

    .line 309
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 0

    .line 1824
    instance-of p1, p1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    return p1
.end method

.method public d(Landroid/util/AttributeSet;)Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;
    .locals 2

    .line 1829
    new-instance v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method public eC(I)Landroid/view/View;
    .locals 1

    if-ltz p1, :cond_1

    .line 296
    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTI:[I

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 299
    :cond_0
    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTI:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 68
    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayout;->d(Landroid/util/AttributeSet;)Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 1834
    new-instance v0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    invoke-direct {v0, p1}, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public getAlignContent()I
    .locals 1

    .line 1887
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTH:I

    return v0
.end method

.method public getAlignItems()I
    .locals 1

    .line 1875
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    return v0
.end method

.method public getFlexDirection()I
    .locals 1

    .line 1839
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    return v0
.end method

.method public getFlexWrap()I
    .locals 1

    .line 1851
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    return v0
.end method

.method public getJustifyContent()I
    .locals 1

    .line 1863
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTu:I

    return v0
.end method

.method protected onLayout(ZIIII)V
    .locals 7

    .line 1406
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    .line 1408
    iget v1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v1, :pswitch_data_0

    .line 1432
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid flex direction is set: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    if-ne v0, v4, :cond_0

    const/4 v3, 0x1

    .line 1426
    :cond_0
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    if-ne v0, v2, :cond_1

    xor-int/lit8 v0, v3, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    const/4 v2, 0x1

    move-object v0, p0

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 1429
    invoke-direct/range {v0 .. v6}, Lcom/google/android/flexbox/FlexboxLayout;->a(ZZIIII)V

    goto :goto_4

    :pswitch_1
    if-ne v0, v4, :cond_2

    const/4 v3, 0x1

    .line 1419
    :cond_2
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    if-ne v0, v2, :cond_3

    xor-int/lit8 v0, v3, 0x1

    move v1, v0

    goto :goto_1

    :cond_3
    move v1, v3

    :goto_1
    const/4 v2, 0x0

    move-object v0, p0

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 1422
    invoke-direct/range {v0 .. v6}, Lcom/google/android/flexbox/FlexboxLayout;->a(ZZIIII)V

    goto :goto_4

    :pswitch_2
    if-eq v0, v4, :cond_4

    const/4 v1, 0x1

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 1415
    invoke-direct/range {v0 .. v5}, Lcom/google/android/flexbox/FlexboxLayout;->b(ZIIII)V

    goto :goto_4

    :pswitch_3
    if-ne v0, v4, :cond_5

    const/4 v1, 0x1

    goto :goto_3

    :cond_5
    const/4 v1, 0x0

    :goto_3
    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 1411
    invoke-direct/range {v0 .. v5}, Lcom/google/android/flexbox/FlexboxLayout;->b(ZIIII)V

    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 259
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    .line 260
    invoke-direct {p0}, Lcom/google/android/flexbox/FlexboxLayout;->Hc()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 261
    invoke-direct {p0}, Lcom/google/android/flexbox/FlexboxLayout;->Hb()[I

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTI:[I

    .line 263
    :cond_0
    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTL:[Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTL:[Z

    array-length v0, v0

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 264
    :cond_1
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->getChildCount()I

    move-result v0

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTL:[Z

    .line 269
    :cond_2
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    packed-switch v0, :pswitch_data_0

    .line 279
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid value for the flex direction is set: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 276
    :pswitch_0
    invoke-direct {p0, p1, p2}, Lcom/google/android/flexbox/FlexboxLayout;->measureVertical(II)V

    goto :goto_0

    .line 272
    :pswitch_1
    invoke-direct {p0, p1, p2}, Lcom/google/android/flexbox/FlexboxLayout;->measureHorizontal(II)V

    .line 283
    :goto_0
    iget-object p1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTL:[Z

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ljava/util/Arrays;->fill([ZZ)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public setAlignContent(I)V
    .locals 1

    .line 1891
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTH:I

    if-eq v0, p1, :cond_0

    .line 1892
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTH:I

    .line 1893
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->requestLayout()V

    :cond_0
    return-void
.end method

.method public setAlignItems(I)V
    .locals 1

    .line 1879
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    if-eq v0, p1, :cond_0

    .line 1880
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTA:I

    .line 1881
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->requestLayout()V

    :cond_0
    return-void
.end method

.method public setFlexDirection(I)V
    .locals 1

    .line 1843
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    if-eq v0, p1, :cond_0

    .line 1844
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTk:I

    .line 1845
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->requestLayout()V

    :cond_0
    return-void
.end method

.method public setFlexWrap(I)V
    .locals 1

    .line 1855
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    if-eq v0, p1, :cond_0

    .line 1856
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTo:I

    .line 1857
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->requestLayout()V

    :cond_0
    return-void
.end method

.method public setJustifyContent(I)V
    .locals 1

    .line 1867
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTu:I

    if-eq v0, p1, :cond_0

    .line 1868
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout;->aTu:I

    .line 1869
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayout;->requestLayout()V

    :cond_0
    return-void
.end method
