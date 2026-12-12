.class public Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "TempModeAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/mimikkoui/eyeshield/setting/a;",
        ">;"
    }
.end annotation


# instance fields
.field private bVF:I

.field private dt:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 28
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$l;->item_eye_shield_temp_mode:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 30
    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v0

    const/high16 v1, 0x41800000    # 16.0f

    .line 31
    invoke-static {p1, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    const/high16 v1, 0x40800000    # 4.0f

    .line 32
    invoke-static {p1, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    sub-int/2addr v0, p1

    int-to-float p1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    const v0, 0x3ea58e90

    mul-float p1, p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;->dt:I

    return-void
.end method

.method private r(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    .locals 1

    const v0, 0x106000d

    .line 41
    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    .line 42
    invoke-static {p1, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    const p2, 0x10100a1

    .line 40
    invoke-static {p2, v0, p1}, Ldef/bgr;->s(III)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/eyeshield/setting/a;)V
    .locals 3

    .line 59
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;->mContext:Landroid/content/Context;

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$h;->bg_eye_shield_temp_mode:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;->mContext:Landroid/content/Context;

    iget v2, p2, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->bVJ:I

    .line 60
    invoke-direct {p0, v1, v2}, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;->r(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v1

    .line 59
    invoke-static {v0, v1}, Ldef/bhs;->a(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 61
    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$i;->container:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 62
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$i;->content:I

    iget v1, p2, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->bVI:I

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setBackgroundRes(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 63
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$i;->content:I

    iget v1, p2, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->bVH:I

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 64
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$i;->container:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    iget p2, p2, Lcom/mimikko/mimikkoui/eyeshield/setting/a;->bVG:I

    iget v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;->bVF:I

    if-ne p2, v0, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setSelected(Z)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 23
    check-cast p2, Lcom/mimikko/mimikkoui/eyeshield/setting/a;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/eyeshield/setting/a;)V

    return-void
.end method

.method public jW(I)V
    .locals 0

    .line 36
    iput p1, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;->bVF:I

    return-void
.end method

.method protected onCreateDefViewHolder(Landroid/view/ViewGroup;I)Lcom/chad/library/adapter/base/BaseViewHolder;
    .locals 1

    .line 48
    invoke-super {p0, p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->onCreateDefViewHolder(Landroid/view/ViewGroup;I)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    .line 49
    iget-object p2, p1, Lcom/chad/library/adapter/base/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    if-nez p2, :cond_0

    .line 51
    new-instance p2, Landroid/support/v7/widget/RecyclerView$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/support/v7/widget/RecyclerView$LayoutParams;-><init>(II)V

    .line 53
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/TempModeAdapter;->dt:I

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    return-object p1
.end method
