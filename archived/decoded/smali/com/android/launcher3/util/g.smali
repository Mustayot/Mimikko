.class public Lcom/android/launcher3/util/g;
.super Ljava/lang/Object;
.source "FocusLogic.java"


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "FocusLogic"

.field public static final amh:I = -0x1

.field public static final ami:I = -0x2

.field public static final amj:I = -0x3

.field public static final amk:I = -0x4

.field public static final aml:I = -0x5

.field public static final amm:I = -0x6

.field public static final amn:I = -0x7

.field public static final amo:I = -0x8

.field public static final amp:I = -0x9

.field public static final amq:I = -0xa

.field public static final amr:I = -0xb

.field public static final ams:I = -0x1

.field public static final amt:I = 0x64


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static U(II)[[I
    .locals 3

    .line 151
    filled-new-array {p0, p1}, [I

    move-result-object p1

    const-class v0, I

    invoke-static {v0, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[I

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p0, :cond_0

    .line 154
    aget-object v1, p1, v0

    const/4 v2, -0x1

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method private static V(II)I
    .locals 0

    add-int/lit8 p1, p1, -0x1

    if-ge p0, p1, :cond_0

    const/4 p0, -0x8

    return p0

    :cond_0
    const/4 p0, -0x7

    return p0
.end method

.method private static a(IIII[[I)I
    .locals 0

    .line 506
    invoke-static {p0, p1, p2, p3}, Lcom/android/launcher3/util/g;->e(IIII)Z

    move-result p2

    const/4 p3, -0x1

    if-eqz p2, :cond_0

    .line 507
    aget-object p2, p4, p0

    aget p2, p2, p1

    if-eq p2, p3, :cond_0

    .line 508
    aget-object p0, p4, p0

    aget p0, p0, p1

    return p0

    :cond_0
    return p3
.end method

.method private static a(III[[II)I
    .locals 16

    move/from16 v0, p1

    move/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    if-eqz v2, :cond_d

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v8, -0x1

    :goto_0
    if-ge v6, v0, :cond_2

    move v9, v8

    move v8, v7

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v1, :cond_1

    .line 420
    aget-object v10, v2, v6

    aget v10, v10, v7

    move/from16 v11, p0

    if-ne v10, v11, :cond_0

    move v9, v6

    move v8, v7

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_1
    move/from16 v11, p0

    add-int/lit8 v6, v6, 0x1

    move v7, v8

    move v8, v9

    goto :goto_0

    :cond_2
    add-int v6, v7, v3

    const/4 v9, -0x1

    :goto_2
    const/16 v10, -0xb

    if-ltz v6, :cond_4

    if-ge v6, v1, :cond_4

    if-ltz v6, :cond_4

    .line 434
    invoke-static {v8, v6, v0, v1, v2}, Lcom/android/launcher3/util/g;->a(IIII[[I)I

    move-result v9

    if-eq v9, v5, :cond_3

    if-eq v9, v10, :cond_3

    return v9

    :cond_3
    add-int/2addr v6, v3

    goto :goto_2

    :cond_4
    move v11, v9

    const/4 v9, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_3
    if-ge v9, v0, :cond_c

    mul-int v14, v9, v3

    add-int v15, v8, v14

    sub-int v4, v8, v14

    add-int/2addr v14, v7

    .line 451
    invoke-static {v15, v14, v0, v1, v2}, Lcom/android/launcher3/util/g;->a(IIII[[I)I

    move-result v6

    if-ne v6, v10, :cond_5

    const/4 v12, 0x1

    .line 454
    :cond_5
    invoke-static {v4, v14, v0, v1, v2}, Lcom/android/launcher3/util/g;->a(IIII[[I)I

    move-result v6

    if-ne v6, v10, :cond_6

    const/4 v13, 0x1

    :cond_6
    :goto_4
    if-ltz v14, :cond_b

    if-ge v14, v1, :cond_b

    if-eqz v12, :cond_7

    add-int/lit8 v6, v1, -0x1

    if-ge v14, v6, :cond_7

    move v6, v3

    goto :goto_5

    :cond_7
    const/4 v6, 0x0

    :goto_5
    add-int/2addr v6, v15

    .line 459
    invoke-static {v6, v14, v0, v1, v2}, Lcom/android/launcher3/util/g;->a(IIII[[I)I

    move-result v6

    if-eq v6, v5, :cond_8

    return v6

    :cond_8
    if-eqz v13, :cond_9

    add-int/lit8 v6, v1, -0x1

    if-ge v14, v6, :cond_9

    neg-int v6, v3

    goto :goto_6

    :cond_9
    const/4 v6, 0x0

    :goto_6
    add-int/2addr v6, v4

    .line 464
    invoke-static {v6, v14, v0, v1, v2}, Lcom/android/launcher3/util/g;->a(IIII[[I)I

    move-result v11

    if-eq v11, v5, :cond_a

    return v11

    :cond_a
    add-int/2addr v14, v3

    goto :goto_4

    :cond_b
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_c
    return v11

    .line 412
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Dpad navigation requires a matrix."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static a(III[[IIZ)I
    .locals 16

    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    if-eqz v3, :cond_11

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v9, -0x1

    :goto_0
    if-ge v7, v1, :cond_2

    move v10, v9

    move v9, v8

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v2, :cond_1

    .line 337
    aget-object v11, v3, v7

    aget v11, v11, v8

    if-ne v11, v0, :cond_0

    move v9, v7

    move v10, v8

    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v7, v7, 0x1

    move v8, v9

    move v9, v10

    goto :goto_0

    :cond_2
    add-int v7, v8, v4

    const/4 v10, -0x1

    :goto_2
    const/16 v11, -0xb

    if-ltz v7, :cond_4

    if-ge v7, v1, :cond_4

    .line 350
    invoke-static {v7, v9, v1, v2, v3}, Lcom/android/launcher3/util/g;->a(IIII[[I)I

    move-result v10

    if-eq v10, v6, :cond_3

    if-eq v10, v11, :cond_3

    return v10

    :cond_3
    add-int/2addr v7, v4

    goto :goto_2

    :cond_4
    move v12, v10

    const/4 v10, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_3
    if-ge v10, v2, :cond_c

    mul-int v15, v10, v4

    add-int v5, v9, v15

    sub-int v7, v9, v15

    add-int/2addr v15, v8

    .line 367
    invoke-static {v15, v5, v1, v2, v3}, Lcom/android/launcher3/util/g;->a(IIII[[I)I

    move-result v6

    if-ne v6, v11, :cond_5

    const/4 v13, 0x1

    .line 370
    :cond_5
    invoke-static {v15, v7, v1, v2, v3}, Lcom/android/launcher3/util/g;->a(IIII[[I)I

    move-result v6

    if-ne v6, v11, :cond_6

    const/4 v14, 0x1

    :cond_6
    :goto_4
    if-ltz v15, :cond_b

    if-ge v15, v1, :cond_b

    if-eqz v13, :cond_7

    add-int/lit8 v6, v1, -0x1

    if-ge v15, v6, :cond_7

    move v6, v4

    goto :goto_5

    :cond_7
    const/4 v6, 0x0

    :goto_5
    add-int/2addr v6, v5

    .line 375
    invoke-static {v15, v6, v1, v2, v3}, Lcom/android/launcher3/util/g;->a(IIII[[I)I

    move-result v6

    const/4 v12, -0x1

    if-eq v6, v12, :cond_8

    return v6

    :cond_8
    if-eqz v14, :cond_9

    add-int/lit8 v6, v1, -0x1

    if-ge v15, v6, :cond_9

    neg-int v6, v4

    goto :goto_6

    :cond_9
    const/4 v6, 0x0

    :goto_6
    add-int/2addr v6, v7

    .line 380
    invoke-static {v15, v6, v1, v2, v3}, Lcom/android/launcher3/util/g;->a(IIII[[I)I

    move-result v12

    const/4 v6, -0x1

    if-eq v12, v6, :cond_a

    return v12

    :cond_a
    add-int/2addr v15, v4

    goto :goto_4

    :cond_b
    const/4 v6, -0x1

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_c
    const/16 v1, 0x64

    if-ne v0, v1, :cond_10

    const/4 v0, -0x4

    const/4 v1, -0x8

    if-eqz p5, :cond_e

    if-gez v4, :cond_d

    const/4 v0, -0x8

    :cond_d
    return v0

    :cond_e
    if-gez v4, :cond_f

    goto :goto_7

    :cond_f
    const/4 v0, -0x8

    :goto_7
    return v0

    :cond_10
    return v12

    .line 328
    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Dpad navigation requires a matrix."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static a(I[[IIIIZ)I
    .locals 8

    const/4 v0, -0x1

    if-nez p1, :cond_0

    const/4 v3, -0x1

    goto :goto_0

    .line 87
    :cond_0
    array-length v1, p1

    move v3, v1

    :goto_0
    if-nez p1, :cond_1

    const/4 v4, -0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 88
    aget-object v1, p1, v1

    array-length v1, v1

    move v4, v1

    :goto_1
    const/4 v1, 0x1

    sparse-switch p0, :sswitch_data_0

    goto/16 :goto_2

    .line 124
    :sswitch_0
    invoke-static {}, Lcom/android/launcher3/util/g;->sT()I

    move-result v0

    goto :goto_2

    .line 121
    :sswitch_1
    invoke-static {}, Lcom/android/launcher3/util/g;->sS()I

    move-result v0

    goto :goto_2

    .line 127
    :sswitch_2
    invoke-static {p3, p4}, Lcom/android/launcher3/util/g;->V(II)I

    move-result v0

    goto :goto_2

    .line 130
    :sswitch_3
    invoke-static {p3}, Lcom/android/launcher3/util/g;->bF(I)I

    move-result v0

    goto :goto_2

    :sswitch_4
    const/4 v6, 0x1

    move v2, p2

    move-object v5, p1

    move v7, p5

    .line 107
    invoke-static/range {v2 .. v7}, Lcom/android/launcher3/util/g;->a(III[[IIZ)I

    move-result p0

    if-nez p5, :cond_2

    if-ne p0, v0, :cond_2

    sub-int/2addr p4, v1

    if-ge p3, p4, :cond_2

    const/16 v0, -0x9

    goto :goto_2

    :cond_2
    if-eqz p5, :cond_4

    if-ne p0, v0, :cond_4

    if-lez p3, :cond_4

    const/4 v0, -0x5

    goto :goto_2

    :sswitch_5
    const/4 v6, -0x1

    move v2, p2

    move-object v5, p1

    move v7, p5

    .line 99
    invoke-static/range {v2 .. v7}, Lcom/android/launcher3/util/g;->a(III[[IIZ)I

    move-result p0

    if-nez p5, :cond_3

    if-ne p0, v0, :cond_3

    if-lez p3, :cond_3

    const/4 v0, -0x2

    goto :goto_2

    :cond_3
    if-eqz p5, :cond_4

    if-ne p0, v0, :cond_4

    sub-int/2addr p4, v1

    if-ge p3, p4, :cond_4

    const/16 v0, -0xa

    goto :goto_2

    :cond_4
    move v0, p0

    goto :goto_2

    .line 115
    :sswitch_6
    invoke-static {p2, v3, v4, p1, v1}, Lcom/android/launcher3/util/g;->a(III[[II)I

    move-result v0

    goto :goto_2

    .line 118
    :sswitch_7
    invoke-static {p2, v3, v4, p1, v0}, Lcom/android/launcher3/util/g;->a(III[[II)I

    move-result v0

    :goto_2
    return v0

    :sswitch_data_0
    .sparse-switch
        0x13 -> :sswitch_7
        0x14 -> :sswitch_6
        0x15 -> :sswitch_5
        0x16 -> :sswitch_4
        0x5c -> :sswitch_3
        0x5d -> :sswitch_2
        0x7a -> :sswitch_1
        0x7b -> :sswitch_0
    .end sparse-switch
.end method

.method public static a(Lcom/android/launcher3/ShortcutAndWidgetContainer;Landroid/view/View;I)Landroid/view/View;
    .locals 3

    .line 562
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget p1, p1, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/16 v2, -0x9

    if-ne p2, v2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 564
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->mq()Z

    move-result v2

    xor-int/2addr p2, v2

    if-eqz p2, :cond_1

    goto :goto_1

    .line 565
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/CellLayout;

    invoke-virtual {p2}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result p2

    add-int/lit8 v0, p2, -0x1

    :goto_1
    if-ltz v0, :cond_4

    move p2, p1

    :goto_2
    if-ltz p2, :cond_3

    .line 569
    invoke-virtual {p0, v0, p2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->i(II)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    return-object v1

    :cond_2
    add-int/lit8 p2, p2, -0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a([[I)V
    .locals 9

    const-string v0, "FocusLogic"

    const-string v1, "\tprintMap:"

    .line 542
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    array-length v0, p0

    const/4 v1, 0x0

    .line 544
    aget-object v2, p0, v1

    array-length v2, v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    const-string v4, "\t\t"

    move-object v5, v4

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v0, :cond_0

    .line 549
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "%3d"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    aget-object v8, p0, v4

    aget v8, v8, v3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v1

    invoke-static {v5, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    const-string v4, "FocusLogic"

    .line 551
    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static a(Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/k;)[[I
    .locals 11

    .line 197
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v0

    .line 198
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v1

    .line 200
    invoke-virtual {p2}, Lcom/android/launcher3/k;->ih()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    .line 203
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v5

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v6

    if-le v5, v6, :cond_0

    :goto_0
    const/4 v5, 0x1

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    goto :goto_1

    .line 204
    :cond_1
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v5

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v6

    if-le v5, v6, :cond_0

    goto :goto_0

    :goto_1
    if-eqz v2, :cond_2

    .line 208
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v6

    .line 209
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v7

    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result p1

    add-int/2addr v7, p1

    goto :goto_2

    .line 211
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v6

    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v7

    add-int/2addr v6, v7

    .line 212
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v7

    .line 214
    :goto_2
    invoke-static {v6, v7}, Lcom/android/launcher3/util/g;->U(II)[[I

    move-result-object p1

    if-eqz v5, :cond_4

    .line 216
    iget-object v8, p2, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    invoke-virtual {v8}, Lcom/android/launcher3/y;->iP()I

    move-result v8

    const/16 v9, -0xb

    if-eqz v2, :cond_3

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v7, :cond_4

    .line 219
    aget-object v10, p1, v8

    aput v9, v10, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_3
    const/4 v7, 0x0

    :goto_4
    if-ge v7, v6, :cond_4

    .line 223
    aget-object v10, p1, v7

    aput v9, v10, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 228
    :cond_4
    :goto_5
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ge v4, v6, :cond_8

    .line 229
    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 230
    invoke-virtual {v6}, Landroid/view/View;->isFocusable()Z

    move-result v7

    if-nez v7, :cond_5

    goto :goto_6

    .line 233
    :cond_5
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget v7, v7, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 234
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget v6, v6, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    if-eqz v5, :cond_7

    .line 236
    iget-object v8, p2, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    invoke-virtual {v8}, Lcom/android/launcher3/y;->iP()I

    move-result v8

    if-eqz v2, :cond_6

    if-lt v7, v8, :cond_6

    add-int/lit8 v7, v7, 0x1

    :cond_6
    if-nez v2, :cond_7

    if-lt v6, v8, :cond_7

    add-int/lit8 v6, v6, 0x1

    .line 246
    :cond_7
    aget-object v7, p1, v7

    aput v4, v7, v6

    :goto_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 250
    :cond_8
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    sub-int/2addr p2, v3

    :goto_7
    if-ltz p2, :cond_a

    if-eqz v2, :cond_9

    .line 253
    invoke-virtual {v1, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget v3, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 254
    aget-object v3, p1, v3

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    add-int/2addr v5, p2

    aput v5, v3, v4

    goto :goto_8

    .line 257
    :cond_9
    invoke-virtual {v1, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget v3, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    .line 258
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v4

    aget-object v4, p1, v4

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    add-int/2addr v5, p2

    aput v5, v4, v3

    :goto_8
    add-int/lit8 p2, p2, -0x1

    goto :goto_7

    :cond_a
    return-object p1
.end method

.method public static bE(I)Z
    .locals 1

    const/16 v0, 0x15

    if-eq p0, v0, :cond_1

    const/16 v0, 0x16

    if-eq p0, v0, :cond_1

    const/16 v0, 0x13

    if-eq p0, v0, :cond_1

    const/16 v0, 0x14

    if-eq p0, v0, :cond_1

    const/16 v0, 0x7a

    if-eq p0, v0, :cond_1

    const/16 v0, 0x7b

    if-eq p0, v0, :cond_1

    const/16 v0, 0x5c

    if-eq p0, v0, :cond_1

    const/16 v0, 0x5d

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static bF(I)I
    .locals 0

    if-lez p0, :cond_0

    const/4 p0, -0x3

    return p0

    :cond_0
    const/4 p0, -0x6

    return p0
.end method

.method private static bG(I)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    .line 534
    :pswitch_0
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1
    const-string p0, "NOOP"

    return-object p0

    :pswitch_2
    const-string p0, "PREVIOUS_PAGE_RIGHT_COLUMN"

    return-object p0

    :pswitch_3
    const-string p0, "PREVIOUS_PAGE_FIRST"

    return-object p0

    :pswitch_4
    const-string p0, "PREVIOUS_PAGE_LAST"

    return-object p0

    :pswitch_5
    const-string p0, "CURRENT_PAGE_FIRST"

    return-object p0

    :pswitch_6
    const-string p0, "CURRENT_PAGE_LAST"

    return-object p0

    :pswitch_7
    const-string p0, "NEXT_PAGE_FIRST"

    return-object p0

    :pswitch_8
    const-string p0, "NEXT_PAGE_LEFT_COLUMN"

    return-object p0

    :pswitch_9
    const-string p0, "ALL_APPS_COLUMN"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch -0xb
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static c(Lcom/android/launcher3/CellLayout;II)[[I
    .locals 5

    .line 281
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v0

    .line 283
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result p0

    invoke-static {v1, p0}, Lcom/android/launcher3/util/g;->U(II)[[I

    move-result-object p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 286
    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 287
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 288
    invoke-virtual {v3}, Landroid/view/View;->isFocusable()Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_1

    .line 291
    :cond_0
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget v4, v4, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 292
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget v3, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    if-gez p1, :cond_1

    sub-int/2addr v4, p1

    .line 294
    aget-object v4, p0, v4

    aput v2, v4, v3

    goto :goto_1

    .line 296
    :cond_1
    aget-object v4, p0, v4

    aput v2, v4, v3

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/16 v0, 0x64

    if-gez p1, :cond_3

    .line 301
    aget-object p1, p0, v1

    aput v0, p1, p2

    goto :goto_2

    .line 303
    :cond_3
    aget-object p1, p0, p1

    aput v0, p1, p2

    :goto_2
    return-object p0
.end method

.method private static e(IIII)Z
    .locals 0

    if-ltz p0, :cond_0

    if-ge p0, p2, :cond_0

    if-ltz p1, :cond_0

    if-ge p1, p3, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static g(Lcom/android/launcher3/CellLayout;)[[I
    .locals 6

    .line 165
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v0

    .line 166
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v1

    .line 167
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result p0

    .line 168
    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->mq()Z

    move-result v2

    .line 170
    invoke-static {v1, p0}, Lcom/android/launcher3/util/g;->U(II)[[I

    move-result-object p0

    const/4 v3, 0x0

    .line 173
    :goto_0
    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 174
    invoke-virtual {v0, v3}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 175
    invoke-virtual {v4}, Landroid/view/View;->isFocusable()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 178
    :cond_0
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget v5, v5, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 179
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/CellLayout$LayoutParams;

    iget v4, v4, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    if-eqz v2, :cond_1

    sub-int v5, v1, v5

    add-int/lit8 v5, v5, -0x1

    .line 180
    :cond_1
    aget-object v5, p0, v5

    aput v3, v5, v4

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object p0
.end method

.method private static sS()I
    .locals 1

    const/4 v0, -0x6

    return v0
.end method

.method private static sT()I
    .locals 1

    const/4 v0, -0x7

    return v0
.end method
