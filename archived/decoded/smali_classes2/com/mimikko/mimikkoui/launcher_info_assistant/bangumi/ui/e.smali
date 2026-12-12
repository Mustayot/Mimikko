.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;
.super Ldef/bfw;
.source "FollowBangumiPageFragment.java"

# interfaces
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;
.implements Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$c;


# static fields
.field private static final TAG:Ljava/lang/String; = "FollowBangumiPageFragme"

.field public static final cvh:Ljava/lang/String; = "tab_model"


# instance fields
.field private cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

.field private cvZ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;

.field cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

.field cvk:Landroid/support/v7/widget/RecyclerView$ItemDecoration;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ldef/bfw;-><init>()V

    return-void
.end method

.method private aR(Ljava/util/List;)V
    .locals 4
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;)V"
        }
    .end annotation

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 100
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/common/bean/a;

    .line 101
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    iget v2, v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    if-eqz v2, :cond_1

    .line 102
    invoke-virtual {v1}, Lcom/mimikko/common/bean/a;->Xs()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    iget v3, v3, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    if-ne v2, v3, :cond_0

    .line 103
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const-string p1, "FollowBangumiPageFragme"

    .line 106
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "refreshData .."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    iget-object v2, v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "weekList.size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->clearAll()V

    .line 108
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 109
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->auv()V

    goto :goto_1

    .line 111
    :cond_3
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->addAll(Ljava/util/Collection;)V

    :goto_1
    return-void
.end method

.method private synthetic agD()V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvZ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;->refresh()V

    return-void
.end method

.method public static c(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;)Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;
    .locals 3
    .param p0    # Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 38
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;-><init>()V

    .line 39
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "tab_model"

    .line 40
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 41
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method public static synthetic lambda$ppw4mCAMuYBv_pXghktYYVPPaWg(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->agD()V

    return-void
.end method


# virtual methods
.method public aS(Ljava/util/List;)V
    .locals 0
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;)V"
        }
    .end annotation

    .line 123
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->aR(Ljava/util/List;)V

    return-void
.end method

.method public aW(Ljava/util/List;)V
    .locals 1
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 163
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    if-eqz v0, :cond_0

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->aV(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public ahz()V
    .locals 0

    return-void
.end method

.method public amO()V
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->auw()V

    return-void
.end method

.method public amP()V
    .locals 2

    const-string v0, "FollowBangumiPageFragme"

    const-string v1, "onLoadError"

    .line 128
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->aut()I

    move-result v0

    if-nez v0, :cond_0

    .line 130
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->auu()V

    :cond_0
    return-void
.end method

.method public amQ()Ljava/util/List;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;"
        }
    .end annotation

    .line 137
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->getData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    .line 138
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->getData()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_0
    return-object v0
.end method

.method public ec(Z)V
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    if-eqz v0, :cond_0

    .line 157
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->eb(Z)V

    :cond_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 48
    sget v0, Ldef/bak$l;->layout_common_list:I

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 58
    invoke-super {p0, p1}, Ldef/bfw;->onCreate(Landroid/os/Bundle;)V

    .line 59
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "tab_model"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    const-string p1, "FollowBangumiPageFragme"

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCrate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    if-eqz p1, :cond_3

    .line 64
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 65
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->getParentFragment()Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvZ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;

    .line 66
    new-instance v0, Ldef/bgm;

    sget v1, Ldef/bak$g;->bangumi_list_padding_item_h:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    sget v2, Ldef/bak$g;->bangumi_list_padding_item_v:I

    .line 67
    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    invoke-direct {v0, v1, p1}, Ldef/bgm;-><init>(II)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvk:Landroid/support/v7/widget/RecyclerView$ItemDecoration;

    .line 68
    new-instance p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    .line 69
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$e$ppw4mCAMuYBv_pXghktYYVPPaWg;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$e$ppw4mCAMuYBv_pXghktYYVPPaWg;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;)V

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 70
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 71
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvZ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;->ana()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 72
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->amP()V

    goto :goto_1

    .line 74
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvZ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;->amQ()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->aR(Ljava/util/List;)V

    .line 76
    :goto_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvZ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    iget v0, v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    invoke-interface {p1, v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;->a(ILcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;)V

    .line 77
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvZ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;->ane()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 78
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->eb(Z)V

    .line 79
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvZ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;->anf()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->aV(Ljava/util/List;)V

    :cond_2
    return-void

    .line 62
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "null args BanTabModel"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onItemClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 143
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/common/bean/a;

    if-nez p1, :cond_0

    return-void

    .line 147
    :cond_0
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvZ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;

    invoke-interface {p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;->ane()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 148
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvZ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$d;->gG(Ljava/lang/String;)V

    goto :goto_0

    .line 150
    :cond_1
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getSource()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p3, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->h(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 4
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 85
    invoke-super {p0, p1, p2}, Ldef/bfw;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 86
    sget p2, Ldef/bak$i;->recycler_view:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/RecyclerView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 87
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance p2, Landroid/support/v7/widget/GridLayoutManager;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->mContext:Landroid/content/Context;

    const/4 v1, 0x2

    invoke-direct {p2, v0, v1}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 88
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvk:Landroid/support/v7/widget/RecyclerView$ItemDecoration;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 89
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setClipToPadding(Z)V

    .line 90
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 91
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    sget v0, Ldef/bak$g;->bangumi_list_padding_h:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    sget v1, Ldef/bak$g;->all_bangumi_list_padding_top:I

    .line 92
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    sget v2, Ldef/bak$g;->bangumi_list_padding_h:I

    .line 93
    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    sget v3, Ldef/bak$g;->all_bangumi_list_padding_bottom:I

    .line 94
    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    .line 91
    invoke-virtual {p2, v0, v1, v2, p1}, Landroid/support/v7/widget/RecyclerView;->setPadding(IIII)V

    .line 95
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/e;->cvJ:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    return-void
.end method
