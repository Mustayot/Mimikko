.class public Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "FeedbackDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    eV = 0x1
    path = "/user/feedback_detail"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FeedbackDetailActivity"

.field private static final dno:I = 0x6f


# instance fields
.field private bVZ:Ljava/text/SimpleDateFormat;

.field private dmn:Ldef/blo;

.field public dnp:I
    .annotation build Ldef/fc;
        name = "feebback_issue_id"
    .end annotation
.end field

.field public dnq:Z
    .annotation build Ldef/fc;
        name = "feebback_issue_state"
    .end annotation
.end field

.field private dnr:Landroid/widget/TextView;

.field private dns:Landroid/support/v4/widget/SwipeRefreshLayout;

.field private dnt:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

.field private dnu:Ljava/lang/String;

.field private dnv:Z

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 57
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 74
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->bVZ:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnt:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;Ldef/blj;)Ldef/bli;
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->a(Ldef/blj;)Ldef/bli;

    move-result-object p0

    return-object p0
.end method

.method private a(Ldef/blj;)Ldef/bli;
    .locals 5
    .param p1    # Ldef/blj;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 162
    new-instance v0, Ldef/bli;

    invoke-direct {v0}, Ldef/bli;-><init>()V

    .line 163
    iget-object v1, p1, Ldef/blj;->dnO:Ljava/util/List;

    sget v2, Lcom/mimikko/user/b$q;->feedback_label_prefix_phone_type:I

    invoke-direct {p0, v1, v2}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->n(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldef/bli;->dnI:Ljava/lang/String;

    .line 164
    iget-object v1, p1, Ldef/blj;->dnO:Ljava/util/List;

    sget v2, Lcom/mimikko/user/b$q;->feedback_label_prefix_type:I

    invoke-direct {p0, v1, v2}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->n(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldef/bli;->dnH:Ljava/lang/String;

    .line 165
    iget-object v1, p1, Ldef/blj;->dnO:Ljava/util/List;

    sget v2, Lcom/mimikko/user/b$q;->feedback_label_prefix_module:I

    invoke-direct {p0, v1, v2}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->n(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldef/bli;->dnJ:Ljava/lang/String;

    .line 166
    iget v1, p1, Ldef/blj;->dnE:I

    iput v1, v0, Ldef/bli;->dnE:I

    .line 167
    iget-object v1, p1, Ldef/blj;->title:Ljava/lang/String;

    iput-object v1, v0, Ldef/bli;->title:Ljava/lang/String;

    .line 168
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->bVZ:Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    iget-wide v3, p1, Ldef/blj;->createTime:J

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldef/bli;->dnL:Ljava/lang/String;

    .line 169
    iget-object v1, p1, Ldef/blj;->content:Ljava/lang/String;

    iput-object v1, v0, Ldef/bli;->content:Ljava/lang/String;

    .line 171
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 172
    iget-object v2, p1, Ldef/blj;->dnN:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 173
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Ldef/blj;->dnN:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "(QQ)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    :cond_0
    iget-object v2, p1, Ldef/blj;->email:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 176
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Ldef/blj;->email:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "(\u90ae\u7bb1)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    :cond_1
    iget-object v2, p1, Ldef/blj;->dnM:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 179
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Ldef/blj;->dnM:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "(\u624b\u673a)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    const-string v2, "\n"

    .line 181
    invoke-static {v2, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldef/bli;->dnG:Ljava/lang/String;

    .line 182
    iget-object v1, p1, Ldef/blj;->dnB:Ljava/util/List;

    if-eqz v1, :cond_3

    .line 183
    iget-object p1, p1, Ldef/blj;->dnB:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->bB(Ljava/util/List;)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Ldef/bli;->dnK:Ljava/lang/CharSequence;

    :cond_3
    const-string p1, "FeedbackDetailActivity"

    .line 187
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "parseDetailModel: detailModel="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic a(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;Ljava/util/List;)Ljava/lang/CharSequence;
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->bB(Ljava/util/List;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;Z)Z
    .locals 0

    .line 57
    iput-boolean p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnv:Z

    return p1
.end method

.method private synthetic aK(Landroid/view/View;)V
    .locals 2

    .line 116
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/feedback_relenish"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v0, "feebback_issue_id"

    iget v1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnp:I

    .line 117
    invoke-virtual {p1, v0, v1}, Ldef/att;->p(Ljava/lang/String;I)Ldef/att;

    move-result-object p1

    const/16 v0, 0x6f

    .line 118
    invoke-virtual {p1, p0, v0}, Ldef/att;->o(Landroid/content/Context;I)V

    return-void
.end method

.method private synthetic acb()V
    .locals 1

    .line 120
    iget-boolean v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnv:Z

    if-eqz v0, :cond_0

    .line 121
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->azQ()V

    goto :goto_0

    .line 123
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->azP()V

    :goto_0
    return-void
.end method

.method private azP()V
    .locals 3

    .line 137
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dns:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 138
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dmn:Ldef/blo;

    iget v1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnp:I

    invoke-interface {v0, v1}, Ldef/blo;->pp(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$1;

    invoke-direct {v1, p0, p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$1;-><init>(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;Landroid/content/Context;)V

    .line 158
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->agL()Ldef/bnu;

    move-result-object v2

    .line 138
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private azQ()V
    .locals 3

    .line 205
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dmn:Ldef/blo;

    iget v1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnp:I

    invoke-interface {v0, v1}, Ldef/blo;->pq(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$2;

    invoke-direct {v1, p0, p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$2;-><init>(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;Landroid/content/Context;)V

    .line 232
    invoke-virtual {p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->agL()Ldef/bnu;

    move-result-object v2

    .line 205
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->azQ()V

    return-void
.end method

.method private bB(Ljava/util/List;)Ljava/lang/CharSequence;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/CharSequence;"
        }
    .end annotation

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 237
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 238
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 241
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x1

    if-ge v4, v7, :cond_3

    .line 242
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 243
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    .line 244
    invoke-static {v7}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->kr(Ljava/lang/String;)Z

    move-result v10

    const/4 v11, 0x2

    if-eqz v10, :cond_0

    .line 245
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u56fe\u7247"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 246
    new-array v11, v11, [I

    aput v9, v11, v3

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    add-int/2addr v9, v12

    aput v9, v11, v8

    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 247
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    new-instance v8, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$a;

    invoke-direct {v8, v7}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$a;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 249
    :cond_0
    invoke-static {v7}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->kq(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 250
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u89c6\u9891"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 251
    new-array v11, v11, [I

    aput v9, v11, v3

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    add-int/2addr v9, v12

    aput v9, v11, v8

    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 252
    new-instance v8, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$a;

    invoke-direct {v8, v7}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity$a;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 253
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    :cond_1
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v7

    if-eq v4, v7, :cond_2

    const-string v7, "\n"

    .line 256
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 260
    :cond_3
    new-instance p1, Landroid/text/SpannableString;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 261
    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_4

    .line 262
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 263
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    aget v6, v4, v3

    aget v4, v4, v8

    const/16 v7, 0x11

    invoke-virtual {p1, v5, v6, v4, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    return-object p1
.end method

.method static synthetic c(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)Landroid/support/v4/widget/SwipeRefreshLayout;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dns:Landroid/support/v4/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)Ljava/text/SimpleDateFormat;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->bVZ:Ljava/text/SimpleDateFormat;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)Ljava/lang/String;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnu:Ljava/lang/String;

    return-object p0
.end method

.method public static kq(Ljava/lang/String;)Z
    .locals 2

    .line 269
    invoke-static {p0}, Ldef/bgw;->hv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 273
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "mp4"

    .line 274
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "mkv"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static kr(Ljava/lang/String;)Z
    .locals 2

    .line 278
    invoke-static {p0}, Ldef/bgw;->hv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 282
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "webp"

    .line 283
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "jpg"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "png"

    .line 284
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "bmp"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static synthetic lambda$5zc1-vZbWvQOTZOUascRKQvGO64(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->aK(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$goSzfCqQ0Ko6muH-q81jckkN3Ew(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->azP()V

    return-void
.end method

.method public static synthetic lambda$tpuO9dqLGL9Q_OppciLWxOy0R_M(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->acb()V

    return-void
.end method

.method private n(Ljava/util/List;I)Ljava/lang/String;
    .locals 3
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 192
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 195
    :cond_0
    invoke-virtual {p0, p2}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 196
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 197
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 198
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    return-object v0

    :cond_3
    :goto_0
    return-object v0
.end method


# virtual methods
.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aeq()V
    .locals 1

    .line 130
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aeq()V

    .line 131
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnt:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

    if-eqz v0, :cond_0

    .line 132
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnt:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->co(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 80
    sget v0, Lcom/mimikko/user/b$l;->activity_feedback_detail:I

    return v0
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 4

    .line 90
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    .line 91
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    const/4 p1, 0x1

    .line 92
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->eP(Z)V

    .line 94
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bma;->getUserName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnu:Ljava/lang/String;

    .line 96
    sget v0, Lcom/mimikko/user/b$i;->btn_feedback_comment:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnr:Landroid/widget/TextView;

    .line 97
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnr:Landroid/widget/TextView;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    invoke-static {v0, v1}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 98
    sget v0, Lcom/mimikko/user/b$i;->swipe_refresh:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/widget/SwipeRefreshLayout;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dns:Landroid/support/v4/widget/SwipeRefreshLayout;

    .line 99
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dns:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-array v1, p1, [I

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/support/v4/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 100
    sget v0, Lcom/mimikko/user/b$i;->recycler_view:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 101
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v1, p0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 102
    sget v0, Lcom/mimikko/user/b$h;->preference_divider:I

    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 103
    new-instance v1, Landroid/support/v7/widget/DividerItemDecoration;

    invoke-direct {v1, p0, p1}, Landroid/support/v7/widget/DividerItemDecoration;-><init>(Landroid/content/Context;I)V

    .line 104
    invoke-virtual {v1, v0}, Landroid/support/v7/widget/DividerItemDecoration;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 105
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 106
    new-instance p1, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

    invoke-direct {p1, p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnt:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

    .line 107
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnt:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 108
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnt:Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;

    new-instance v0, Lcom/mimikko/user/function/feedback/detail/-$$Lambda$FeedbackDetailActivity$goSzfCqQ0Ko6muH-q81jckkN3Ew;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/feedback/detail/-$$Lambda$FeedbackDetailActivity$goSzfCqQ0Ko6muH-q81jckkN3Ew;-><init>(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)V

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 110
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/blo;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/blo;

    iput-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dmn:Ldef/blo;

    .line 111
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->azP()V

    .line 113
    iget-boolean p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnq:Z

    if-eqz p1, :cond_0

    .line 114
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnr:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 116
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnr:Landroid/widget/TextView;

    new-instance v0, Lcom/mimikko/user/function/feedback/detail/-$$Lambda$FeedbackDetailActivity$5zc1-vZbWvQOTZOUascRKQvGO64;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/feedback/detail/-$$Lambda$FeedbackDetailActivity$5zc1-vZbWvQOTZOUascRKQvGO64;-><init>(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)V

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 119
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dns:Landroid/support/v4/widget/SwipeRefreshLayout;

    new-instance v0, Lcom/mimikko/user/function/feedback/detail/-$$Lambda$FeedbackDetailActivity$tpuO9dqLGL9Q_OppciLWxOy0R_M;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/feedback/detail/-$$Lambda$FeedbackDetailActivity$tpuO9dqLGL9Q_OppciLWxOy0R_M;-><init>(Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/support/v4/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroid/support/v4/widget/SwipeRefreshLayout$OnRefreshListener;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 289
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p3, 0x6f

    if-ne p1, p3, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 291
    iget-boolean p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dnv:Z

    if-eqz p1, :cond_0

    .line 292
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->dns:Landroid/support/v4/widget/SwipeRefreshLayout;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/support/v4/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 293
    invoke-direct {p0}, Lcom/mimikko/user/function/feedback/detail/FeedbackDetailActivity;->azQ()V

    :cond_0
    return-void
.end method
