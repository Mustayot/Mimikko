.class public Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "FeedbackListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/user/function/feedback/list/a;",
        ">;"
    }
.end annotation


# instance fields
.field private dpd:Ljava/text/SimpleDateFormat;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/feedback/list/a;",
            ">;)V"
        }
    .end annotation

    .line 24
    sget v0, Lcom/mimikko/user/b$l;->item_feedback_list:I

    invoke-direct {p0, v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(ILjava/util/List;)V

    .line 21
    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string v0, "yyyy-MM-dd HH:mm"

    invoke-direct {p1, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->dpd:Ljava/text/SimpleDateFormat;

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/feedback/list/a;)V
    .locals 5

    .line 30
    sget v0, Lcom/mimikko/user/b$i;->tv_feedback_list_item_num:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 31
    sget v1, Lcom/mimikko/user/b$i;->tv_feedback_list_item_title:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 32
    sget v2, Lcom/mimikko/user/b$i;->tv_feedback_list_item_time:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 33
    sget v3, Lcom/mimikko/user/b$i;->tv_feedback_list_item_status:I

    invoke-virtual {p1, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 35
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u53cd\u9988\u7f16\u53f7:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p2, Lcom/mimikko/user/function/feedback/list/a;->dnE:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 36
    iget-object v0, p2, Lcom/mimikko/user/function/feedback/list/a;->dpg:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 37
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->dpd:Ljava/text/SimpleDateFormat;

    iget-wide v3, p2, Lcom/mimikko/user/function/feedback/list/a;->createTime:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 38
    iget-object p2, p2, Lcom/mimikko/user/function/feedback/list/a;->dpe:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p2

    const-string v0, "OPENED"

    .line 41
    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 42
    sget p2, Lcom/mimikko/user/b$q;->text_feedback_list_issue_state_opened:I

    .line 43
    sget v0, Lcom/mimikko/user/b$f;->color_feedback_list_issue_state_opened:I

    goto :goto_0

    :cond_0
    const-string v0, "DOING"

    .line 44
    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 45
    sget p2, Lcom/mimikko/user/b$q;->text_feedback_list_issue_state_doing:I

    .line 46
    sget v0, Lcom/mimikko/user/b$f;->color_feedback_list_issue_state_doing:I

    goto :goto_0

    :cond_1
    const-string v0, "CLOSED"

    .line 47
    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 48
    sget p2, Lcom/mimikko/user/b$q;->text_feedback_list_issue_state_closed:I

    .line 49
    sget v0, Lcom/mimikko/user/b$f;->color_feedback_list_issue_state_closed:I

    goto :goto_0

    :cond_2
    const/4 p2, -0x1

    const/4 v0, -0x1

    :goto_0
    if-eq v0, v1, :cond_3

    if-eq p2, v1, :cond_3

    .line 52
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    .line 53
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-static {p1, p2}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    :cond_3
    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 19
    check-cast p2, Lcom/mimikko/user/function/feedback/list/a;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/feedback/list/FeedbackListAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/feedback/list/a;)V

    return-void
.end method
