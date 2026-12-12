.class Lcom/mimikko/schedule/utils/audiopicker/b;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "AudioPickAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/schedule/utils/audiopicker/AudioFile;",
        ">;"
    }
.end annotation


# instance fields
.field private cvG:I

.field private ddU:Z

.field private mContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 27
    sget v0, Lcom/mimikko/schedule/c$l;->item_audio_picker_layout:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 28
    iput-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/b;->mContext:Landroid/content/Context;

    .line 29
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    iput p1, p0, Lcom/mimikko/schedule/utils/audiopicker/b;->cvG:I

    .line 30
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/schedule/utils/audiopicker/b;->ddU:Z

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/schedule/utils/audiopicker/AudioFile;)V
    .locals 4

    .line 36
    invoke-virtual {p2}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->isSelected()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 37
    sget v0, Lcom/mimikko/schedule/c$i;->cbx:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/AppCompatRadioButton;

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/AppCompatRadioButton;->setChecked(Z)V

    goto :goto_0

    .line 39
    :cond_0
    sget v0, Lcom/mimikko/schedule/c$i;->cbx:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/AppCompatRadioButton;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatRadioButton;->setChecked(Z)V

    .line 42
    :goto_0
    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setIsRecyclable(Z)V

    .line 43
    iget-boolean v0, p0, Lcom/mimikko/schedule/utils/audiopicker/b;->ddU:Z

    if-eqz v0, :cond_1

    .line 44
    sget v0, Lcom/mimikko/schedule/c$i;->tv_audio_title:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mimikko/schedule/utils/audiopicker/b;->mContext:Landroid/content/Context;

    sget v3, Lcom/mimikko/schedule/c$f;->white:I

    invoke-static {v1, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 45
    sget v0, Lcom/mimikko/schedule/c$i;->tv_duration:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mimikko/schedule/utils/audiopicker/b;->mContext:Landroid/content/Context;

    sget v3, Lcom/mimikko/schedule/c$f;->white:I

    invoke-static {v1, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 46
    sget v0, Lcom/mimikko/schedule/c$i;->cbx:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CompoundButton;

    iget v1, p0, Lcom/mimikko/schedule/utils/audiopicker/b;->cvG:I

    invoke-static {v0, v1}, Ldef/bhs;->a(Landroid/widget/CompoundButton;I)V

    .line 47
    sget v0, Lcom/mimikko/schedule/c$i;->audio_picker_item_surface:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/schedule/utils/audiopicker/b;->mContext:Landroid/content/Context;

    sget v3, Lcom/mimikko/schedule/c$f;->bg_color_white_trans:I

    invoke-static {v1, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 48
    sget v0, Lcom/mimikko/schedule/c$i;->audio_divider:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/schedule/utils/audiopicker/b;->mContext:Landroid/content/Context;

    const v3, 0x106000d

    invoke-static {v1, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 51
    :cond_1
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getAdapterPosition()I

    move-result v0

    invoke-virtual {p0}, Lcom/mimikko/schedule/utils/audiopicker/b;->aut()I

    move-result v1

    sub-int/2addr v1, v2

    if-ne v0, v1, :cond_2

    .line 52
    sget v0, Lcom/mimikko/schedule/c$i;->audio_divider:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 55
    :cond_2
    sget v0, Lcom/mimikko/schedule/c$i;->cbx:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 57
    sget v0, Lcom/mimikko/schedule/c$i;->tv_audio_title:I

    invoke-virtual {p2}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    sget v0, Lcom/mimikko/schedule/c$i;->tv_duration:I

    .line 58
    invoke-virtual {p2}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getDuration()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/mimikko/schedule/utils/audiopicker/i;->cK(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 21
    check-cast p2, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/schedule/utils/audiopicker/b;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/schedule/utils/audiopicker/AudioFile;)V

    return-void
.end method
