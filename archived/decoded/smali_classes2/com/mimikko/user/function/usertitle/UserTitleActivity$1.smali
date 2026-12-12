.class Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;
.super Lcom/mimikko/common/network/c;
.source "UserTitleActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/usertitle/UserTitleActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/user/beans/UserTitle;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/usertitle/UserTitleActivity;Landroid/content/Context;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/user/beans/UserTitle;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x2

    if-eqz p1, :cond_2

    const-string v1, "UserTitleActivity"

    .line 123
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " request title list "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    iget-object v1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->b(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 125
    iget-object v1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->c(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 126
    iget-object v1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->d(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 127
    iget-object v1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->e(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 128
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/beans/UserTitle;

    .line 129
    invoke-virtual {v1}, Lcom/mimikko/user/beans/UserTitle;->getSelectIndex()I

    move-result v2

    if-lez v2, :cond_0

    .line 130
    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->b(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    invoke-direct {v3, v0, v1}, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;-><init>(ILcom/mimikko/user/beans/UserTitle;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 131
    :cond_0
    invoke-virtual {v1}, Lcom/mimikko/user/beans/UserTitle;->isOwn()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 132
    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->c(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    invoke-direct {v3, v0, v1}, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;-><init>(ILcom/mimikko/user/beans/UserTitle;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 134
    :cond_1
    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->d(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    invoke-direct {v3, v0, v1}, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;-><init>(ILcom/mimikko/user/beans/UserTitle;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 139
    :cond_2
    iget-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->b(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v1, 0x1

    if-lez p1, :cond_3

    .line 140
    new-instance p1, Lcom/mimikko/user/beans/UserTitle;

    invoke-direct {p1}, Lcom/mimikko/user/beans/UserTitle;-><init>()V

    .line 141
    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-virtual {v2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/mimikko/user/b$q;->user_title_using:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/mimikko/user/beans/UserTitle;->setTitleId(Ljava/lang/String;)V

    .line 142
    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->f(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)[I

    move-result-object v2

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v4}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->e(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v4, v1

    aput v4, v2, v3

    .line 143
    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->e(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    invoke-direct {v3, v1, p1}, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;-><init>(ILcom/mimikko/user/beans/UserTitle;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    iget-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->e(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object p1

    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->b(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 146
    :cond_3
    iget-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->c(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_4

    .line 147
    new-instance p1, Lcom/mimikko/user/beans/UserTitle;

    invoke-direct {p1}, Lcom/mimikko/user/beans/UserTitle;-><init>()V

    .line 148
    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-virtual {v2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/mimikko/user/b$q;->user_title_own:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/mimikko/user/beans/UserTitle;->setTitleId(Ljava/lang/String;)V

    .line 149
    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->f(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)[I

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v3}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->e(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v3, v1

    aput v3, v2, v1

    .line 150
    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->e(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    invoke-direct {v3, v1, p1}, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;-><init>(ILcom/mimikko/user/beans/UserTitle;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 151
    iget-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->e(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object p1

    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->c(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 153
    :cond_4
    iget-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->d(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_5

    .line 154
    new-instance p1, Lcom/mimikko/user/beans/UserTitle;

    invoke-direct {p1}, Lcom/mimikko/user/beans/UserTitle;-><init>()V

    .line 155
    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-virtual {v2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/mimikko/user/b$q;->user_title_not_own:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/mimikko/user/beans/UserTitle;->setTitleId(Ljava/lang/String;)V

    .line 156
    iget-object v2, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->f(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)[I

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v3}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->e(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v3, v1

    aput v3, v2, v0

    .line 157
    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->e(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v0

    new-instance v2, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    invoke-direct {v2, v1, p1}, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;-><init>(ILcom/mimikko/user/beans/UserTitle;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 158
    iget-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->e(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->d(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 161
    :cond_5
    iget-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->g(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public cE(Z)V
    .locals 1

    .line 166
    iget-object p1, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->a(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 117
    iget-object v0, p0, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->duT:Lcom/mimikko/user/function/usertitle/UserTitleActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/usertitle/UserTitleActivity;->a(Lcom/mimikko/user/function/usertitle/UserTitleActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 114
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/usertitle/UserTitleActivity$1;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
