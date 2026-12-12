.class Lcom/mimikko/user/function/vipdetail/VipDetailActivity$b;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "VipDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/vipdetail/VipDetailActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic duZ:Lcom/mimikko/user/function/vipdetail/VipDetailActivity;


# direct methods
.method public constructor <init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;)V
    .locals 0

    .line 307
    iput-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$b;->duZ:Lcom/mimikko/user/function/vipdetail/VipDetailActivity;

    .line 308
    sget p1, Lcom/mimikko/user/b$l;->item_vip_detail_privilege:I

    invoke-direct {p0, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;)V
    .locals 5

    .line 313
    sget v0, Lcom/mimikko/user/b$i;->vctv_vip_privilege_item:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 314
    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$b;->mContext:Landroid/content/Context;

    iget v1, p2, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;->chx:I

    invoke-static {v0, v1}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    .line 315
    invoke-virtual {p1, v1, v0, v1, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 316
    iget v0, p2, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;->value:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 317
    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$b;->duZ:Lcom/mimikko/user/function/vipdetail/VipDetailActivity;

    iget v1, p2, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;->dva:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget v4, p2, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;->value:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 318
    iget v1, p2, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;->dvc:I

    invoke-static {v0, v1}, Ldef/bho;->B(Ljava/lang/String;I)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 320
    :cond_0
    iget v0, p2, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;->dva:I

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setText(I)V

    .line 322
    :goto_0
    iget p2, p2, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;->dvb:I

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setDrawableTint(I)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 305
    check-cast p2, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$b;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;)V

    return-void
.end method
