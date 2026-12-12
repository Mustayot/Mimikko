.class public abstract Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "BaseRecyclerAdapter.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "TT;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;",
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;"
    }
.end annotation


# static fields
.field private static final STATE_DEFAULT:I = 0x0

.field public static final cVM:Z = false

.field private static final cVN:I = -0x1

.field private static final cVO:I = -0x2

.field private static final cVP:I = -0x3

.field private static final cVQ:I = -0x4

.field private static final cVR:I = 0x1

.field private static final cVS:I = 0x2

.field private static final cVT:I = 0x3


# instance fields
.field private cVU:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

.field private cVV:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;

.field private cVW:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

.field private cVX:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;

.field mOnScrollListener:Landroid/support/v7/widget/RecyclerView$OnScrollListener;

.field private mState:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 62
    invoke-direct {p0, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(I)V

    const/4 p1, 0x0

    .line 49
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    .line 282
    new-instance p1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$2;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$2;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mOnScrollListener:Landroid/support/v7/widget/RecyclerView$OnScrollListener;

    .line 63
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->init()V

    return-void
.end method

.method public constructor <init>(ILjava/util/List;)V
    .locals 0
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    const/4 p1, 0x0

    .line 49
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    .line 282
    new-instance p1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$2;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$2;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mOnScrollListener:Landroid/support/v7/widget/RecyclerView$OnScrollListener;

    .line 53
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->init()V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 57
    invoke-direct {p0, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(Ljava/util/List;)V

    const/4 p1, 0x0

    .line 49
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    .line 282
    new-instance p1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$2;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$2;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mOnScrollListener:Landroid/support/v7/widget/RecyclerView$OnScrollListener;

    .line 58
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->init()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)Landroid/content/Context;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic auB()Ljava/lang/String;
    .locals 1

    .line 20
    sget-object v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)Landroid/content/Context;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)Landroid/content/Context;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)Landroid/content/Context;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)Landroid/content/Context;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private init()V
    .locals 1

    .line 67
    new-instance v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/h;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/h;-><init>()V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;)V

    .line 68
    new-instance v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/d;-><init>()V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 69
    new-instance v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/e;-><init>()V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 70
    new-instance v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/c;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/c;-><init>()V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->setLoadMoreView(Lcom/chad/library/adapter/base/loadmore/LoadMoreView;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVU:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    .line 167
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVU:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    if-eqz p1, :cond_0

    .line 168
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVU:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    :cond_0
    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVV:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVX:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;

    return-void
.end method

.method public addAll(Ljava/util/Collection;)V
    .locals 0
    .param p1    # Ljava/util/Collection;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TT;>;)V"
        }
    .end annotation

    .line 80
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->addData(Ljava/util/Collection;)V

    return-void
.end method

.method public final auA()Z
    .locals 2

    .line 233
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aut()I
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public final auu()V
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVU:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    .line 185
    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    .line 186
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public final auv()V
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVW:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    .line 207
    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    .line 208
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public final auw()V
    .locals 1

    const/4 v0, 0x0

    .line 216
    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    .line 217
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public final aux()Z
    .locals 1

    .line 221
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->auy()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->auz()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->auA()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public final auy()Z
    .locals 2

    .line 225
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final auz()Z
    .locals 2

    .line 229
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVW:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    .line 174
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVW:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    if-eqz p1, :cond_0

    .line 175
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVW:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    :cond_0
    return-void
.end method

.method public clearAll()V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mData:Ljava/util/List;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->setNewData(Ljava/util/List;)V

    .line 76
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public co(Landroid/content/Context;)V
    .locals 1

    .line 271
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVV:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;

    if-eqz v0, :cond_0

    .line 272
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVV:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;->co(Landroid/content/Context;)V

    .line 274
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVU:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    if-eqz v0, :cond_1

    .line 275
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVU:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;->co(Landroid/content/Context;)V

    .line 277
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVW:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    if-eqz v0, :cond_2

    .line 278
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVW:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;->co(Landroid/content/Context;)V

    :cond_2
    return-void
