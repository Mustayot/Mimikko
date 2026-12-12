.class Lcom/mimikko/user/function/award/MyAwardActivity$a;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "MyAwardActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/award/MyAwardActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private cBo:I

.field private dmb:I

.field private dmc:I

.field private dmd:I

.field private dme:F

.field private dmf:I

.field private dmg:Landroid/graphics/drawable/Drawable;

.field private dmh:Landroid/graphics/drawable/Drawable;

.field private dmi:Landroid/graphics/drawable/Drawable;

.field private dmj:I

.field private dmk:Landroid/graphics/PorterDuffXfermode;

.field final synthetic dml:Lcom/mimikko/user/function/award/MyAwardActivity;

.field private mPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Lcom/mimikko/user/function/award/MyAwardActivity;Landroid/content/Context;)V
    .locals 4

    .line 346
    iput-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dml:Lcom/mimikko/user/function/award/MyAwardActivity;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 347
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 348
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->avd()Z

    move-result v1

    .line 349
    invoke-virtual {p1}, Lcom/mimikko/user/function/award/MyAwardActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-static {v2, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    iput v2, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->cBo:I

    .line 350
    invoke-virtual {p1}, Lcom/mimikko/user/function/award/MyAwardActivity;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v2, 0x41c80000    # 25.0f

    invoke-static {p1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmb:I

    if-eqz v1, :cond_0

    .line 351
    sget p1, Lcom/mimikko/user/b$f;->color_reward_progress_not_complete_custom:I

    .line 352
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    goto :goto_0

    :cond_0
    sget p1, Lcom/mimikko/user/b$f;->color_reward_progress_not_complete:I

    .line 353
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    :goto_0
    iput p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmc:I

    .line 354
    sget p1, Lcom/mimikko/user/b$f;->color_reward_progress_complete:I

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmd:I

    const/high16 p1, 0x41200000    # 10.0f

    .line 355
    invoke-static {p2, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmf:I

    const/high16 p1, 0x40a00000    # 5.0f

    .line 356
    invoke-static {p2, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dme:F

    .line 357
    sget p1, Lcom/mimikko/user/b$h;->ic_my_reward_unexchanged_16dp:I

    invoke-static {p2, p1}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmg:Landroid/graphics/drawable/Drawable;

    .line 358
    sget p1, Lcom/mimikko/user/b$h;->ic_my_reward_exchanged_16dp:I

    invoke-static {p2, p1}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmh:Landroid/graphics/drawable/Drawable;

    .line 359
    iget-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmg:Landroid/graphics/drawable/Drawable;

    const/4 p2, -0x1

    invoke-static {p1, p2}, Ldef/bhs;->c(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmi:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1

    .line 361
    iget-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmg:Landroid/graphics/drawable/Drawable;

    .line 363
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p2

    invoke-virtual {p2}, Ldef/bja;->getSkinThemeColor()I

    move-result p2

    .line 362
    invoke-static {p1, p2}, Ldef/bhs;->c(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmg:Landroid/graphics/drawable/Drawable;

    .line 366
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/user/function/award/MyAwardActivity$a;->XP()V

    return-void
.end method

.method private XP()V
    .locals 2

    .line 374
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmk:Landroid/graphics/PorterDuffXfermode;

    .line 375
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    .line 376
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 377
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 378
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmc:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private a(Landroid/support/v7/widget/RecyclerView;Landroid/view/View;)I
    .locals 2

    .line 486
    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object p2

    .line 487
    instance-of v0, p2, Lcom/mimikko/user/function/award/c$b;

    if-eqz v0, :cond_0

    .line 488
    check-cast p2, Lcom/mimikko/user/function/award/c$b;

    iget-object v0, p2, Lcom/mimikko/user/function/award/c$b;->dms:Landroid/support/v7/widget/AppCompatImageView;

    .line 489
    iget-object p2, p2, Lcom/mimikko/user/function/award/c$b;->chw:Landroid/widget/TextView;

    .line 490
    invoke-virtual {v0}, Landroid/widget/ImageView;->getBottom()I

    move-result v0

    .line 491
    invoke-virtual {p2}, Landroid/widget/TextView;->getTop()I

    move-result p2

    int-to-float v1, v0

    sub-int/2addr p2, v0

    int-to-float p2, p2

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float p2, p2, v0

    add-float/2addr v1, p2

    .line 492
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getPaddingTop()I

    move-result p1

    int-to-float p1, p1

    add-float/2addr v1, p1

    float-to-int p1, v1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private a(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;II)V
    .locals 3

    .line 557
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 558
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    .line 559
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/4 v2, 0x0

    .line 560
    invoke-virtual {p2, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 561
    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p3, v0

    int-to-float p3, p3

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr p4, v1

    int-to-float p4, p4

    invoke-virtual {p1, p3, p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 562
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 563
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private b(Landroid/support/v7/widget/RecyclerView;)I
    .locals 10

    .line 506
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dml:Lcom/mimikko/user/function/award/MyAwardActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/award/MyAwardActivity;->a(Lcom/mimikko/user/function/award/MyAwardActivity;)Lcom/mimikko/user/function/award/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/user/function/award/c;->getItemCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 508
    iget v1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmj:I

    move v2, v0

    :goto_0
    const/4 v3, 0x0

    if-ltz v2, :cond_2

    .line 510
    invoke-direct {p0, v2}, Lcom/mimikko/user/function/award/MyAwardActivity$a;->oR(I)I

    move-result v4

    .line 511
    iget v5, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmj:I

    if-lt v5, v4, :cond_1

    if-eq v2, v0, :cond_0

    .line 514
    iget v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmj:I

    sub-int v1, v0, v4

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_2
    const/4 v2, -0x1

    .line 524
    :goto_1
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/high16 v4, -0x80000000

    const/high16 v5, -0x80000000

    const/4 v6, 0x0

    :goto_2
    if-ltz v0, :cond_7

    .line 525
    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 526
    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v7

    .line 527
    invoke-virtual {p1, v6}, Landroid/support/v7/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I

    move-result v8

    if-ge v8, v2, :cond_3

    .line 529
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getWidth()I

    move-result v5

    goto :goto_4

    :cond_3
    if-ne v8, v2, :cond_4

    .line 532
    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v0

    goto :goto_4

    :cond_4
    if-nez v0, :cond_6

    add-int/lit8 v9, v8, -0x1

    if-ne v9, v2, :cond_6

    if-nez v8, :cond_5

    .line 537
    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v5

    iget v6, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmb:I

    sub-int/2addr v5, v6

    goto :goto_3

    .line 539
    :cond_5
    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v5

    iget v8, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->cBo:I

    sub-int/2addr v5, v8

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v5, v6

    :cond_6
    :goto_3
    add-int/lit8 v0, v0, -0x1

    move v6, v7

    goto :goto_2

    :cond_7
    move v7, v6

    :goto_4
    if-eq v5, v4, :cond_9

    if-lez v1, :cond_9

    if-gez v2, :cond_8

    .line 545
    iget v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmb:I

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v0, v7

    iget v2, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmf:I

    sub-int/2addr v0, v2

    mul-int v0, v0, v1

    .line 546
    invoke-direct {p0, v3}, Lcom/mimikko/user/function/award/MyAwardActivity$a;->oR(I)I

    move-result v1

    div-int/2addr v0, v1

    add-int/2addr v5, v0

    goto :goto_5

    .line 548
    :cond_8
    iget v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmf:I

    add-int/2addr v5, v0

    .line 549
    iget v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->cBo:I

    add-int/2addr v0, v7

    iget v4, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmf:I

    mul-int/lit8 v4, v4, 0x2

    sub-int/2addr v0, v4

    mul-int v0, v0, v1

    add-int/lit8 v1, v2, 0x1

    .line 550
    invoke-direct {p0, v1}, Lcom/mimikko/user/function/award/MyAwardActivity$a;->oR(I)I

    move-result v1

    invoke-direct {p0, v2}, Lcom/mimikko/user/function/award/MyAwardActivity$a;->oR(I)I

    move-result v2

    sub-int/2addr v1, v2

    div-int/2addr v0, v1

    add-int/2addr v5, v0

    .line 553
    :cond_9
    :goto_5
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getWidth()I

    move-result p1

    invoke-static {v5, v3, p1}, Ldef/bha;->c(III)I

    move-result p1

    return p1
.end method

.method private oR(I)I
    .locals 1

    .line 498
    iget-object v0, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dml:Lcom/mimikko/user/function/award/MyAwardActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/award/MyAwardActivity;->a(Lcom/mimikko/user/function/award/MyAwardActivity;)Lcom/mimikko/user/function/award/c;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/award/c;->oT(I)Lcom/mimikko/user/function/award/e;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 502
    :cond_0
    iget p1, p1, Lcom/mimikko/user/function/award/e;->progress:I

    return p1
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 0

    .line 472
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;->getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V

    .line 473
    invoke-virtual {p3}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result p4

    if-nez p4, :cond_0

    return-void

    .line 477
    :cond_0
    invoke-virtual {p3, p2}, Landroid/support/v7/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_1

    .line 479
    iget p2, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmb:I

    invoke-virtual {p1, p2, p3, p3, p3}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 481
    :cond_1
    iget p2, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->cBo:I

    invoke-virtual {p1, p2, p3, p3, p3}, Landroid/graphics/Rect;->set(IIII)V

    :goto_0
    return-void
.end method

.method public oQ(I)V
    .locals 0

    .line 370
    iput p1, p0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmj:I

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    .line 384
    invoke-virtual/range {p2 .. p2}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v10

    if-nez v10, :cond_0

    return-void

    .line 390
    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroid/support/v7/widget/RecyclerView;->getMeasuredWidth()I

    move-result v1

    .line 395
    iget v2, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dme:F

    float-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v11, v2, v4

    .line 396
    new-instance v13, Landroid/graphics/RectF;

    invoke-direct {v13}, Landroid/graphics/RectF;-><init>()V

    const/4 v14, 0x0

    .line 397
    invoke-virtual {v9, v14}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 398
    invoke-virtual {v9, v2}, Landroid/support/v7/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v15

    .line 399
    invoke-direct {v0, v9, v2}, Lcom/mimikko/user/function/award/MyAwardActivity$a;->a(Landroid/support/v7/widget/RecyclerView;Landroid/view/View;)I

    move-result v7

    int-to-float v6, v7

    .line 400
    iget v3, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dme:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float v3, v6, v3

    float-to-int v3, v3

    .line 401
    iget v5, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dme:F

    div-float/2addr v5, v4

    add-float/2addr v5, v6

    float-to-int v4, v5

    if-nez v15, :cond_1

    .line 403
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    .line 404
    iget v5, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmb:I

    sub-int/2addr v2, v5

    move v5, v2

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    :goto_0
    add-int/lit8 v2, v10, -0x1

    .line 407
    invoke-virtual {v9, v2}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 408
    invoke-virtual {v9, v2}, Landroid/support/v7/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v14

    .line 409
    invoke-virtual/range {p2 .. p2}, Landroid/support/v7/widget/RecyclerView;->getAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Landroid/support/v7/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v17

    const/16 v18, 0x1

    move/from16 v19, v1

    add-int/lit8 v1, v17, -0x1

    if-ne v14, v1, :cond_2

    .line 410
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget v2, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmf:I

    add-int/2addr v1, v2

    goto :goto_1

    :cond_2
    move/from16 v1, v19

    .line 412
    :goto_1
    iget-object v2, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    const/high16 v14, -0x1000000

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v14, v5

    int-to-float v3, v3

    int-to-float v2, v1

    int-to-float v4, v4

    .line 413
    iget-object v1, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    const/16 v17, 0x1f

    move-object/from16 v19, v1

    move-object/from16 v1, p1

    move/from16 v20, v2

    move v2, v14

    move/from16 v21, v3

    move/from16 v22, v4

    move/from16 v4, v20

    move/from16 v23, v5

    move/from16 v5, v22

    move-wide/from16 v24, v11

    move v11, v6

    move-object/from16 v6, v19

    move v12, v7

    move/from16 v7, v17

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;I)I

    move-result v7

    const/4 v6, 0x0

    .line 414
    invoke-virtual {v8, v6, v6, v6, v6}, Landroid/graphics/Canvas;->drawARGB(IIII)V

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v10, :cond_3

    .line 416
    invoke-virtual {v9, v1}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 417
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v3

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v3, v2

    int-to-float v2, v3

    .line 419
    iget v3, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmf:I

    int-to-float v3, v3

    iget-object v4, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v2, v11, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 421
    :cond_3
    iget-object v1, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmk:Landroid/graphics/PorterDuffXfermode;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 422
    iget-object v1, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmc:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    if-nez v15, :cond_5

    move/from16 v5, v23

    if-lez v5, :cond_4

    .line 424
    iget v1, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dme:F

    add-float/2addr v1, v14

    move/from16 v4, v21

    move/from16 v3, v22

    invoke-virtual {v13, v14, v4, v1, v3}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v14, 0x42b40000    # 90.0f

    const/high16 v16, 0x43340000    # 180.0f

    const/16 v17, 0x1

    .line 425
    iget-object v2, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move-object/from16 v19, v2

    move-object v2, v13

    move/from16 v21, v3

    move v3, v14

    move v14, v4

    move/from16 v4, v16

    move/from16 v26, v5

    move/from16 v5, v17

    const/16 v16, 0x0

    move-object/from16 v6, v19

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    move/from16 v2, v26

    int-to-double v1, v2

    .line 426
    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    add-double v1, v1, v24

    double-to-int v5, v1

    move v6, v5

    goto :goto_4

    :cond_4
    move v2, v5

    move/from16 v14, v21

    move/from16 v21, v22

    goto :goto_3

    :cond_5
    move/from16 v14, v21

    move/from16 v21, v22

    move/from16 v2, v23

    :goto_3
    const/16 v16, 0x0

    move v6, v2

    :goto_4
    int-to-float v5, v6

    .line 428
    iget-object v4, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v5

    move v3, v14

    move-object/from16 v17, v4

    move/from16 v4, v20

    move/from16 v19, v5

    move/from16 v5, v21

    move/from16 v27, v12

    move v12, v6

    move-object/from16 v6, v17

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 430
    iget-object v1, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 431
    invoke-virtual {v8, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    if-nez v15, :cond_6

    if-lez v12, :cond_6

    .line 433
    iget v1, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmj:I

    if-lez v1, :cond_6

    .line 434
    iget-object v1, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmd:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x42b40000    # 90.0f

    const/high16 v4, 0x43340000    # 180.0f

    const/4 v5, 0x1

    .line 435
    iget-object v6, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move-object v2, v13

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 440
    :cond_6
    invoke-direct {v0, v9}, Lcom/mimikko/user/function/award/MyAwardActivity$a;->b(Landroid/support/v7/widget/RecyclerView;)I

    move-result v1

    const-string v2, "MyAwardActivity"

    .line 441
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " startCompleteLineX = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " stopCompleteLineX = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-le v1, v12, :cond_7

    .line 444
    iget-object v2, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    iget v3, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmd:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v4, v1

    .line 445
    iget-object v6, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v2, v19

    move v3, v14

    move/from16 v5, v21

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_7
    const/4 v1, 0x0

    :goto_5
    if-ge v1, v10, :cond_c

    .line 450
    invoke-virtual {v9, v1}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 451
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v3

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    .line 453
    invoke-virtual {v9, v2}, Landroid/support/v7/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v2

    .line 454
    iget-object v4, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dml:Lcom/mimikko/user/function/award/MyAwardActivity;

    invoke-static {v4}, Lcom/mimikko/user/function/award/MyAwardActivity;->a(Lcom/mimikko/user/function/award/MyAwardActivity;)Lcom/mimikko/user/function/award/c;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/mimikko/user/function/award/c;->oT(I)Lcom/mimikko/user/function/award/e;

    move-result-object v2

    .line 455
    iget v4, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmj:I

    iget v5, v2, Lcom/mimikko/user/function/award/e;->progress:I

    if-lt v4, v5, :cond_8

    const/4 v4, 0x1

    goto :goto_6

    :cond_8
    const/4 v4, 0x0

    :goto_6
    if-eqz v4, :cond_a

    .line 456
    iget-boolean v2, v2, Lcom/mimikko/user/function/award/e;->exchanged:Z

    if-eqz v2, :cond_9

    iget-object v2, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmh:Landroid/graphics/drawable/Drawable;

    goto :goto_7

    :cond_9
    iget-object v2, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmi:Landroid/graphics/drawable/Drawable;

    goto :goto_7

    :cond_a
    iget-object v2, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmg:Landroid/graphics/drawable/Drawable;

    .line 459
    :goto_7
    iget-object v5, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    if-eqz v4, :cond_b

    iget v4, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmd:I

    goto :goto_8

    :cond_b
    iget v4, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmc:I

    :goto_8
    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v4, v3

    .line 460
    iget v5, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->dmf:I

    int-to-float v5, v5

    iget-object v6, v0, Lcom/mimikko/user/function/award/MyAwardActivity$a;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v4, v11, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    move/from16 v4, v27

    .line 461
    invoke-direct {v0, v8, v2, v3, v4}, Lcom/mimikko/user/function/award/MyAwardActivity$a;->a(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_c
    return-void
.end method

.method public onDrawOver(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 0

    .line 467
    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;->onDrawOver(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V

    return-void
.end method
