.class public Lcom/mimikko/user/adapter/title/a;
.super Lcom/chad/library/adapter/base/provider/BaseItemProvider;
.source "ContentItemProvider.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/provider/BaseItemProvider<",
        "Lcom/mimikko/user/adapter/title/TitleMultipleEntity;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private dlF:[I

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;[I)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/chad/library/adapter/base/provider/BaseItemProvider;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/mimikko/user/adapter/title/a;->mContext:Landroid/content/Context;

    .line 23
    iput-object p2, p0, Lcom/mimikko/user/adapter/title/a;->dlF:[I

    return-void
.end method


# virtual methods
.method public a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/adapter/title/TitleMultipleEntity;I)V
    .locals 5

    const/4 v0, 0x0

    .line 38
    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->setIsRecyclable(Z)V

    .line 39
    iget-object v1, p0, Lcom/mimikko/user/adapter/title/a;->dlF:[I

    aget v0, v1, v0

    const/16 v1, 0x8

    const/4 v2, 0x2

    if-eq p3, v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/adapter/title/a;->dlF:[I

    const/4 v3, 0x1

    aget v0, v0, v3

    if-eq p3, v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/adapter/title/a;->dlF:[I

    aget v0, v0, v2

    if-ne p3, v0, :cond_1

    .line 40
    :cond_0
    sget v0, Lcom/mimikko/user/b$i;->title_dividing_line:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 42
    :cond_1
    sget v0, Lcom/mimikko/user/b$i;->user_title_name:I

    iget-object v3, p2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    invoke-virtual {v3}, Lcom/mimikko/user/beans/UserTitle;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v3, Lcom/mimikko/user/b$i;->user_title_get_way:I

    iget-object v4, p2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    .line 43
    invoke-virtual {v4}, Lcom/mimikko/user/beans/UserTitle;->getAccess()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v3, Lcom/mimikko/user/b$i;->user_title_desc:I

    iget-object v4, p2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    .line 44
    invoke-virtual {v4}, Lcom/mimikko/user/beans/UserTitle;->getDescription()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 46
    iget-object v0, p2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UserTitle;->getAccess()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 47
    sget v0, Lcom/mimikko/user/b$i;->user_title_get_way:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 50
    :cond_2
    iget-object v0, p0, Lcom/mimikko/user/adapter/title/a;->dlF:[I

    aget v0, v0, v2

    const/4 v1, -0x1

    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lcom/mimikko/user/adapter/title/a;->dlF:[I

    aget v0, v0, v2

    if-ge p3, v0, :cond_3

    goto :goto_0

    .line 53
    :cond_3
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object p3

    iget-object v0, p0, Lcom/mimikko/user/adapter/title/a;->mContext:Landroid/content/Context;

    iget-object p2, p2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    invoke-virtual {p2}, Lcom/mimikko/user/beans/UserTitle;->getIconUrl()Ljava/lang/String;

    move-result-object p2

    sget v1, Lcom/mimikko/user/b$i;->user_title_icon:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p3, v0, p2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->d(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    goto :goto_1

    .line 51
    :cond_4
    :goto_0
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object p3

    iget-object v0, p0, Lcom/mimikko/user/adapter/title/a;->mContext:Landroid/content/Context;

    iget-object p2, p2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    invoke-virtual {p2}, Lcom/mimikko/user/beans/UserTitle;->getIconUrl()Ljava/lang/String;

    move-result-object p2

    sget v1, Lcom/mimikko/user/b$i;->user_title_icon:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p3, v0, p2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->b(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    :goto_1
    return-void
.end method

.method public synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;I)V
    .locals 0

    .line 16
    check-cast p2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/user/adapter/title/a;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/adapter/title/TitleMultipleEntity;I)V

    return-void
.end method

.method public layout()I
    .locals 1

    .line 33
    sget v0, Lcom/mimikko/user/b$l;->item_user_title:I

    return v0
.end method

.method public viewType()I
    .locals 1

    const/16 v0, 0xc8

    return v0
.end method
