.class public Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "SearchHistoryAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field btl:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 20
    sget v0, Lcom/mimikko/common/c$l;->item_search_history_keys:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 22
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/mimikko/common/c$f;->textColorGrayDark_custom:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/mimikko/common/c$f;->textColorGrayDark:I

    :goto_0
    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;->btl:I

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/String;)V
    .locals 1

    .line 34
    sget v0, Lcom/mimikko/common/c$i;->history_info:I

    invoke-virtual {p1, v0, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p2

    sget v0, Lcom/mimikko/common/c$i;->history_delete:I

    .line 35
    invoke-virtual {p2, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 36
    iget p2, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;->btl:I

    if-eqz p2, :cond_0

    .line 37
    sget p2, Lcom/mimikko/common/c$i;->history_logo:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iget v0, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;->btl:I

    invoke-static {p2, v0}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 38
    sget p2, Lcom/mimikko/common/c$i;->history_delete:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iget p2, p0, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;->btl:I

    invoke-static {p1, p2}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    :cond_0
    return-void
.end method

.method public co(Landroid/content/Context;)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->co(Landroid/content/Context;)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 15
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/common/ui/search_history/SearchHistoryAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/String;)V

    return-void
.end method
