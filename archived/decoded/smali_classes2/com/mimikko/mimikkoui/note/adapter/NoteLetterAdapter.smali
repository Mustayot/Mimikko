.class public Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "NoteLetterAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Ldef/bav;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private color:I

.field private czc:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bav;",
            ">;"
        }
    .end annotation
.end field

.field private czd:Z


# direct methods
.method public constructor <init>(Ljava/util/List;IZ)V
    .locals 1
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/bav;",
            ">;IZ)V"
        }
    .end annotation

    .line 33
    sget v0, Ldef/bbe$l;->item_note_letter:I

    invoke-direct {p0, v0, p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    .line 34
    iput p2, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->color:I

    .line 35
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->czc:Ljava/util/List;

    .line 36
    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->czd:Z

    return-void
.end method


# virtual methods
.method protected a(Landroid/widget/CheckBox;)V
    .locals 4

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bbe$h;->ic_note_letter_select:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object v0

    .line 75
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/bbe$h;->ic_note_letter_selected:I

    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object v1

    .line 76
    iget v2, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->color:I

    invoke-virtual {v1, v2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->setTint(I)V

    .line 77
    invoke-static {v0, v1}, Ldef/bgu;->a(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    .line 78
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Ldef/bav;)V
    .locals 8

    .line 41
    sget v0, Ldef/bbe$i;->tv_note_letter_desc:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 42
    sget v1, Ldef/bbe$i;->iv_note_letter_img:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 43
    sget v2, Ldef/bbe$i;->iv_note_letter_lock:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 44
    sget v3, Ldef/bbe$i;->iv_note_letter_foreg:I

    invoke-virtual {p1, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 45
    sget v4, Ldef/bbe$i;->cb_note_letter_choose:I

    invoke-virtual {p1, v4}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/CheckBox;

    .line 46
    invoke-virtual {p2}, Ldef/bav;->aoq()Z

    move-result v5

    const/4 v6, 0x0

    const/16 v7, 0x8

    if-eqz v5, :cond_3

    .line 47
    iget-boolean v5, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->czd:Z

    if-eqz v5, :cond_0

    const/16 v5, 0x8

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 48
    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->czd:Z

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 49
    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->czd:Z

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    const/16 v6, 0x8

    :goto_2
    invoke-virtual {v4, v6}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 50
    iget-object p1, p1, Lcom/chad/library/adapter/base/BaseViewHolder;->itemView:Landroid/view/View;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->czd:Z

    invoke-virtual {p1, v2}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_3

    .line 52
    :cond_3
    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 53
    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 54
    invoke-virtual {v4, v6}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 55
    iget-object p1, p1, Lcom/chad/library/adapter/base/BaseViewHolder;->itemView:Landroid/view/View;

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 57
    :goto_3
    iget-boolean p1, p2, Ldef/bav;->czx:Z

    invoke-virtual {v4, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 58
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->mContext:Landroid/content/Context;

    iget-object v2, p2, Ldef/bav;->czu:Landroid/net/Uri;

    invoke-static {p1, v2, v1}, Ldef/bbb;->a(Landroid/content/Context;Landroid/net/Uri;Landroid/widget/ImageView;)V

    .line 59
    iget-object p1, p2, Ldef/bav;->desc:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    invoke-virtual {p0, v4}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->a(Landroid/widget/CheckBox;)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 24
    check-cast p2, Ldef/bav;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Ldef/bav;)V

    return-void
.end method

.method protected gO(Ljava/lang/String;)V
    .locals 3

    .line 66
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->czc:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bav;

    .line 67
    iget-object v2, v1, Ldef/bav;->id:Ljava/lang/String;

    invoke-static {v2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    iput-boolean v2, v1, Ldef/bav;->czx:Z

    goto :goto_0

    .line 69
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/adapter/NoteLetterAdapter;->notifyDataSetChanged()V

    return-void
.end method
