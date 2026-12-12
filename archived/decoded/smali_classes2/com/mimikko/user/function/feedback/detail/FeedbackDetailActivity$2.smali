.class Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$2;
.super Lcom/mimikko/common/network/c;
.source "FeedbackDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->azQ()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Ljava/util/List<",
        "Ldef/blh;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;Landroid/content/Context;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$2;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public ap(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/blh;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 209
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/blh;

    .line 210
    iget-object v2, v1, Ldef/blh;->dnB:Ljava/util/List;

    if-eqz v2, :cond_0

    .line 211
    iget-object v2, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$2;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    iget-object v3, v1, Ldef/blh;->dnB:Ljava/util/List;

    invoke-static {v2, v3}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->a(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;Ljava/util/List;)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Ldef/blh;->dnC:Ljava/lang/CharSequence;

    .line 213
    :cond_0
    iget-object v2, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$2;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->d(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)Ljava/text/SimpleDateFormat;

    move-result-object v2

    iget-wide v3, v1, Ldef/blh;->updateTime:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Ldef/blh;->dnD:Ljava/lang/String;

    .line 214
    iget-boolean v2, v1, Ldef/blh;->dnA:Z

    if-nez v2, :cond_1

    .line 215
    iget-object v2, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$2;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    sget v3, Lcom/mimikko/user/b$q;->feedback_comment_system_user_name:I

    invoke-virtual {v2, v3}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Ldef/blh;->userName:Ljava/lang/String;

    goto :goto_0

    .line 217
    :cond_1
    iget-object v2, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$2;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    invoke-static {v2}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->e(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Ldef/blh;->userName:Ljava/lang/String;

    goto :goto_0

    .line 220
    :cond_2
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$2;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->a(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->bC(Ljava/util/List;)V

    :cond_3
    return-void
.end method

.method public cE(Z)V
    .locals 1

    .line 226
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    if-nez p1, :cond_0

    .line 228
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$2;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->a(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->loadMoreFail()V

    .line 230
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$2;->dnw:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->c(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 205
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$2;->ap(Ljava/util/List;)V

    return-void
.end method
