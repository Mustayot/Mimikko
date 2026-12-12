.class public Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "FeedbackDetailAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/user/function/feedback/detail/a;",
        ">;"
    }
.end annotation


# static fields
.field public static final dnx:I = 0x0

.field public static final dny:I = 0x1


# instance fields
.field private cvG:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 33
    sget p1, Lcom/mimikko/user/b$l;->item_feedback_comment:I

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 34
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    iput p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->cvG:I

    .line 35
    new-instance p1, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter$1;

    invoke-direct {p1, p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter$1;-><init>(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;)V

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->setMultiTypeDelegate(Lcom/chad/library/adapter/base/util/MultiTypeDelegate;)V

    .line 45
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->getMultiTypeDelegate()Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$l;->content_feedback_detail:I

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Lcom/chad/library/adapter/base/util/MultiTypeDelegate;->registerItemType(II)Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    .line 46
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->getMultiTypeDelegate()Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$l;->item_feedback_comment:I

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/chad/library/adapter/base/util/MultiTypeDelegate;->registerItemType(II)Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    return-void
.end method

.method private a(Lcom/chad/library/adapter/base/BaseViewHolder;Ldef/blh;)V
    .locals 4

    .line 93
    iget-object v0, p2, Ldef/blh;->dnC:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 94
    sget v1, Lcom/mimikko/user/b$i;->user_title_name:I

    iget-object v2, p2, Ldef/blh;->userName:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$i;->comment_content:I

    iget-object v3, p2, Ldef/blh;->content:Ljava/lang/String;

    .line 95
    invoke-virtual {v1, v2, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$i;->comment_attach_container:I

    .line 96
    invoke-virtual {v1, v2, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->setGone(IZ)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$i;->comment_attach_content:I

    iget-object v3, p2, Ldef/blh;->dnC:Ljava/lang/CharSequence;

    .line 97
    invoke-virtual {v1, v2, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$i;->comment_time:I

    iget-object p2, p2, Ldef/blh;->dnD:Ljava/lang/String;

    .line 98
    invoke-virtual {v1, v2, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    if-eqz v0, :cond_0

    .line 100
    sget p2, Lcom/mimikko/user/b$i;->comment_attach_content:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 101
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    :cond_0
    return-void
.end method

.method private a(Lcom/chad/library/adapter/base/BaseViewHolder;Ldef/bli;)V
    .locals 3

    .line 76
    sget v0, Lcom/mimikko/user/b$i;->feedback_content:I

    iget-object v1, p2, Ldef/bli;->content:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->feedback_info_id:I

    iget v2, p2, Ldef/bli;->dnE:I

    .line 77
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->feedback_info_phone_type:I

    iget-object v2, p2, Ldef/bli;->dnI:Ljava/lang/String;

    .line 78
    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->feedback_info_type:I

    iget-object v2, p2, Ldef/bli;->dnH:Ljava/lang/String;

    .line 79
    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->feedback_info_module:I

    iget-object v2, p2, Ldef/bli;->dnJ:Ljava/lang/String;

    .line 80
    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->feedback_time:I

    iget-object v2, p2, Ldef/bli;->dnL:Ljava/lang/String;

    .line 81
    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->feedback_info_contact_types:I

    iget-object v2, p2, Ldef/bli;->dnG:Ljava/lang/String;

    .line 82
    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->feedback_info_attach_list:I

    iget-object p2, p2, Ldef/bli;->dnK:Ljava/lang/CharSequence;

    .line 83
    invoke-virtual {v0, v1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$i;->feedback_info_id:I

    iget v1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->cvG:I

    .line 84
    invoke-virtual {p2, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setTextColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$i;->feedback_info_phone_type:I

    iget v1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->cvG:I

    .line 85
    invoke-virtual {p2, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setTextColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$i;->feedback_info_type:I

    iget v1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->cvG:I

    .line 86
    invoke-virtual {p2, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setTextColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$i;->feedback_info_module:I

    iget v1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->cvG:I

    .line 87
    invoke-virtual {p2, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setTextColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 88
    sget p2, Lcom/mimikko/user/b$i;->feedback_info_attach_list:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 89
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/feedback/detail/a;)V
    .locals 1

    .line 68
    instance-of v0, p2, Ldef/bli;

    if-eqz v0, :cond_0

    .line 69
    check-cast p2, Ldef/bli;

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Ldef/bli;)V

    goto :goto_0

    .line 70
    :cond_0
    instance-of v0, p2, Ldef/blh;

    if-eqz v0, :cond_1

    .line 71
    check-cast p2, Ldef/blh;

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Ldef/blh;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public a(Ldef/bli;)V
    .locals 1
    .param p1    # Ldef/bli;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 51
    invoke-virtual {p0, v0, p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->addData(ILjava/lang/Object;)V

    return-void
.end method

.method public bC(Ljava/util/List;)V
    .locals 2
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/blh;",
            ">;)V"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 56
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 57
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/function/feedback/detail/a;

    .line 58
    instance-of v1, v1, Ldef/blh;

    if-eqz v1, :cond_0

    .line 59
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 62
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 63
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 25
    check-cast p2, Lcom/mimikko/user/function/feedback/detail/a;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/feedback/detail/a;)V

    return-void
.end method
