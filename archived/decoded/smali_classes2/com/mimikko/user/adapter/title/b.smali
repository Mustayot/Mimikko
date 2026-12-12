.class public Lcom/mimikko/user/adapter/title/b;
.super Lcom/chad/library/adapter/base/provider/BaseItemProvider;
.source "HeaderItemProvider.java"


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
.field private mContext:Landroid/content/Context;

.field private themeColor:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/chad/library/adapter/base/provider/BaseItemProvider;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/mimikko/user/adapter/title/b;->mContext:Landroid/content/Context;

    .line 25
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    iput p1, p0, Lcom/mimikko/user/adapter/title/b;->themeColor:I

    return-void
.end method


# virtual methods
.method public a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/adapter/title/TitleMultipleEntity;I)V
    .locals 1

    .line 41
    iget-object p2, p2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->content:Lcom/mimikko/user/beans/UserTitle;

    invoke-virtual {p2}, Lcom/mimikko/user/beans/UserTitle;->getTitleId()Ljava/lang/String;

    move-result-object p2

    .line 42
    iget-object p3, p0, Lcom/mimikko/user/adapter/title/b;->mContext:Landroid/content/Context;

    sget v0, Lcom/mimikko/user/b$q;->user_title_not_own:I

    invoke-virtual {p3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 43
    sget p3, Lcom/mimikko/user/b$i;->tv_header_label:I

    invoke-virtual {p1, p3, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    sget p2, Lcom/mimikko/user/b$i;->iv_header_line:I

    .line 45
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p3

    invoke-virtual {p3}, Ldef/bja;->avd()Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p3, -0x1

    goto :goto_0

    :cond_0
    const/high16 p3, -0x1000000

    .line 44
    :goto_0
    invoke-virtual {p1, p2, p3}, Lcom/chad/library/adapter/base/BaseViewHolder;->setBackgroundColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    goto :goto_1

    .line 47
    :cond_1
    sget p3, Lcom/mimikko/user/b$i;->tv_header_label:I

    invoke-virtual {p1, p3, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    sget p2, Lcom/mimikko/user/b$i;->iv_header_line:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    iget p2, p0, Lcom/mimikko/user/adapter/title/b;->themeColor:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_1
    return-void
.end method

.method public synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;I)V
    .locals 0

    .line 17
    check-cast p2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/user/adapter/title/b;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/adapter/title/TitleMultipleEntity;I)V

    return-void
.end method

.method public layout()I
    .locals 1

    .line 36
    sget v0, Lcom/mimikko/user/b$l;->title_header:I

    return v0
.end method

.method public viewType()I
    .locals 1

    const/16 v0, 0x64

    return v0
.end method
