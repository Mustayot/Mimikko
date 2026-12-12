.class Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "AllBangumPageFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic cvr:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;

.field cvs:I

.field cvt:I

.field cvu:I

.field cvv:I

.field mContext:Landroid/content/Context;

.field mPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Landroid/content/Context;)V
    .locals 0

    .line 348
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvr:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 342
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    .line 349
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mContext:Landroid/content/Context;

    .line 350
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 351
    sget p2, Ldef/bak$g;->common_text_size_normal:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvs:I

    .line 352
    sget p2, Ldef/bak$g;->common_text_size_small:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvt:I

    .line 353
    sget p2, Ldef/bak$g;->all_bangumi_list_time_line_offset:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvu:I

    .line 354
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mContext:Landroid/content/Context;

    const/high16 p2, 0x40a00000    # 5.0f

    invoke-static {p1, p2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvv:I

    .line 355
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->XP()V

    return-void
.end method

.method private XP()V
    .locals 3

    .line 364
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    .line 365
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 366
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 367
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 368
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mContext:Landroid/content/Context;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 369
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method public amR()V
    .locals 0

    .line 360
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->XP()V

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 8

    .line 375
    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;->onDraw(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V

    .line 376
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvr:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;

    invoke-static {p3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->b(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    move-result-object p3

    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->aut()I

    move-result p3

    if-nez p3, :cond_0

    return-void

    .line 380
    :cond_0
    iget p3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvu:I

    int-to-float v1, p3

    const/4 v2, 0x0

    iget p3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvu:I

    int-to-float v3, p3

    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getHeight()I

    move-result p3

    int-to-float v4, p3

    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 381
    invoke-virtual {p2}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result p3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvr:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->b(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->getItemCount()I

    move-result v0

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_3

    .line 383
    invoke-virtual {p2, v0}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 384
    invoke-virtual {p2, v1}, Landroid/support/v7/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I

    move-result v2

    .line 385
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvr:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;

    invoke-static {v3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->b(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/common/bean/a;

    .line 386
    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v3

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    add-float/2addr v3, v1

    float-to-int v1, v3

    .line 387
    iget v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvu:I

    int-to-float v3, v3

    int-to-float v1, v1

    iget v4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvv:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    if-eqz v2, :cond_2

    .line 388
    invoke-virtual {v2}, Lcom/mimikko/common/bean/a;->Xt()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 391
    :cond_1
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvs:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 392
    invoke-virtual {v2}, Lcom/mimikko/common/bean/a;->Xt()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 393
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    float-to-int v4, v4

    .line 394
    iget v5, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvu:I

    sub-int/2addr v5, v4

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    .line 395
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Paint$FontMetrics;->descent:F

    sub-float v6, v1, v6

    .line 396
    iget-object v7, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v5, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 398
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    iget v6, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->cvt:I

    int-to-float v6, v6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 399
    invoke-virtual {v2}, Lcom/mimikko/common/bean/a;->getSource()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    int-to-float v3, v4

    add-float/2addr v5, v3

    .line 401
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    float-to-int v3, v3

    int-to-float v3, v3

    sub-float/2addr v5, v3

    .line 402
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    .line 404
    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr v1, v3

    float-to-int v1, v1

    int-to-float v1, v1

    .line 405
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v5, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method
