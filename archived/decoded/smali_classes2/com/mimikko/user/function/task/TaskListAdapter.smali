.class public Lcom/mimikko/user/function/task/TaskListAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "TaskListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/user/function/task/d;",
        ">;"
    }
.end annotation


# static fields
.field private static final dtG:I = 0x0

.field private static final dtH:I = 0x2

.field private static final dtI:I = 0x4


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 2
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/task/d;",
            ">;)V"
        }
    .end annotation

    .line 34
    sget v0, Lcom/mimikko/user/b$l;->item_task_list:I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(ILjava/util/List;)V

    return-void
.end method

.method private b(Lcom/mimikko/user/function/task/d;)Landroid/content/res/ColorStateList;
    .locals 2

    .line 61
    iget-boolean v0, p1, Lcom/mimikko/user/function/task/d;->exchanged:Z

    if-eqz v0, :cond_0

    sget p1, Lcom/mimikko/user/b$f;->color_task_list_go_review:I

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/TaskListAdapter;->getColor(I)I

    move-result p1

    goto :goto_0

    .line 62
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    iget p1, p1, Lcom/mimikko/user/function/task/d;->taskId:I

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/task/b;->nu(I)Z

    move-result p1

    if-eqz p1, :cond_1

    sget p1, Lcom/mimikko/user/b$f;->color_task_list_go_reward:I

    .line 63
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/TaskListAdapter;->getColor(I)I

    move-result p1

    goto :goto_0

    :cond_1
    sget p1, Lcom/mimikko/user/b$f;->color_task_list_go_do:I

    .line 64
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/TaskListAdapter;->getColor(I)I

    move-result p1

    :goto_0
    const v0, 0x10100a7

    .line 66
    invoke-static {p1}, Ldef/bgr;->nV(I)I

    move-result v1

    .line 65
    invoke-static {v0, p1, v1}, Ldef/bgr;->s(III)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1
.end method

.method private getColor(I)I
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 81
    iget-object v0, p0, Lcom/mimikko/user/function/task/TaskListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    return p1
.end method

.method private getDrawable(I)Landroid/graphics/drawable/Drawable;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 77
    iget-object v0, p0, Lcom/mimikko/user/function/task/TaskListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/task/d;)V
    .locals 6

    .line 39
    sget v0, Lcom/mimikko/user/b$i;->iv_task_list_icon:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 40
    sget v1, Lcom/mimikko/user/b$i;->tv_task_list_name:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 41
    sget v2, Lcom/mimikko/user/b$i;->btn_task_list:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 42
    sget v3, Lcom/mimikko/user/b$i;->tv_task_list_coin_num:I

    invoke-virtual {p1, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 43
    iget-object v4, p2, Lcom/mimikko/user/function/task/d;->name:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 44
    iget-object v1, p2, Lcom/mimikko/user/function/task/d;->summary:Ljava/lang/String;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 46
    invoke-static {}, Ldef/bid;->auF()Ldef/bid;

    move-result-object v1

    iget-object v4, p0, Lcom/mimikko/user/function/task/TaskListAdapter;->mContext:Landroid/content/Context;

    iget-object v5, p2, Lcom/mimikko/user/function/task/d;->cover:Ljava/lang/String;

    invoke-virtual {v1, v4, v5, v0}, Ldef/bid;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 47
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    iget v1, p2, Lcom/mimikko/user/function/task/d;->taskId:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->nu(I)Z

    move-result v0

    .line 48
    sget-object v1, Lcom/mimikko/user/function/task/TaskListAdapter;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " task Id = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p2, Lcom/mimikko/user/function/task/d;->taskId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " isFinished = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    iget-boolean v1, p2, Lcom/mimikko/user/function/task/d;->exchanged:Z

    if-eqz v1, :cond_0

    const-string v0, "\u53bb\u590d\u4e60"

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    const-string v0, "\u9886\u53d6\u5956\u52b1"

    goto :goto_0

    :cond_1
    const-string v0, "\u53bb\u5b8c\u6210"

    .line 50
    :goto_0
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    invoke-direct {p0, p2}, Lcom/mimikko/user/function/task/TaskListAdapter;->b(Lcom/mimikko/user/function/task/d;)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-static {v2, v0}, Ldef/bhs;->a(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    .line 53
    iget v0, p2, Lcom/mimikko/user/function/task/d;->dtY:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    sget v0, Lcom/mimikko/user/b$h;->ic_reward_coin:I

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/task/TaskListAdapter;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_1

    :cond_2
    move-object v0, v2

    .line 54
    :goto_1
    invoke-virtual {v3, v0, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 56
    iget-boolean p2, p2, Lcom/mimikko/user/function/task/d;->exchanged:Z

    if-eqz p2, :cond_3

    const/4 p2, 0x4

    goto :goto_2

    :cond_3
    const/4 p2, 0x0

    :goto_2
    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 57
    sget p2, Lcom/mimikko/user/b$i;->btn_task_list:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 27
    check-cast p2, Lcom/mimikko/user/function/task/d;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/task/TaskListAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/task/d;)V

    return-void
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/task/d;",
            ">;)V"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lcom/mimikko/user/function/task/TaskListAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 72
    iget-object v0, p0, Lcom/mimikko/user/function/task/TaskListAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 73
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/TaskListAdapter;->notifyDataSetChanged()V

    return-void
.end method
