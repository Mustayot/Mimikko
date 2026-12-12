.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;
.super Lcom/chad/library/adapter/base/BaseMultiItemQuickAdapter;
.source "ServiceCardEditAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseMultiItemQuickAdapter<",
        "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field public cwq:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter$a;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;",
            ">;)V"
        }
    .end annotation

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {p0, v0}, Lcom/chad/library/adapter/base/BaseMultiItemQuickAdapter;-><init>(Ljava/util/List;)V

    .line 26
    sget p1, Ldef/bak$l;->item_service_card_edit_title:I

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->addItemType(II)V

    .line 27
    sget p1, Ldef/bak$l;->item_service_card_edit_content:I

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->addItemType(II)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;)V
    .locals 7

    .line 32
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->anv()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 34
    sget v0, Ldef/bak$i;->tv_service_edit_title:I

    iget p2, p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->bVH:I

    invoke-virtual {p1, v0, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    goto/16 :goto_2

    .line 36
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->anu()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 38
    sget v0, Ldef/bak$i;->iv_service_card_edit_point:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 39
    sget v1, Ldef/bak$i;->iv_service_card_edit_icon:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 40
    sget v2, Ldef/bak$i;->iv_service_card_edit:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 41
    sget v3, Ldef/bak$i;->tv_service_card_edit_name:I

    invoke-virtual {p1, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 42
    sget v4, Ldef/bak$i;->tv_service_card_edit_desc:I

    invoke-virtual {p1, v4}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 44
    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->mContext:Landroid/content/Context;

    iget-object v6, p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    iget v6, v6, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->iconResId:I

    invoke-static {v5, v6}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 45
    iget-object v1, p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    iget-object v1, v1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->cyg:Ljava/lang/String;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 46
    iget-object v1, p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwe:Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    iget-object v1, v1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->desc:Ljava/lang/String;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ans()Z

    move-result v3

    if-eqz v3, :cond_1

    sget v3, Ldef/bak$h;->ic_btn_service_card_delete_20dp:I

    goto :goto_0

    :cond_1
    sget v3, Ldef/bak$h;->ic_btn_service_card_add_20dp:I

    :goto_0
    invoke-static {v1, v3}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 52
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->ans()Z

    move-result v1

    const/4 v3, 0x0

    const/16 v4, 0x8

    if-eqz v1, :cond_3

    iget-boolean v1, p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwg:Z

    if-eqz v1, :cond_2

    const/4 v1, 0x4

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    goto :goto_1

    :cond_3
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 56
    iget-boolean p2, p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;->cwg:Z

    if-eqz p2, :cond_4

    const/16 v3, 0x8

    :cond_4
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 58
    sget p2, Ldef/bak$i;->iv_service_card_edit:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    :cond_5
    :goto_2
    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter$a;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->cwq:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter$a;

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 19
    check-cast p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;)V

    return-void
.end method

.method public onMoved(II)V
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->mData:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 76
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->mData:Ljava/util/List;

    invoke-static {v0, p1, p2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->cwq:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter$a;

    if-eqz v0, :cond_1

    .line 78
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->cwq:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter$a;

    invoke-interface {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter$a;->onItemMoved(II)V

    :cond_1
    return-void
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/a;",
            ">;)V"
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
