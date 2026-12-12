.class Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$1;
.super Lcom/mimikko/common/network/c;
.source "FeedbackDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->azP()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Ldef/blj;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;Landroid/content/Context;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$1;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public b(Ldef/blj;)V
    .locals 3

    const-string v0, "FeedbackDetailActivity"

    .line 141
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestFeedbackDetails data="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$1;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->a(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;Ldef/blj;)Ldef/bli;

    move-result-object p1

    .line 143
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$1;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->a(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->clearAll()V

    .line 144
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$1;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->a(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->a(Ldef/bli;)V

    .line 145
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$1;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->a(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;Z)Z

    .line 146
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$1;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->b(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)V

    return-void
.end method

.method public cE(Z)V
    .locals 3

    const-string v0, "FeedbackDetailActivity"

    .line 151
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestFeedbackDetails onEnd success="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    if-nez p1, :cond_0

    .line 154
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$1;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->a(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->auu()V

    .line 155
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$1;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->c(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 138
    check-cast p1, Ldef/blj;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$1;->b(Ldef/blj;)V

    return-void
.end method
