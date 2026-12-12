.class public Lcom/mimikko/common/utils/AutoAdapter$a;
.super Ljava/lang/Object;
.source "AutoAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/common/utils/AutoAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private bLP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ldef/ij<",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Landroid/view/View;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private bLQ:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ldef/ij<",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Landroid/view/View;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private bLR:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ldef/is<",
            "TT;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private bLS:Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;

.field private final mContext:Landroid/content/Context;

.field private mData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mLayout:I
    .annotation build Landroid/support/annotation/LayoutRes;
    .end annotation
.end field

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Landroid/support/v4/util/ArrayMap;

    invoke-direct {v0}, Landroid/support/v4/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->bLP:Ljava/util/Map;

    .line 61
    new-instance v0, Landroid/support/v4/util/ArrayMap;

    invoke-direct {v0}, Landroid/support/v4/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->bLQ:Ljava/util/Map;

    .line 62
    new-instance v0, Landroid/support/v4/util/ArrayMap;

    invoke-direct {v0}, Landroid/support/v4/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->bLR:Ljava/util/Map;

    .line 67
    iput-object p1, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static cp(Landroid/content/Context;)Lcom/mimikko/common/utils/AutoAdapter$a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            ")",
            "Lcom/mimikko/common/utils/AutoAdapter$a<",
            "TT;>;"
        }
    .end annotation

    .line 76
    new-instance v0, Lcom/mimikko/common/utils/AutoAdapter$a;

    invoke-direct {v0, p0}, Lcom/mimikko/common/utils/AutoAdapter$a;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public XQ()Lcom/mimikko/common/utils/AutoAdapter;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/mimikko/common/utils/AutoAdapter<",
            "TT;>;"
        }
    .end annotation

    .line 110
    new-instance v0, Lcom/mimikko/common/utils/AutoAdapter;

    iget v1, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->mLayout:I

    iget-object v2, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->mData:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Lcom/mimikko/common/utils/AutoAdapter;-><init>(ILjava/util/List;)V

    .line 111
    iget-object v1, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->bLS:Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;

    if-eqz v1, :cond_0

    .line 112
    iget-object v1, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->bLS:Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;

    invoke-virtual {v0, v1}, Lcom/mimikko/common/utils/AutoAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 114
    :cond_0
    iget-object v1, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->bLP:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/mimikko/common/utils/AutoAdapter;->a(Lcom/mimikko/common/utils/AutoAdapter;Ljava/util/Map;)Ljava/util/Map;

    .line 115
    iget-object v1, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->bLQ:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/mimikko/common/utils/AutoAdapter;->b(Lcom/mimikko/common/utils/AutoAdapter;Ljava/util/Map;)Ljava/util/Map;

    .line 116
    iget-object v1, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->bLR:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/mimikko/common/utils/AutoAdapter;->c(Lcom/mimikko/common/utils/AutoAdapter;Ljava/util/Map;)Ljava/util/Map;

    .line 117
    iget-object v1, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    return-object v0
.end method

.method public a(ILdef/ij;)Lcom/mimikko/common/utils/AutoAdapter$a;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ldef/ij<",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Landroid/view/View;",
            ">;>;)",
            "Lcom/mimikko/common/utils/AutoAdapter$a<",
            "TT;>;"
        }
    .end annotation

    .line 95
    iget-object v0, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->bLP:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public a(ILdef/is;)Lcom/mimikko/common/utils/AutoAdapter$a;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ldef/is<",
            "TT;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/mimikko/common/utils/AutoAdapter$a<",
            "TT;>;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->bLR:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public a(Landroid/support/v7/widget/RecyclerView;)Lcom/mimikko/common/utils/AutoAdapter$a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v7/widget/RecyclerView;",
            ")",
            "Lcom/mimikko/common/utils/AutoAdapter$a<",
            "TT;>;"
        }
    .end annotation

    .line 80
    iput-object p1, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    return-object p0
.end method

.method public a(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)Lcom/mimikko/common/utils/AutoAdapter$a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;",
            ")",
            "Lcom/mimikko/common/utils/AutoAdapter$a<",
            "TT;>;"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->bLS:Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;

    return-object p0
.end method

.method public ag(Ljava/util/List;)Lcom/mimikko/common/utils/AutoAdapter$a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)",
            "Lcom/mimikko/common/utils/AutoAdapter$a<",
            "TT;>;"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->mData:Ljava/util/List;

    return-object p0
.end method

.method public b(ILdef/ij;)Lcom/mimikko/common/utils/AutoAdapter$a;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ldef/ij<",
            "Ljava/util/Map$Entry<",
            "TT;",
            "Landroid/view/View;",
            ">;>;)",
            "Lcom/mimikko/common/utils/AutoAdapter$a<",
            "TT;>;"
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->bLQ:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public jq(I)Lcom/mimikko/common/utils/AutoAdapter$a;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/LayoutRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/mimikko/common/utils/AutoAdapter$a<",
            "TT;>;"
        }
    .end annotation

    .line 85
    iput p1, p0, Lcom/mimikko/common/utils/AutoAdapter$a;->mLayout:I

    return-object p0
.end method
