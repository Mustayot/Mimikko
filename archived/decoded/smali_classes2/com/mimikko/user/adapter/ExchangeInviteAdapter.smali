.class public Lcom/mimikko/user/adapter/ExchangeInviteAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "ExchangeInviteAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Lcom/mimikko/user/beans/InviteExchangeItem;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private dlC:I

.field private dlD:I

.field private dlE:Ldef/bja;

.field private skinThemeColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/List;I)V
    .locals 0
    .param p3    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "Lcom/mimikko/user/beans/InviteExchangeItem;",
            ">;I)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p2, p3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    .line 34
    iput-object p1, p0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->context:Landroid/content/Context;

    .line 35
    iput p4, p0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->dlC:I

    .line 36
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->dlE:Ldef/bja;

    .line 37
    iget-object p1, p0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->dlE:Ldef/bja;

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    iput p1, p0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->skinThemeColor:I

    .line 38
    iget-object p1, p0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->dlE:Ldef/bja;

    invoke-virtual {p1}, Ldef/bja;->avh()I

    move-result p1

    iput p1, p0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->dlD:I

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/beans/InviteExchangeItem;)V
    .locals 5

    .line 48
    invoke-virtual {p2}, Lcom/mimikko/user/beans/InviteExchangeItem;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 49
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/mimikko/user/beans/InviteExchangeItem;->getUrl()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\\\\"

    const-string v4, "/"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/mimikko/user/b$i;->exchange_img:I

    invoke-virtual {p1, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 51
    :cond_0
    sget v0, Lcom/mimikko/user/b$i;->exchange_name:I

    invoke-virtual {p2}, Lcom/mimikko/user/beans/InviteExchangeItem;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 52
    sget v0, Lcom/mimikko/user/b$i;->exchange_times:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/mimikko/user/beans/InviteExchangeItem;->getNeedExchangeCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\u6b21"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 53
    sget v0, Lcom/mimikko/user/b$i;->exchange_state:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;

    .line 55
    invoke-virtual {p2}, Lcom/mimikko/user/beans/InviteExchangeItem;->isHasExchange()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setEnabled(Z)V

    .line 56
    invoke-virtual {p2}, Lcom/mimikko/user/beans/InviteExchangeItem;->isHasExchange()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 57
    iget-object p1, p0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->context:Landroid/content/Context;

    sget p2, Lcom/mimikko/user/b$q;->item_own:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 59
    :cond_1
    iget-object p2, p0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->context:Landroid/content/Context;

    sget v1, Lcom/mimikko/user/b$q;->item_not_own:I

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setText(Ljava/lang/CharSequence;)V

    .line 60
    sget p2, Lcom/mimikko/user/b$i;->exchange_state:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 62
    :goto_0
    iget p1, p0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->skinThemeColor:I

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setNormalBackgroundColor(I)V

    .line 63
    iget p1, p0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->dlD:I

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setPressedBackgroundColor(I)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 20
    check-cast p2, Lcom/mimikko/user/beans/InviteExchangeItem;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/beans/InviteExchangeItem;)V

    return-void
.end method

.method public getItemCount()I
    .locals 1

    .line 43
    invoke-super {p0}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItemCount()I

    move-result v0

    return v0
.end method

.method public oP(I)V
    .locals 0

    .line 67
    iput p1, p0, Lcom/mimikko/user/adapter/ExchangeInviteAdapter;->dlC:I

    return-void
.end method
