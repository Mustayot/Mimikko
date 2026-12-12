.class public Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;
.super Lcom/chad/library/adapter/base/MultipleItemRvAdapter;
.source "UserTitleMultipleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/MultipleItemRvAdapter<",
        "Lcom/mimikko/user/adapter/title/TitleMultipleEntity;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field public static final dlO:I = 0x64

.field public static final dlP:I = 0xc8


# instance fields
.field private dlF:[I

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;[I)V
    .locals 0
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mimikko/user/adapter/title/TitleMultipleEntity;",
            ">;[I)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p2}, Lcom/chad/library/adapter/base/MultipleItemRvAdapter;-><init>(Ljava/util/List;)V

    .line 24
    iput-object p3, p0, Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;->dlF:[I

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;->mContext:Landroid/content/Context;

    .line 26
    invoke-virtual {p0}, Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;->finishInitialize()V

    return-void
.end method


# virtual methods
.method protected a(Lcom/mimikko/user/adapter/title/TitleMultipleEntity;)I
    .locals 1

    .line 31
    iget p1, p1, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;->type:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/16 p1, 0x64

    return p1

    :cond_0
    const/16 p1, 0xc8

    return p1
.end method

.method protected synthetic getViewType(Ljava/lang/Object;)I
    .locals 0

    .line 15
    check-cast p1, Lcom/mimikko/user/adapter/title/TitleMultipleEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;->a(Lcom/mimikko/user/adapter/title/TitleMultipleEntity;)I

    move-result p1

    return p1
.end method

.method public registerItemProvider()V
    .locals 4

    .line 40
    iget-object v0, p0, Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;->mProviderDelegate:Lcom/chad/library/adapter/base/util/ProviderDelegate;

    new-instance v1, Lcom/mimikko/user/adapter/title/b;

    iget-object v2, p0, Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/mimikko/user/adapter/title/b;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/chad/library/adapter/base/util/ProviderDelegate;->registerProvider(Lcom/chad/library/adapter/base/provider/BaseItemProvider;)V

    .line 41
    iget-object v0, p0, Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;->mProviderDelegate:Lcom/chad/library/adapter/base/util/ProviderDelegate;

    new-instance v1, Lcom/mimikko/user/adapter/title/a;

    iget-object v2, p0, Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/mimikko/user/adapter/title/UserTitleMultipleAdapter;->dlF:[I

    invoke-direct {v1, v2, v3}, Lcom/mimikko/user/adapter/title/a;-><init>(Landroid/content/Context;[I)V

    invoke-virtual {v0, v1}, Lcom/chad/library/adapter/base/util/ProviderDelegate;->registerProvider(Lcom/chad/library/adapter/base/provider/BaseItemProvider;)V

    return-void
.end method
