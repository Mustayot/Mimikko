.class public Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "NoteListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Ldef/bau;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private bVZ:Ljava/text/SimpleDateFormat;

.field private cze:Landroid/view/View;

.field private czf:Landroid/view/View;

.field private czg:Landroid/view/View;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SimpleDateFormat"
        }
    .end annotation

    .line 34
    sget v0, Ldef/bbe$l;->item_note_list:I

    invoke-direct {p0, v0}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(I)V

    .line 35
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->mContext:Landroid/content/Context;

    .line 36
    new-instance v0, Ljava/text/SimpleDateFormat;

    sget v1, Ldef/bbe$o;->note_summary_time:I

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->bVZ:Ljava/text/SimpleDateFormat;

    .line 37
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->aob()V

    return-void
.end method

.method private aob()V
    .locals 3

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/bbe$l;->item_note_list_empty:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 81
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->setEmptyView(Landroid/view/View;)V

    .line 82
    sget v1, Ldef/bbe$i;->empty_list:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->cze:Landroid/view/View;

    .line 83
    sget v1, Ldef/bbe$i;->empty_search_tip:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->czf:Landroid/view/View;

    .line 84
    sget v1, Ldef/bbe$i;->empty_search:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->czg:Landroid/view/View;

    return-void
.end method

.method private bE(Landroid/view/View;)V
    .locals 4

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->cze:Landroid/view/View;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->cze:Landroid/view/View;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->g(Landroid/view/View;Z)V

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->czf:Landroid/view/View;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->czf:Landroid/view/View;

    if-ne v1, p1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->g(Landroid/view/View;Z)V

    .line 96
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->czg:Landroid/view/View;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->czg:Landroid/view/View;

    if-ne v1, p1, :cond_2

    const/4 v2, 0x1

    :cond_2
    invoke-direct {p0, v0, v2}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->g(Landroid/view/View;Z)V

    return-void
.end method

.method private g(Landroid/view/View;Z)V
    .locals 0

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    const/16 p2, 0x8

    .line 89
    :goto_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Ldef/bau;)V
    .locals 5

    .line 54
    sget v0, Ldef/bbe$i;->title:I

    iget-object v1, p2, Ldef/bau;->title:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 55
    sget v0, Ldef/bbe$i;->iv_note_item_arrow:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 56
    sget v1, Ldef/bbe$i;->summary:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 57
    sget v2, Ldef/bbe$i;->iv_note_item_lock:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 58
    invoke-virtual {p2}, Ldef/bau;->aoh()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/4 v3, 0x4

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 59
    invoke-virtual {p2}, Ldef/bau;->isLocked()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Ldef/bas;->cyj:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 60
    invoke-virtual {p2}, Ldef/bau;->aoh()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 61
    invoke-virtual {p2}, Ldef/bau;->aon()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 62
    sget v0, Ldef/bbe$i;->icon:I

    sget v2, Ldef/bbe$h;->ic_note_dir_memo:I

    invoke-virtual {p1, v0, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setImageResource(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    goto :goto_2

    .line 63
    :cond_2
    invoke-virtual {p2}, Ldef/bau;->aoo()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 64
    sget v0, Ldef/bbe$i;->icon:I

    sget v2, Ldef/bbe$h;->ic_note_dir_todo:I

    invoke-virtual {p1, v0, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setImageResource(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    goto :goto_2

    .line 65
    :cond_3
    invoke-virtual {p2}, Ldef/bau;->aop()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 66
    sget v0, Ldef/bbe$i;->icon:I

    sget v2, Ldef/bbe$h;->ic_note_dir_diary:I

    invoke-virtual {p1, v0, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setImageResource(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    goto :goto_2

    .line 68
    :cond_4
    sget v0, Ldef/bbe$i;->icon:I

    sget v2, Ldef/bbe$h;->ic_note_dir_icon:I

    invoke-virtual {p1, v0, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setImageResource(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 70
    :goto_2
    iget p1, p2, Ldef/bau;->childNum:I

    if-ltz p1, :cond_5

    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->mContext:Landroid/content/Context;

    sget v0, Ldef/bbe$o;->note_summary_child_num:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    iget p2, p2, Ldef/bau;->childNum:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v2, v4

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_5
    const-string p1, ""

    :goto_3
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 72
    :cond_6
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->bVZ:Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    iget-wide v3, p2, Ldef/bau;->updateTime:J

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 73
    sget p2, Ldef/bbe$i;->icon:I

    sget v0, Ldef/bbe$h;->note_thumb_letter_0:I

    invoke-virtual {p1, p2, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->setImageResource(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    :goto_4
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
            "Ldef/bau;",
            ">;)V"
        }
    .end annotation

    .line 48
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->addData(Ljava/util/Collection;)V

    return-void
.end method

.method public aoc()V
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->cze:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->bE(Landroid/view/View;)V

    return-void
.end method

.method public aod()V
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->czf:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->bE(Landroid/view/View;)V

    return-void
.end method

.method public aoe()V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->czg:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->bE(Landroid/view/View;)V

    return-void
.end method

.method public clearAll()V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 43
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->mData:Ljava/util/List;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->setNewData(Ljava/util/List;)V

    .line 44
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 22
    check-cast p2, Ldef/bau;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Ldef/bau;)V

    return-void
.end method