.end method

.method public getItemCount()I
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 94
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->aux()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 96
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->aux()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 97
    sget-object v0, Lcom/chad/library/adapter/base/BaseQuickAdapter;->TAG:Ljava/lang/String;

    const-string v1, "You can not call method showLoading() or showLoadFailed() with a empty data list."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/4 v0, 0x0

    .line 100
    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    .line 101
    invoke-super {p0}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItemCount()I

    move-result v0

    return v0
.end method

.method public getItemViewType(I)I
    .locals 2

    .line 106
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 p1, -0x2

    return p1

    .line 108
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const/4 p1, -0x3

    return p1

    .line 110
    :cond_1
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    const/4 p1, -0x4

    return p1

    .line 113
    :cond_2
    invoke-super {p0, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItemViewType(I)I

    move-result p1

    return p1
.end method

.method public onAttachedToRecyclerView(Landroid/support/v7/widget/RecyclerView;)V
    .locals 2

    .line 239
    invoke-super {p0, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->onAttachedToRecyclerView(Landroid/support/v7/widget/RecyclerView;)V

    .line 243
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v0, v0, Landroid/support/v7/widget/GridLayoutManager;

    if-eqz v0, :cond_0

    .line 244
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/GridLayoutManager;

    .line 245
    invoke-virtual {p1}, Landroid/support/v7/widget/GridLayoutManager;->getSpanSizeLookup()Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;

    move-result-object v0

    .line 246
    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$1;

    invoke-direct {v1, p0, p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$1;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;Landroid/support/v7/widget/GridLayoutManager;Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;)V

    invoke-virtual {p1, v1}, Landroid/support/v7/widget/GridLayoutManager;->setSpanSizeLookup(Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 20
    check-cast p1, Lcom/chad/library/adapter/base/BaseViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->onBindViewHolder(Lcom/chad/library/adapter/base/BaseViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/chad/library/adapter/base/BaseViewHolder;I)V
    .locals 1

    .line 134
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->getItemViewType(I)I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 145
    invoke-super {p0, p1, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->onBindViewHolder(Lcom/chad/library/adapter/base/BaseViewHolder;I)V

    goto :goto_0

    .line 136
    :pswitch_0
    iget-object p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVV:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;->a(Lcom/chad/library/adapter/base/BaseViewHolder;)V

    goto :goto_0

    .line 139
    :pswitch_1
    iget-object p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVU:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;->a(Lcom/chad/library/adapter/base/BaseViewHolder;)V

    goto :goto_0

    .line 142
    :pswitch_2
    iget-object p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVW:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;->a(Lcom/chad/library/adapter/base/BaseViewHolder;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch -0x4
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 20
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/chad/library/adapter/base/BaseViewHolder;
    .locals 1

    .line 118
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    packed-switch p2, :pswitch_data_0

    .line 127
    invoke-super {p0, p1, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    return-object p1

    .line 121
    :pswitch_0
    iget-object p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVV:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;

    invoke-virtual {p2, v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;->a(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    return-object p1

    .line 123
    :pswitch_1
    iget-object p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVU:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {p2, v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;->a(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    return-object p1

    .line 125
    :pswitch_2
    iget-object p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVW:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;

    invoke-virtual {p2, v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;->a(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch -0x4
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onDetachedFromRecyclerView(Landroid/support/v7/widget/RecyclerView;)V
    .locals 0
    .param p1    # Landroid/support/v7/widget/RecyclerView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 264
    invoke-super {p0, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->onDetachedFromRecyclerView(Landroid/support/v7/widget/RecyclerView;)V

    return-void
.end method

.method public onRefreshed()V
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVX:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;

    if-eqz v0, :cond_0

    .line 153
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVX:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;->onRefreshed()V

    :cond_0
    return-void
.end method

.method public final showLoading()V
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->cVV:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/b;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 196
    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->mState:I

    .line 197
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
