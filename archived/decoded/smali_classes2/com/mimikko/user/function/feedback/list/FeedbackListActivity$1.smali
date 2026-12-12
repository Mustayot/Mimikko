.class Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;
.super Lcom/mimikko/common/network/c;
.source "FeedbackListActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->fu(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/user/function/feedback/list/b<",
        "Lcom/mimikko/user/function/feedback/list/a;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dpb:Z

.field final synthetic dpc:Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;Landroid/content/Context;Z)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpc:Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;

    iput-boolean p3, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpb:Z

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/function/feedback/list/b;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/user/function/feedback/list/b<",
            "Lcom/mimikko/user/function/feedback/list/a;",
            ">;)V"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpc:Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;

    iget v1, p1, Lcom/mimikko/user/function/feedback/list/b;->dpi:I

    invoke-static {v0, v1}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->a(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;I)I

    const-string v0, "FeedbackListActivity"

    .line 141
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestFeedbackList onSuccess = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/mimikko/user/function/feedback/list/b;->content:Ljava/util/List;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " totalItem = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpc:Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->a(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_2

    .line 142
    iget-object v0, p1, Lcom/mimikko/user/function/feedback/list/b;->content:Ljava/util/List;

    if-nez v0, :cond_0

    goto :goto_0

    .line 145
    :cond_0
    iget-boolean v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpb:Z

    if-eqz v0, :cond_1

    .line 146
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpc:Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->b(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 148
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpc:Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->b(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;)Ljava/util/List;

    move-result-object v0

    iget-object p1, p1, Lcom/mimikko/user/function/feedback/list/b;->content:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 149
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpc:Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->arB()V

    goto :goto_1

    .line 143
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpc:Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->aAq()V

    :goto_1
    return-void
.end method

.method public cE(Z)V
    .locals 3

    const-string v0, "FeedbackListActivity"

    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestFeedbackList onEnd success = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " list size = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpc:Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;

    .line 156
    invoke-static {v2}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->b(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 155
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 158
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpc:Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->aAq()V

    .line 159
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpc:Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "\u9601\u4e0b,\u52a0\u8f7d\u51fa\u9519\u4e86\u5462"

    invoke-static {p1, v0}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    .line 161
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpc:Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->a(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;Z)Z

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 135
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->dpc:Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;->a(Lcom/mimikko/user/function/feedback/list/FeedbackListActivity;Z)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 131
    check-cast p1, Lcom/mimikko/user/function/feedback/list/b;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/feedback/list/FeedbackListActivity$1;->a(Lcom/mimikko/user/function/feedback/list/b;)V

    return-void
.end method
