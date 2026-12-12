.class Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "ReSignCalendarView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;",
        ">;"
    }
.end annotation


# instance fields
.field private bXn:I

.field final synthetic bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;)V
    .locals 0

    .line 380
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    .line 381
    sget p1, Ldef/auu$l;->item_resign_date:I

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    const/4 p1, 0x5

    .line 378
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->bXn:I

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;)V
    .locals 9

    .line 420
    sget v0, Ldef/auu$i;->tv_date:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 421
    sget v1, Ldef/auu$i;->iv_status:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 422
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->acu()I

    move-result v2

    rem-int/lit8 v2, v2, 0x64

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 423
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    .line 424
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v3

    invoke-virtual {v3}, Ldef/bja;->avd()Z

    move-result v3

    .line 425
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->getStatus()I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-ne v4, v5, :cond_1

    .line 426
    iget-object p1, p1, Lcom/chad/library/adapter/base/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1, v7}, Landroid/view/View;->setClickable(Z)V

    .line 427
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 428
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    if-eqz v3, :cond_0

    sget p2, Ldef/auu$f;->textColorBlackTint_custom:I

    goto :goto_0

    :cond_0
    sget p2, Ldef/auu$f;->textColorBlackTint:I

    :goto_0
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 430
    sget p1, Ldef/auu$h;->ic_right_8dp:I

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 431
    invoke-static {v1, v2}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    goto :goto_3

    .line 432
    :cond_1
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->getStatus()I

    move-result v4

    const/4 v8, 0x2

    if-ne v4, v8, :cond_2

    .line 433
    iget-object p1, p1, Lcom/chad/library/adapter/base/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1, v5}, Landroid/view/View;->setClickable(Z)V

    .line 434
    sget p1, Ldef/auu$h;->replenish_item_bg:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 435
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    const p2, 0x106000b

    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 436
    invoke-static {v0, v2}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 437
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_3

    .line 438
    :cond_2
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;->getStatus()I

    move-result p2

    const/4 v4, 0x3

    if-ne p2, v4, :cond_4

    .line 439
    iget-object p1, p1, Lcom/chad/library/adapter/base/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1, v7}, Landroid/view/View;->setClickable(Z)V

    .line 440
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    if-eqz v3, :cond_3

    sget p2, Ldef/auu$f;->textColorGray_custom:I

    goto :goto_1

    :cond_3
    sget p2, Ldef/auu$f;->textColorGray:I

    :goto_1
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 442
    sget p1, Ldef/auu$h;->ic_wrong_8dp:I

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 443
    invoke-static {v1, v2}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    goto :goto_3

    .line 445
    :cond_4
    iget-object p1, p1, Lcom/chad/library/adapter/base/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1, v7}, Landroid/view/View;->setClickable(Z)V

    .line 446
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    if-eqz v3, :cond_5

    sget p2, Ldef/auu$f;->textColorGray_custom:I

    goto :goto_2

    :cond_5
    sget p2, Ldef/auu$f;->textColorGray:I

    :goto_2
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 448
    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_3
    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 376
    check-cast p2, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;)V

    return-void
.end method

.method public jZ(I)V
    .locals 0

    .line 385
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->bXn:I

    return-void
.end method

.method protected onCreateDefViewHolder(Landroid/view/ViewGroup;I)Lcom/chad/library/adapter/base/BaseViewHolder;
    .locals 9

    .line 390
    invoke-super {p0, p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->onCreateDefViewHolder(Landroid/view/ViewGroup;I)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    .line 391
    iget p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->bXn:I

    int-to-float p2, p2

    const/high16 v0, 0x40a00000    # 5.0f

    div-float/2addr v0, p2

    .line 392
    sget p2, Ldef/auu$i;->tv_date:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 393
    sget v1, Ldef/auu$i;->iv_status:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 394
    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Ldef/auu$g;->resign_date_item_marginTop:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    .line 395
    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Ldef/auu$g;->resign_date_item_marginBottom:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    .line 396
    invoke-virtual {p2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v5, -0x2

    if-nez v4, :cond_0

    .line 397
    new-instance v4, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    :cond_0
    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v7, v0, v6

    if-gez v7, :cond_1

    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v0, v7

    goto :goto_0

    :cond_1
    const/high16 v7, 0x3f800000    # 1.0f

    :goto_0
    int-to-float v8, v2

    mul-float v8, v8, v7

    float-to-int v8, v8

    .line 400
    iput v8, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    int-to-float v8, v3

    mul-float v8, v8, v7

    float-to-int v7, v8

    .line 401
    iput v7, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 402
    iget-object v7, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    invoke-static {v7}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;)I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, v0

    float-to-int v0, v7

    .line 403
    iget v7, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    sub-int v7, v0, v7

    iget v4, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    sub-int/2addr v7, v4

    int-to-float v4, v7

    mul-float v4, v4, v6

    iget-object v6, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView$b;->bXo:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;

    invoke-static {v6}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignCalendarView;)I

    move-result v6

    sub-int/2addr v6, v3

    sub-int/2addr v6, v2

    int-to-float v2, v6

    div-float/2addr v4, v2

    .line 407
    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setScaleX(F)V

    .line 408
    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setScaleY(F)V

    .line 409
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 410
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 411
    iget-object p2, p1, Lcom/chad/library/adapter/base/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-nez p2, :cond_2

    .line 412
    new-instance p2, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {p2, v5, v5}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    .line 414
    :cond_2
    iput v0, p2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    return-object p1
.end method
