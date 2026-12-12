.class public Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;
.super Lcom/chad/library/adapter/base/BaseMultiItemQuickAdapter;
.source "FeedbackAnnexAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseMultiItemQuickAdapter<",
        "Lcom/mimikko/user/function/feedback/edit/c;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FeedbackAnnexAdapter"


# instance fields
.field private don:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter$a;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/feedback/edit/c;",
            ">;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1}, Lcom/chad/library/adapter/base/BaseMultiItemQuickAdapter;-><init>(Ljava/util/List;)V

    .line 31
    sget p1, Lcom/mimikko/user/b$l;->item_feedback_annex:I

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->addItemType(II)V

    .line 32
    sget p1, Lcom/mimikko/user/b$l;->item_feedback_annex_foot:I

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->addItemType(II)V

    return-void
.end method

.method private synthetic a(Lcom/chad/library/adapter/base/BaseViewHolder;Landroid/view/View;)V
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->don:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter$a;

    if-eqz v0, :cond_0

    .line 99
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->don:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter$a;

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-interface {v0, p0, p2, p1}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter$a;->onClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method private b(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/feedback/edit/c;)V
    .locals 8

    .line 54
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAf()Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    move-result-object v0

    .line 55
    sget v1, Lcom/mimikko/user/b$i;->iv_feedback_pre:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 56
    sget v2, Lcom/mimikko/user/b$i;->iv_feedback_files_del:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 57
    sget v3, Lcom/mimikko/user/b$i;->fl_feedback_files_video:I

    invoke-virtual {p1, v3}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    .line 58
    sget v4, Lcom/mimikko/user/b$i;->tv_feedback_item_upload:I

    invoke-virtual {p1, v4}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    const-string v5, ""

    .line 61
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->aqb()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 62
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->aqb()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 63
    :cond_0
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 64
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 65
    :cond_1
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAj()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 66
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAj()Ljava/lang/String;

    move-result-object v5

    .line 68
    :cond_2
    :goto_0
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v6

    iget-object v7, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v6, v7, v5, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 69
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAh()Z

    move-result v1

    const/4 v5, 0x0

    const/16 v6, 0x8

    if-eqz v1, :cond_3

    const/16 v1, 0x8

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 71
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAh()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 72
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->isDelete()Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x0

    goto :goto_2

    :cond_4
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 73
    invoke-virtual {v2}, Landroid/widget/ImageView;->getVisibility()I

    move-result v1

    if-nez v1, :cond_5

    .line 74
    invoke-virtual {v3, v6}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_5

    .line 76
    :cond_5
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->aqc()I

    move-result v1

    const/4 v4, 0x2

    if-ne v1, v4, :cond_6

    goto :goto_3

    :cond_6
    const/16 v5, 0x8

    :goto_3
    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_5

    .line 79
    :cond_7
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAg()Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->isDelete()Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_4

    :cond_8
    const/16 v5, 0x8

    :goto_4
    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 80
    invoke-virtual {v3, v6}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 81
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAg()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 82
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->mContext:Landroid/content/Context;

    sget v3, Lcom/mimikko/user/b$q;->text_msg_feedback_item_uploading:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 85
    :cond_9
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAi()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 86
    iget-object v1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->mContext:Landroid/content/Context;

    sget v3, Lcom/mimikko/user/b$q;->text_msg_feedback_item_upload_failed:I

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    :cond_a
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAl()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 90
    sget v1, Lcom/mimikko/user/b$q;->text_msg_file_lagre:I

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(I)V

    :cond_b
    :goto_5
    const-string v1, "FeedbackAnnexAdapter"

    .line 93
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " item name = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " , isUploading = "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAg()Z

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " , isUploadFail = "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAi()Z

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " , isUploadComplete = "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAh()Z

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " , isDelete = "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->isDelete()Z

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " , isFileLarge = "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->aAl()Z

    move-result p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 93
    invoke-static {v1, p2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    new-instance p2, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackAnnexAdapter$hZcN3WoQYfnijdf-LN8CY5bUIFs;

    invoke-direct {p2, p0, p1}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$FeedbackAnnexAdapter$hZcN3WoQYfnijdf-LN8CY5bUIFs;-><init>(Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;Lcom/chad/library/adapter/base/BaseViewHolder;)V

    invoke-virtual {v2, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static synthetic lambda$hZcN3WoQYfnijdf-LN8CY5bUIFs(Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;Lcom/chad/library/adapter/base/BaseViewHolder;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/feedback/edit/c;)V
    .locals 1

    .line 37
    invoke-virtual {p2}, Lcom/mimikko/user/function/feedback/edit/c;->getItemType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 42
    :pswitch_0
    sget p2, Lcom/mimikko/user/b$i;->iv_feedback_foot_pre:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 43
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p2

    invoke-virtual {p2}, Ldef/bja;->avd()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 44
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p2

    invoke-virtual {p2}, Ldef/bja;->getSkinThemeColor()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setDrawableTint(I)V

    goto :goto_0

    .line 46
    :cond_0
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$f;->feedback_camera_tint_color:I

    .line 47
    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    .line 46
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setDrawableTint(I)V

    goto :goto_0

    .line 39
    :pswitch_1
    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->b(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/feedback/edit/c;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public a(Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter$a;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->don:Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter$a;

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 25
    check-cast p2, Lcom/mimikko/user/function/feedback/edit/c;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/feedback/edit/FeedbackAnnexAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/user/function/feedback/edit/c;)V

    return-void
.end method
