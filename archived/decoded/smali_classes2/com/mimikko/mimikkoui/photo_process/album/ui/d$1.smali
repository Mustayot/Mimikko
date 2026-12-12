.class Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;
.super Ljava/lang/Object;
.source "AlbumPreviewFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->aqM()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 110
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Landroid/support/v7/widget/AppCompatCheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v7/widget/AppCompatCheckBox;->isChecked()Z

    move-result p1

    .line 111
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 112
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setChecked(Z)V

    if-eqz p1, :cond_1

    .line 115
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->d(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->e(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)I

    move-result v1

    if-lt p1, v1, :cond_0

    .line 117
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->f(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)I

    move-result p1

    packed-switch p1, :pswitch_data_0

    .line 128
    sget p1, Ldef/bbg$m;->album_check_album_limit:I

    goto :goto_0

    .line 123
    :pswitch_0
    sget p1, Ldef/bbg$m;->album_check_video_limit:I

    goto :goto_0

    .line 119
    :pswitch_1
    sget p1, Ldef/bbg$m;->album_check_image_limit:I

    .line 132
    :goto_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    .line 133
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    .line 134
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v3}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->e(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)I

    move-result v3

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    iget-object v6, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v6}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->e(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v2, p1, v3, v5}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 132
    invoke-static {v1, p1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 135
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 137
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Landroid/support/v7/widget/AppCompatCheckBox;

    move-result-object p1

    invoke-virtual {p1, v7}, Landroid/support/v7/widget/AppCompatCheckBox;->setChecked(Z)V

    .line 138
    invoke-virtual {v0, v7}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setChecked(Z)V

    goto :goto_1

    .line 140
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->d(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 143
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->d(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 145
    :goto_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$1;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->d(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
