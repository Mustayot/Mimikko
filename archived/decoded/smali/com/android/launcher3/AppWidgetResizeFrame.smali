.class public Lcom/android/launcher3/AppWidgetResizeFrame;
.super Landroid/widget/FrameLayout;
.source "AppWidgetResizeFrame.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;
.implements Lcom/android/launcher3/util/ae;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/AppWidgetResizeFrame$a;
    }
.end annotation


# static fields
.field private static final INDEX_BOTTOM:I = 0x3

.field private static final INDEX_TOP:I = 0x1

.field private static final pA:I = 0x4

.field private static final pB:I = 0x0

.field private static final pC:I = 0x2

.field private static final pv:I = 0x96

.field private static final pw:F = 0.0f

.field private static final px:F = 0.66f

.field private static final py:Landroid/graphics/Rect;

.field private static pz:[Landroid/graphics/Point;


# instance fields
.field private mDeltaX:I

.field private mDeltaY:I

.field private final pD:Lcom/android/launcher3/Launcher;

.field private final pE:Lcom/android/launcher3/accessibility/c;

.field private final pF:[Landroid/view/View;

.field private pG:Lcom/android/launcher3/LauncherAppWidgetHostView;

.field private pH:Lcom/android/launcher3/CellLayout;

.field private pI:Lcom/android/launcher3/dragndrop/DragLayer;

.field private pJ:Landroid/graphics/Rect;

.field private final pK:I

.field private final pL:I

.field private final pM:[I

.field private final pN:[I

.field private final pO:Lcom/android/launcher3/AppWidgetResizeFrame$a;

.field private final pP:Lcom/android/launcher3/AppWidgetResizeFrame$a;

.field private final pQ:Lcom/android/launcher3/AppWidgetResizeFrame$a;

.field private final pR:Lcom/android/launcher3/AppWidgetResizeFrame$a;

.field private final pS:Lcom/android/launcher3/AppWidgetResizeFrame$a;

.field private final pT:Lcom/android/launcher3/AppWidgetResizeFrame$a;

.field private pU:Z

.field private pV:Z

.field private pW:Z

.field private pX:Z

.field private pY:I

.field private pZ:I

.field private qa:I

.field private qb:I

.field private qc:I

.field private qe:I

.field private qf:I

.field private qg:I

.field private qh:I

.field private qi:I

.field private qj:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 90
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/AppWidgetResizeFrame;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 94
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/AppWidgetResizeFrame;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 98
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x4

    .line 45
    new-array p2, p2, [Landroid/view/View;

    iput-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pF:[Landroid/view/View;

    const/4 p2, 0x2

    .line 56
    new-array p3, p2, [I

    iput-object p3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pM:[I

    .line 57
    new-array p3, p2, [I

    iput-object p3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pN:[I

    .line 59
    new-instance p3, Lcom/android/launcher3/AppWidgetResizeFrame$a;

    const/4 v0, 0x0

    invoke-direct {p3, v0}, Lcom/android/launcher3/AppWidgetResizeFrame$a;-><init>(Lcom/android/launcher3/AppWidgetResizeFrame$1;)V

    iput-object p3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pO:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    .line 60
    new-instance p3, Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-direct {p3, v0}, Lcom/android/launcher3/AppWidgetResizeFrame$a;-><init>(Lcom/android/launcher3/AppWidgetResizeFrame$1;)V

    iput-object p3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pP:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    .line 62
    new-instance p3, Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-direct {p3, v0}, Lcom/android/launcher3/AppWidgetResizeFrame$a;-><init>(Lcom/android/launcher3/AppWidgetResizeFrame$1;)V

    iput-object p3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pQ:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    .line 63
    new-instance p3, Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-direct {p3, v0}, Lcom/android/launcher3/AppWidgetResizeFrame$a;-><init>(Lcom/android/launcher3/AppWidgetResizeFrame$1;)V

    iput-object p3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pR:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    .line 65
    new-instance p3, Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-direct {p3, v0}, Lcom/android/launcher3/AppWidgetResizeFrame$a;-><init>(Lcom/android/launcher3/AppWidgetResizeFrame$1;)V

    iput-object p3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pS:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    .line 66
    new-instance p3, Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-direct {p3, v0}, Lcom/android/launcher3/AppWidgetResizeFrame$a;-><init>(Lcom/android/launcher3/AppWidgetResizeFrame$1;)V

    iput-object p3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pT:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    const/4 p3, 0x0

    .line 84
    iput p3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qg:I

    .line 85
    iput p3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qh:I

    .line 100
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pD:Lcom/android/launcher3/Launcher;

    .line 101
    invoke-static {p0}, Lcom/android/launcher3/accessibility/c;->G(Landroid/view/View;)Lcom/android/launcher3/accessibility/c;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pE:Lcom/android/launcher3/accessibility/c;

    .line 103
    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p3, Lcom/android/launcher3/ba$g;->resize_frame_background_padding:I

    .line 104
    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pK:I

    .line 105
    iget p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pK:I

    mul-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pL:I

    return-void
.end method

.method private O(Z)V
    .locals 19

    move-object/from16 v0, p0

    .line 242
    iget-object v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pH:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getCellWidth()I

    move-result v1

    int-to-float v1, v1

    .line 243
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pH:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getCellHeight()I

    move-result v2

    int-to-float v2, v2

    .line 245
    iget v3, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->mDeltaX:I

    iget v4, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->qe:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    div-float/2addr v3, v1

    iget v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pZ:I

    int-to-float v1, v1

    sub-float/2addr v3, v1

    invoke-static {v3}, Lcom/android/launcher3/AppWidgetResizeFrame;->l(F)I

    move-result v13

    .line 246
    iget v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->mDeltaY:I

    iget v3, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->qf:I

    add-int/2addr v1, v3

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->qa:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Lcom/android/launcher3/AppWidgetResizeFrame;->l(F)I

    move-result v5

    if-nez p1, :cond_0

    if-nez v13, :cond_0

    if-nez v5, :cond_0

    return-void

    .line 250
    :cond_0
    iget-object v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pM:[I

    const/16 v17, 0x0

    aput v17, v1, v17

    .line 251
    iget-object v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pM:[I

    const/16 v18, 0x1

    aput v17, v1, v18

    .line 253
    iget-object v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pG:Lcom/android/launcher3/LauncherAppWidgetHostView;

    invoke-virtual {v1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 255
    iget v2, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    .line 256
    iget v3, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    .line 257
    iget-boolean v4, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tR:Z

    if-eqz v4, :cond_1

    iget v4, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tP:I

    goto :goto_0

    :cond_1
    iget v4, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    .line 258
    :goto_0
    iget-boolean v6, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tR:Z

    if-eqz v6, :cond_2

    iget v6, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tQ:I

    goto :goto_1

    :cond_2
    iget v6, v1, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    .line 262
    :goto_1
    iget-object v7, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pO:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    add-int/2addr v2, v4

    invoke-virtual {v7, v4, v2}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->set(II)V

    .line 263
    iget-object v10, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pO:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    iget-boolean v11, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pU:Z

    iget-boolean v12, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pV:Z

    iget v14, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->qb:I

    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pH:Lcom/android/launcher3/CellLayout;

    .line 264
    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getCountX()I

    move-result v15

    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pP:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    move-object/from16 v16, v2

    .line 263
    invoke-virtual/range {v10 .. v16}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->a(ZZIIILcom/android/launcher3/AppWidgetResizeFrame$a;)I

    move-result v10

    .line 265
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pP:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    iget v11, v2, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    .line 266
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pP:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {v2}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->size()I

    move-result v12

    const/4 v13, -0x1

    if-eqz v10, :cond_4

    .line 268
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pM:[I

    iget-boolean v4, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pU:Z

    if-eqz v4, :cond_3

    const/4 v4, -0x1

    goto :goto_2

    :cond_3
    const/4 v4, 0x1

    :goto_2
    aput v4, v2, v17

    .line 271
    :cond_4
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pO:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    add-int/2addr v3, v6

    invoke-virtual {v2, v6, v3}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->set(II)V

    .line 272
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pO:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    iget-boolean v3, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pW:Z

    iget-boolean v4, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pX:Z

    iget v6, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->qc:I

    iget-object v7, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pH:Lcom/android/launcher3/CellLayout;

    .line 273
    invoke-virtual {v7}, Lcom/android/launcher3/CellLayout;->getCountY()I

    move-result v7

    iget-object v8, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pP:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    .line 272
    invoke-virtual/range {v2 .. v8}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->a(ZZIIILcom/android/launcher3/AppWidgetResizeFrame$a;)I

    move-result v14

    .line 274
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pP:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    iget v15, v2, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    .line 275
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pP:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {v2}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->size()I

    move-result v8

    if-eqz v14, :cond_6

    .line 277
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pM:[I

    iget-boolean v3, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pW:Z

    if-eqz v3, :cond_5

    goto :goto_3

    :cond_5
    const/4 v13, 0x1

    :goto_3
    aput v13, v2, v18

    :cond_6
    if-nez p1, :cond_7

    if-nez v14, :cond_7

    if-nez v10, :cond_7

    return-void

    :cond_7
    if-eqz p1, :cond_8

    .line 285
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pM:[I

    iget-object v3, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pN:[I

    aget v3, v3, v17

    aput v3, v2, v17

    .line 286
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pM:[I

    iget-object v3, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pN:[I

    aget v3, v3, v18

    aput v3, v2, v18

    goto :goto_4

    .line 288
    :cond_8
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pN:[I

    iget-object v3, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pM:[I

    aget v3, v3, v17

    aput v3, v2, v17

    .line 289
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pN:[I

    iget-object v3, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pM:[I

    aget v3, v3, v18

    aput v3, v2, v18

    .line 292
    :goto_4
    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pH:Lcom/android/launcher3/CellLayout;

    iget-object v6, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pG:Lcom/android/launcher3/LauncherAppWidgetHostView;

    iget-object v7, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pM:[I

    move-object v13, v1

    move-object v1, v2

    move v2, v11

    move v3, v15

    move v4, v12

    move v5, v8

    move v9, v8

    move/from16 v8, p1

    invoke-virtual/range {v1 .. v8}, Lcom/android/launcher3/CellLayout;->a(IIIILandroid/view/View;[IZ)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 294
    iget-object v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pE:Lcom/android/launcher3/accessibility/c;

    if-eqz v1, :cond_a

    iget v1, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    if-ne v1, v12, :cond_9

    iget v1, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    if-eq v1, v9, :cond_a

    .line 295
    :cond_9
    iget-object v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pE:Lcom/android/launcher3/accessibility/c;

    iget-object v2, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pD:Lcom/android/launcher3/Launcher;

    sget v3, Lcom/android/launcher3/ba$q;->widget_resized:I

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    .line 296
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v17

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v18

    invoke-virtual {v2, v3, v4}, Lcom/android/launcher3/Launcher;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 295
    invoke-virtual {v1, v2}, Lcom/android/launcher3/accessibility/c;->c(Ljava/lang/CharSequence;)V

    .line 299
    :cond_a
    iput v11, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tP:I

    .line 300
    iput v15, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tQ:I

    .line 301
    iput v12, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    .line 302
    iput v9, v13, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    .line 303
    iget v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->qa:I

    add-int/2addr v1, v14

    iput v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->qa:I

    .line 304
    iget v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pZ:I

    add-int/2addr v1, v10

    iput v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pZ:I

    move v2, v9

    if-nez p1, :cond_b

    .line 307
    iget-object v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pG:Lcom/android/launcher3/LauncherAppWidgetHostView;

    iget-object v3, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v1, v3, v12, v2}, Lcom/android/launcher3/AppWidgetResizeFrame;->a(Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/Launcher;II)V

    .line 310
    :cond_b
    iget-object v1, v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pG:Lcom/android/launcher3/LauncherAppWidgetHostView;

    invoke-virtual {v1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->requestLayout()V

    return-void
.end method

.method public static a(Landroid/content/Context;IILandroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 5

    .line 321
    sget-object v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pz:[Landroid/graphics/Point;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 322
    invoke-static {p0}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v0

    const/4 v3, 0x2

    .line 325
    new-array v3, v3, [Landroid/graphics/Point;

    sput-object v3, Lcom/android/launcher3/AppWidgetResizeFrame;->pz:[Landroid/graphics/Point;

    .line 326
    sget-object v3, Lcom/android/launcher3/AppWidgetResizeFrame;->pz:[Landroid/graphics/Point;

    iget-object v4, v0, Lcom/android/launcher3/y;->yV:Lcom/android/launcher3/k;

    invoke-virtual {v4}, Lcom/android/launcher3/k;->ic()Landroid/graphics/Point;

    move-result-object v4

    aput-object v4, v3, v2

    .line 327
    sget-object v3, Lcom/android/launcher3/AppWidgetResizeFrame;->pz:[Landroid/graphics/Point;

    iget-object v0, v0, Lcom/android/launcher3/y;->yW:Lcom/android/launcher3/k;

    invoke-virtual {v0}, Lcom/android/launcher3/k;->ic()Landroid/graphics/Point;

    move-result-object v0

    aput-object v0, v3, v1

    :cond_0
    if-nez p3, :cond_1

    .line 331
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    .line 333
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 336
    sget-object v0, Lcom/android/launcher3/AppWidgetResizeFrame;->pz:[Landroid/graphics/Point;

    aget-object v0, v0, v2

    iget v0, v0, Landroid/graphics/Point;->x:I

    mul-int v0, v0, p1

    int-to-float v0, v0

    div-float/2addr v0, p0

    float-to-int v0, v0

    .line 337
    sget-object v3, Lcom/android/launcher3/AppWidgetResizeFrame;->pz:[Landroid/graphics/Point;

    aget-object v2, v3, v2

    iget v2, v2, Landroid/graphics/Point;->y:I

    mul-int v2, v2, p2

    int-to-float v2, v2

    div-float/2addr v2, p0

    float-to-int v2, v2

    .line 340
    sget-object v3, Lcom/android/launcher3/AppWidgetResizeFrame;->pz:[Landroid/graphics/Point;

    aget-object v3, v3, v1

    iget v3, v3, Landroid/graphics/Point;->x:I

    mul-int p1, p1, v3

    int-to-float p1, p1

    div-float/2addr p1, p0

    float-to-int p1, p1

    .line 341
    sget-object v3, Lcom/android/launcher3/AppWidgetResizeFrame;->pz:[Landroid/graphics/Point;

    aget-object v1, v3, v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    mul-int p2, p2, v1

    int-to-float p2, p2

    div-float/2addr p2, p0

    float-to-int p0, p2

    .line 342
    invoke-virtual {p3, p1, v2, v0, p0}, Landroid/graphics/Rect;->set(IIII)V

    return-object p3
.end method

.method static a(Landroid/appwidget/AppWidgetHostView;Lcom/android/launcher3/Launcher;II)V
    .locals 6

    .line 315
    sget-object v0, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    invoke-static {p1, p2, p3, v0}, Lcom/android/launcher3/AppWidgetResizeFrame;->a(Landroid/content/Context;IILandroid/graphics/Rect;)Landroid/graphics/Rect;

    .line 316
    sget-object p1, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    iget v2, p1, Landroid/graphics/Rect;->left:I

    sget-object p1, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    iget v3, p1, Landroid/graphics/Rect;->top:I

    sget-object p1, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    iget v4, p1, Landroid/graphics/Rect;->right:I

    sget-object p1, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    iget v5, p1, Landroid/graphics/Rect;->bottom:I

    const/4 v1, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/appwidget/AppWidgetHostView;->updateAppWidgetSize(Landroid/os/Bundle;IIII)V

    return-void
.end method

.method private a(Landroid/graphics/Rect;)V
    .locals 6

    .line 376
    iget-object v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pG:Lcom/android/launcher3/LauncherAppWidgetHostView;

    invoke-virtual {v0}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getScaleToFit()F

    move-result v0

    .line 378
    iget-object v1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    iget-object v2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pG:Lcom/android/launcher3/LauncherAppWidgetHostView;

    invoke-virtual {v1, v2, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->b(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 380
    iget v1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pK:I

    mul-int/lit8 v1, v1, 0x2

    .line 381
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget-object v3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pJ:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pJ:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float v2, v2, v0

    float-to-int v2, v2

    add-int/2addr v1, v2

    .line 382
    iget v2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pK:I

    mul-int/lit8 v2, v2, 0x2

    .line 383
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    iget-object v4, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pJ:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pJ:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    mul-float v3, v3, v0

    float-to-int v3, v3

    add-int/2addr v2, v3

    .line 385
    iget v3, p1, Landroid/graphics/Rect;->left:I

    iget v4, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pK:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pJ:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    mul-float v4, v4, v0

    add-float/2addr v3, v4

    float-to-int v3, v3

    .line 386
    iget v4, p1, Landroid/graphics/Rect;->top:I

    iget v5, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pK:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    iget-object v5, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pJ:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    mul-float v0, v0, v5

    add-float/2addr v4, v0

    float-to-int v0, v4

    .line 388
    iput v3, p1, Landroid/graphics/Rect;->left:I

    .line 389
    iput v0, p1, Landroid/graphics/Rect;->top:I

    .line 390
    iget v0, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->right:I

    .line 391
    iget v0, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v0, v2

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method private c(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 466
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 467
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    .line 468
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    .line 470
    invoke-virtual {p0, v0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getHitRect(Landroid/graphics/Rect;)V

    .line 471
    invoke-virtual {v0, v1, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 472
    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getLeft()I

    move-result v0

    sub-int v0, v1, v0

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getTop()I

    move-result v2

    sub-int v2, p1, v2

    invoke-virtual {p0, v0, v2}, Lcom/android/launcher3/AppWidgetResizeFrame;->f(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 473
    iput v1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qi:I

    .line 474
    iput p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qj:I

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private gP()V
    .locals 3

    .line 355
    iget-object v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pH:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getCellWidth()I

    move-result v0

    .line 356
    iget-object v1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pH:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v1}, Lcom/android/launcher3/CellLayout;->getCellHeight()I

    move-result v1

    .line 358
    iget v2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pZ:I

    mul-int v2, v2, v0

    iput v2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qe:I

    .line 359
    iget v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qa:I

    mul-int v0, v0, v1

    iput v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qf:I

    const/4 v0, 0x0

    .line 360
    iput v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->mDeltaX:I

    .line 361
    iput v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->mDeltaY:I

    .line 363
    new-instance v0, Lcom/android/launcher3/AppWidgetResizeFrame$1;

    invoke-direct {v0, p0}, Lcom/android/launcher3/AppWidgetResizeFrame$1;-><init>(Lcom/android/launcher3/AppWidgetResizeFrame;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/AppWidgetResizeFrame;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static l(F)I
    .locals 2

    .line 235
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3f28f5c3    # 0.66f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public P(Z)V
    .locals 12

    .line 395
    sget-object v0, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    invoke-direct {p0, v0}, Lcom/android/launcher3/AppWidgetResizeFrame;->a(Landroid/graphics/Rect;)V

    .line 396
    sget-object v0, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 397
    sget-object v1, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    .line 398
    sget-object v2, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    .line 399
    sget-object v3, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    const/4 v4, 0x0

    if-gez v3, :cond_0

    neg-int v5, v3

    .line 406
    iput v5, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qg:I

    goto :goto_0

    .line 408
    :cond_0
    iput v4, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qg:I

    :goto_0
    add-int v5, v3, v1

    .line 410
    iget-object v6, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v6}, Lcom/android/launcher3/dragndrop/DragLayer;->getHeight()I

    move-result v6

    if-le v5, v6, :cond_1

    .line 412
    iget-object v6, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v6}, Lcom/android/launcher3/dragndrop/DragLayer;->getHeight()I

    move-result v6

    sub-int/2addr v5, v6

    neg-int v5, v5

    iput v5, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qh:I

    goto :goto_1

    .line 414
    :cond_1
    iput v4, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qh:I

    .line 417
    :goto_1
    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x4

    const/4 v8, 0x1

    if-nez p1, :cond_3

    .line 419
    iput v0, v5, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->width:I

    .line 420
    iput v1, v5, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->height:I

    .line 421
    iput v2, v5, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->x:I

    .line 422
    iput v3, v5, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->y:I

    :goto_2
    if-ge v4, v7, :cond_2

    .line 424
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pF:[Landroid/view/View;

    aget-object p1, p1, v4

    invoke-virtual {p1, v6}, Landroid/view/View;->setAlpha(F)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 426
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->requestLayout()V

    goto :goto_4

    :cond_3
    const-string p1, "width"

    const/4 v9, 0x2

    .line 428
    new-array v10, v9, [I

    iget v11, v5, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->width:I

    aput v11, v10, v4

    aput v0, v10, v8

    invoke-static {p1, v10}, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;

    move-result-object p1

    const-string v0, "height"

    .line 429
    new-array v10, v9, [I

    iget v11, v5, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->height:I

    aput v11, v10, v4

    aput v1, v10, v8

    invoke-static {v0, v10}, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    const-string v1, "x"

    .line 431
    new-array v10, v9, [I

    iget v11, v5, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->x:I

    aput v11, v10, v4

    aput v2, v10, v8

    invoke-static {v1, v10}, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    const-string v2, "y"

    .line 432
    new-array v10, v9, [I

    iget v11, v5, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->y:I

    aput v11, v10, v4

    aput v3, v10, v8

    invoke-static {v2, v10}, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    .line 433
    new-array v3, v7, [Landroid/animation/PropertyValuesHolder;

    aput-object p1, v3, v4

    aput-object v0, v3, v8

    aput-object v1, v3, v9

    const/4 p1, 0x3

    aput-object v2, v3, p1

    .line 434
    invoke-static {v5, p0, v3}, Lcom/android/launcher3/ac;->a(Ljava/lang/Object;Landroid/view/View;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 435
    new-instance v0, Lcom/android/launcher3/AppWidgetResizeFrame$2;

    invoke-direct {v0, p0}, Lcom/android/launcher3/AppWidgetResizeFrame$2;-><init>(Lcom/android/launcher3/AppWidgetResizeFrame;)V

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 440
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v0

    .line 441
    invoke-virtual {v0, p1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    const/4 p1, 0x0

    :goto_3
    if-ge p1, v7, :cond_4

    .line 443
    iget-object v1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pF:[Landroid/view/View;

    aget-object v1, v1, p1

    sget-object v2, Lcom/android/launcher3/AppWidgetResizeFrame;->ALPHA:Landroid/util/Property;

    new-array v3, v8, [F

    aput v6, v3, v4

    invoke-static {v1, v2, v3}, Lcom/android/launcher3/ac;->a(Landroid/view/View;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_4
    const-wide/16 v1, 0x96

    .line 446
    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 447
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 450
    :goto_4
    invoke-virtual {p0, v8}, Lcom/android/launcher3/AppWidgetResizeFrame;->setFocusableInTouchMode(Z)V

    .line 451
    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->requestFocus()Z

    return-void
.end method

.method public d(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 483
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 484
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    .line 485
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 491
    :pswitch_0
    iget p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qi:I

    sub-int/2addr v1, p1

    iget p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qj:I

    sub-int/2addr v2, p1

    invoke-virtual {p0, v1, v2}, Lcom/android/launcher3/AppWidgetResizeFrame;->g(II)V

    goto :goto_0

    .line 495
    :pswitch_1
    iget p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qi:I

    sub-int/2addr v1, p1

    iget p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qj:I

    sub-int/2addr v2, p1

    invoke-virtual {p0, v1, v2}, Lcom/android/launcher3/AppWidgetResizeFrame;->g(II)V

    .line 496
    invoke-direct {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->gP()V

    const/4 p1, 0x0

    .line 497
    iput p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qj:I

    iput p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qi:I

    goto :goto_0

    .line 489
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/android/launcher3/AppWidgetResizeFrame;->c(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :goto_0
    const/4 p1, 0x1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public e(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 505
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/android/launcher3/AppWidgetResizeFrame;->c(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public f(II)Z
    .locals 7

    .line 155
    iget v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pY:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 156
    :goto_0
    iget v3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pY:I

    const/4 v4, 0x2

    and-int/2addr v3, v4

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    .line 158
    :goto_1
    iget v5, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pL:I

    if-ge p1, v5, :cond_2

    if-eqz v0, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    :goto_2
    iput-boolean v5, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pU:Z

    .line 159
    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getWidth()I

    move-result v5

    iget v6, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pL:I

    sub-int/2addr v5, v6

    if-le p1, v5, :cond_3

    if-eqz v0, :cond_3

    const/4 p1, 0x1

    goto :goto_3

    :cond_3
    const/4 p1, 0x0

    :goto_3
    iput-boolean p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pV:Z

    .line 160
    iget p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pL:I

    iget v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qg:I

    add-int/2addr p1, v0

    if-ge p2, p1, :cond_4

    if-eqz v3, :cond_4

    const/4 p1, 0x1

    goto :goto_4

    :cond_4
    const/4 p1, 0x0

    :goto_4
    iput-boolean p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pW:Z

    .line 161
    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getHeight()I

    move-result p1

    iget v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pL:I

    sub-int/2addr p1, v0

    iget v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qh:I

    add-int/2addr p1, v0

    if-le p2, p1, :cond_5

    if-eqz v3, :cond_5

    const/4 p1, 0x1

    goto :goto_5

    :cond_5
    const/4 p1, 0x0

    :goto_5
    iput-boolean p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pX:Z

    .line 164
    iget-boolean p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pU:Z

    if-nez p1, :cond_7

    iget-boolean p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pV:Z

    if-nez p1, :cond_7

    iget-boolean p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pW:Z

    if-nez p1, :cond_7

    iget-boolean p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pX:Z

    if-eqz p1, :cond_6

    goto :goto_6

    :cond_6
    const/4 p1, 0x0

    goto :goto_7

    :cond_7
    :goto_6
    const/4 p1, 0x1

    :goto_7
    if-eqz p1, :cond_c

    .line 168
    iget-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pF:[Landroid/view/View;

    aget-object p2, p2, v2

    iget-boolean v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pU:Z

    const/4 v3, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v0, :cond_8

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_8

    :cond_8
    const/4 v0, 0x0

    :goto_8
    invoke-virtual {p2, v0}, Landroid/view/View;->setAlpha(F)V

    .line 169
    iget-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pF:[Landroid/view/View;

    aget-object p2, p2, v4

    iget-boolean v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pV:Z

    if-eqz v0, :cond_9

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_9

    :cond_9
    const/4 v0, 0x0

    :goto_9
    invoke-virtual {p2, v0}, Landroid/view/View;->setAlpha(F)V

    .line 170
    iget-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pF:[Landroid/view/View;

    aget-object p2, p2, v1

    iget-boolean v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pW:Z

    if-eqz v0, :cond_a

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_a

    :cond_a
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {p2, v0}, Landroid/view/View;->setAlpha(F)V

    .line 171
    iget-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pF:[Landroid/view/View;

    const/4 v0, 0x3

    aget-object p2, p2, v0

    iget-boolean v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pX:Z

    if-eqz v0, :cond_b

    const/high16 v3, 0x3f800000    # 1.0f

    :cond_b
    invoke-virtual {p2, v3}, Landroid/view/View;->setAlpha(F)V

    .line 174
    :cond_c
    iget-boolean p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pU:Z

    if-eqz p2, :cond_d

    .line 175
    iget-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pQ:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getLeft()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getWidth()I

    move-result v1

    iget v3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pL:I

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v1, v3

    invoke-virtual {p2, v0, v1}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->set(II)V

    goto :goto_b

    .line 176
    :cond_d
    iget-boolean p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pV:Z

    if-eqz p2, :cond_e

    .line 177
    iget-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pQ:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    iget v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pL:I

    mul-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v1}, Lcom/android/launcher3/dragndrop/DragLayer;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getRight()I

    move-result v3

    sub-int/2addr v1, v3

    invoke-virtual {p2, v0, v1}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->set(II)V

    goto :goto_b

    .line 179
    :cond_e
    iget-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pQ:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {p2, v2, v2}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->set(II)V

    .line 181
    :goto_b
    iget-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pR:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getRight()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->set(II)V

    .line 183
    iget-boolean p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pW:Z

    if-eqz p2, :cond_f

    .line 184
    iget-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pS:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getTop()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getHeight()I

    move-result v1

    iget v2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pL:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    invoke-virtual {p2, v0, v1}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->set(II)V

    goto :goto_c

    .line 185
    :cond_f
    iget-boolean p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pX:Z

    if-eqz p2, :cond_10

    .line 186
    iget-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pS:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    iget v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pL:I

    mul-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {v1}, Lcom/android/launcher3/dragndrop/DragLayer;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getBottom()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p2, v0, v1}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->set(II)V

    goto :goto_c

    .line 188
    :cond_10
    iget-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pS:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {p2, v2, v2}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->set(II)V

    .line 190
    :goto_c
    iget-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pT:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getTop()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getBottom()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->set(II)V

    return p1
.end method

.method public g(II)V
    .locals 5

    .line 199
    iget-object v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pQ:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->L(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->mDeltaX:I

    .line 200
    iget-object v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pS:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {v0, p2}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->L(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->mDeltaY:I

    .line 202
    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;

    .line 203
    iget-object v1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pQ:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->L(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->mDeltaX:I

    .line 204
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pR:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    iget-boolean v1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pU:Z

    iget-boolean v2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pV:Z

    iget v3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->mDeltaX:I

    iget-object v4, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pO:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {p1, v1, v2, v3, v4}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->a(ZZILcom/android/launcher3/AppWidgetResizeFrame$a;)V

    .line 205
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pO:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    iget p1, p1, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    iput p1, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->x:I

    .line 206
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pO:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {p1}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->size()I

    move-result p1

    iput p1, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->width:I

    .line 208
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pS:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->L(I)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->mDeltaY:I

    .line 209
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pT:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    iget-boolean p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pW:Z

    iget-boolean v1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pX:Z

    iget v2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->mDeltaY:I

    iget-object v3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pO:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {p1, p2, v1, v2, v3}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->a(ZZILcom/android/launcher3/AppWidgetResizeFrame$a;)V

    .line 210
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pO:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    iget p1, p1, Lcom/android/launcher3/AppWidgetResizeFrame$a;->start:I

    iput p1, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->y:I

    .line 211
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pO:Lcom/android/launcher3/AppWidgetResizeFrame$a;

    invoke-virtual {p1}, Lcom/android/launcher3/AppWidgetResizeFrame$a;->size()I

    move-result p1

    iput p1, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->height:I

    const/4 p1, 0x0

    .line 213
    invoke-direct {p0, p1}, Lcom/android/launcher3/AppWidgetResizeFrame;->O(Z)V

    .line 217
    sget-object p1, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    invoke-direct {p0, p1}, Lcom/android/launcher3/AppWidgetResizeFrame;->a(Landroid/graphics/Rect;)V

    .line 218
    iget-boolean p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pU:Z

    if-eqz p1, :cond_0

    .line 219
    sget-object p1, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    sget-object p2, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->left:I

    add-int/2addr p1, p2

    iget p2, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->x:I

    sub-int/2addr p1, p2

    iput p1, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->width:I

    .line 221
    :cond_0
    iget-boolean p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pW:Z

    if-eqz p1, :cond_1

    .line 222
    sget-object p1, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    sget-object p2, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->top:I

    add-int/2addr p1, p2

    iget p2, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->y:I

    sub-int/2addr p1, p2

    iput p1, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->height:I

    .line 224
    :cond_1
    iget-boolean p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pV:Z

    if-eqz p1, :cond_2

    .line 225
    sget-object p1, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    iput p1, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->x:I

    .line 227
    :cond_2
    iget-boolean p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pX:Z

    if-eqz p1, :cond_3

    .line 228
    sget-object p1, Lcom/android/launcher3/AppWidgetResizeFrame;->py:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    iput p1, v0, Lcom/android/launcher3/dragndrop/DragLayer$LayoutParams;->y:I

    .line 231
    :cond_3
    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->requestLayout()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 348
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    const/4 v0, 0x1

    .line 351
    invoke-direct {p0, v0}, Lcom/android/launcher3/AppWidgetResizeFrame;->O(Z)V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 3

    .line 110
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    .line 113
    iget-object v1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pF:[Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 457
    invoke-static {p2}, Lcom/android/launcher3/util/g;->bE(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 458
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragLayer;->pu()V

    .line 459
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pG:Lcom/android/launcher3/LauncherAppWidgetHostView;

    invoke-virtual {p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->requestFocus()Z

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setupForWidget(Lcom/android/launcher3/LauncherAppWidgetHostView;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/dragndrop/DragLayer;)V
    .locals 1

    .line 119
    iput-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pH:Lcom/android/launcher3/CellLayout;

    .line 120
    iput-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pG:Lcom/android/launcher3/LauncherAppWidgetHostView;

    .line 122
    invoke-virtual {p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    .line 123
    iget v0, p2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->resizeMode:I

    iput v0, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pY:I

    .line 124
    iput-object p3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pI:Lcom/android/launcher3/dragndrop/DragLayer;

    .line 126
    iget p3, p2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zf:I

    iput p3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qb:I

    .line 127
    iget p3, p2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zg:I

    iput p3, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->qc:I

    .line 129
    iget-boolean p2, p2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->Cs:Z

    if-nez p2, :cond_0

    .line 130
    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 131
    invoke-virtual {p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    const/4 p3, 0x0

    .line 130
    invoke-static {p2, p1, p3}, Landroid/appwidget/AppWidgetHostView;->getDefaultPaddingForWidget(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pJ:Landroid/graphics/Rect;

    goto :goto_0

    .line 133
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 134
    sget p2, Lcom/android/launcher3/ba$g;->default_widget_padding:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    .line 135
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2, p1, p1, p1, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pJ:Landroid/graphics/Rect;

    .line 138
    :goto_0
    iget p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pY:I

    const/4 p2, 0x1

    const/16 p3, 0x8

    if-ne p1, p2, :cond_1

    .line 139
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pF:[Landroid/view/View;

    aget-object p1, p1, p2

    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    .line 140
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pF:[Landroid/view/View;

    const/4 p2, 0x3

    aget-object p1, p1, p2

    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 141
    :cond_1
    iget p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pY:I

    const/4 p2, 0x2

    if-ne p1, p2, :cond_2

    .line 142
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pF:[Landroid/view/View;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    .line 143
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pF:[Landroid/view/View;

    aget-object p1, p1, p2

    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    .line 149
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pH:Lcom/android/launcher3/CellLayout;

    iget-object p2, p0, Lcom/android/launcher3/AppWidgetResizeFrame;->pG:Lcom/android/launcher3/LauncherAppWidgetHostView;

    invoke-virtual {p1, p2}, Lcom/android/launcher3/CellLayout;->c(Landroid/view/View;)V

    .line 151
    invoke-virtual {p0, p0}, Lcom/android/launcher3/AppWidgetResizeFrame;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method
