.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "BangumiListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/common/bean/a;",
        ">;"
    }
.end annotation


# instance fields
.field private cvF:Z

.field private cvG:I

.field private cvH:Landroid/support/v4/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private cvn:Landroid/graphics/Point;

.field private cvo:Ljava/lang/String;

.field private cvp:Ljava/lang/String;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 33
    sget v0, Ldef/bak$l;->item_ban_followed:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 27
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvn:Landroid/graphics/Point;

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvF:Z

    .line 30
    new-instance v0, Landroid/support/v4/util/ArrayMap;

    invoke-direct {v0}, Landroid/support/v4/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvH:Landroid/support/v4/util/ArrayMap;

    .line 34
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->mContext:Landroid/content/Context;

    .line 35
    sget v0, Ldef/bak$o;->bangumi_episode_text:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvo:Ljava/lang/String;

    .line 36
    sget v0, Ldef/bak$o;->bangumi_episode_text_all:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvp:Ljava/lang/String;

    .line 37
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 38
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v0

    sget v1, Ldef/bak$g;->bangumi_list_padding_h:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    sub-int/2addr v0, v1

    sget v1, Ldef/bak$g;->bangumi_list_padding_item_h:I

    .line 39
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    sub-int/2addr v0, p1

    div-int/lit8 v0, v0, 0x2

    .line 40
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvn:Landroid/graphics/Point;

    int-to-float v1, v0

    const v2, 0x3ee66666    # 0.45f

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Point;->set(II)V

    .line 41
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvG:I

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/common/bean/a;)V
    .locals 6

    .line 47
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvF:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 48
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvH:Landroid/support/v4/util/ArrayMap;

    invoke-virtual {p2}, Lcom/mimikko/common/bean/a;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/support/v4/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 49
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 51
    :goto_0
    sget v2, Ldef/bak$i;->cb_select:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    iget v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvG:I

    invoke-static {v2, v3}, Ldef/bhs;->a(Landroid/widget/CompoundButton;I)V

    .line 52
    sget v2, Ldef/bak$i;->title:I

    invoke-virtual {p2}, Lcom/mimikko/common/bean/a;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v2

    sget v3, Ldef/bak$i;->episode:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 53
    invoke-virtual {p2}, Lcom/mimikko/common/bean/a;->getStatus()I

    move-result v5

    if-nez v5, :cond_1

    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvo:Ljava/lang/String;

    goto :goto_1

    :cond_1
    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvp:Ljava/lang/String;

    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    invoke-virtual {p2}, Lcom/mimikko/common/bean/a;->Xv()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 53
    invoke-virtual {v2, v3, v4}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v2

    sget v3, Ldef/bak$i;->cb_select:I

    iget-boolean v4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvF:Z

    .line 55
    invoke-virtual {v2, v3, v4}, Lcom/chad/library/adapter/base/BaseViewHolder;->setGone(IZ)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v2

    sget v3, Ldef/bak$i;->cb_select:I

    .line 56
    invoke-virtual {v2, v3, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->setChecked(IZ)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v2, Ldef/bak$i;->iv_alarm_followed:I

    iget-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvF:Z

    if-nez v3, :cond_2

    .line 57
    invoke-virtual {p2}, Lcom/mimikko/common/bean/a;->Xx()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v1, 0x1

    :cond_2
    invoke-virtual {v0, v2, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setGone(IZ)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 59
    invoke-virtual {p2}, Lcom/mimikko/common/bean/a;->getCover()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvn:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvn:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    const/16 v2, 0x64

    invoke-static {p2, v0, v1, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/c;->e(Ljava/lang/String;III)Ljava/lang/String;

    move-result-object p2

    .line 61
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->mContext:Landroid/content/Context;

    sget v2, Ldef/bak$i;->cover:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method public aV(Ljava/util/List;)V
    .locals 4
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

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/common/bean/a;

    .line 73
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvH:Landroid/support/v4/util/ArrayMap;

    invoke-virtual {v1}, Lcom/mimikko/common/bean/a;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/mimikko/common/bean/a;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/support/v4/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 75
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 22
    check-cast p2, Lcom/mimikko/common/bean/a;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/common/bean/a;)V

    return-void
.end method

.method public eb(Z)V
    .locals 1

    .line 65
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvF:Z

    if-eq v0, p1, :cond_0

    .line 66
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->cvF:Z

    .line 67
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiListAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
