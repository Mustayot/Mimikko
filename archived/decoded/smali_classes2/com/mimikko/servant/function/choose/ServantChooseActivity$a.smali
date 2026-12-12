.class Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "ServantChooseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/function/choose/ServantChooseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/servant/beans/ServantItemModel;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dgb:Lcom/mimikko/servant/function/choose/ServantChooseActivity;


# direct methods
.method public constructor <init>(Lcom/mimikko/servant/function/choose/ServantChooseActivity;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantItemModel;",
            ">;)V"
        }
    .end annotation

    .line 209
    iput-object p1, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->dgb:Lcom/mimikko/servant/function/choose/ServantChooseActivity;

    .line 210
    sget p1, Lcom/mimikko/servant/b$l;->item_servant_choose:I

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(ILjava/util/List;)V

    return-void
.end method

.method private b(Lcom/mimikko/servant/beans/ServantItemModel;)Z
    .locals 1

    .line 278
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getServantId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 279
    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 280
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantItemModel;->getStatus()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private oG(I)Ljava/lang/String;
    .locals 1

    const/4 v0, -0x1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    const/4 p1, -0x1

    goto :goto_0

    .line 263
    :pswitch_1
    sget p1, Lcom/mimikko/servant/b$n;->servant_status_unzip_error:I

    goto :goto_0

    .line 260
    :pswitch_2
    sget p1, Lcom/mimikko/servant/b$n;->servant_status_unzip_pause:I

    goto :goto_0

    .line 257
    :pswitch_3
    sget p1, Lcom/mimikko/servant/b$n;->servant_status_unzip_ing:I

    goto :goto_0

    .line 266
    :pswitch_4
    sget p1, Lcom/mimikko/servant/b$n;->servant_status_unzip:I

    goto :goto_0

    .line 254
    :pswitch_5
    sget p1, Lcom/mimikko/servant/b$n;->servant_status_downloading_error:I

    goto :goto_0

    .line 251
    :pswitch_6
    sget p1, Lcom/mimikko/servant/b$n;->servant_status_downloading_pause:I

    goto :goto_0

    .line 248
    :pswitch_7
    sget p1, Lcom/mimikko/servant/b$n;->servant_status_downloading:I

    goto :goto_0

    .line 245
    :pswitch_8
    sget p1, Lcom/mimikko/servant/b$n;->servant_status_need_download:I

    goto :goto_0

    .line 242
    :pswitch_9
    sget p1, Lcom/mimikko/servant/b$n;->servant_status_in_use:I

    goto :goto_0

    .line 239
    :pswitch_a
    sget p1, Lcom/mimikko/servant/b$n;->servant_status_un_use:I

    :goto_0
    if-eq p1, v0, :cond_0

    .line 272
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, ""

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/servant/beans/ServantItemModel;)V
    .locals 7

    .line 216
    sget v0, Lcom/mimikko/servant/b$i;->tv_servant_choose_delete:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 217
    invoke-direct {p0, p2}, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->b(Lcom/mimikko/servant/beans/ServantItemModel;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 218
    sget v0, Lcom/mimikko/servant/b$i;->servant_choose_love_progressbar:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    .line 219
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantItemModel;->getMaxFavorability()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 220
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantItemModel;->getFavorability()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 222
    sget v0, Lcom/mimikko/servant/b$i;->servant_choose_level:I

    iget-object v1, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->mContext:Landroid/content/Context;

    sget v3, Lcom/mimikko/servant/b$n;->servant_lv_txt:I

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantItemModel;->getLevel()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-virtual {v1, v3, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$i;->servant_choose_name:I

    .line 223
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantItemModel;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$i;->servant_choose_love_value:I

    iget-object v3, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->mContext:Landroid/content/Context;

    sget v5, Lcom/mimikko/servant/b$n;->servant_love_value:I

    new-array v4, v4, [Ljava/lang/Object;

    .line 225
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantItemModel;->getFavorability()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v2

    invoke-virtual {v3, v5, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 224
    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$i;->tv_servant_choose_status:I

    .line 226
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantItemModel;->getStatus()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->oG(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 228
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantItemModel;->getImageUrl()Ljava/lang/String;

    move-result-object p2

    sget v2, Lcom/mimikko/servant/b$i;->servant_choose_head:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p2, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 230
    sget p2, Lcom/mimikko/servant/b$i;->tv_servant_choose_delete:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 231
    sget p2, Lcom/mimikko/servant/b$i;->tv_servant_choose_status:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 207
    check-cast p2, Lcom/mimikko/servant/beans/ServantItemModel;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/servant/function/choose/ServantChooseActivity$a;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/servant/beans/ServantItemModel;)V

    return-void
.end method
