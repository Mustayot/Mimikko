.class Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;
.super Landroid/support/v4/view/ViewPager$SimpleOnPageChangeListener;
.source "AlbumPreviewFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->aqS()V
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

    .line 160
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-direct {p0}, Landroid/support/v4/view/ViewPager$SimpleOnPageChangeListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageSelected(I)V
    .locals 5

    .line 163
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;I)I

    .line 164
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)I

    move-result v0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Landroid/support/v7/widget/AppCompatCheckBox;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatCheckBox;->setChecked(Z)V

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Landroid/support/v7/widget/AppCompatCheckBox;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->isEnable()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatCheckBox;->setEnabled(Z)V

    .line 167
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;Ljava/lang/CharSequence;)V

    .line 169
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->aqc()I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    .line 170
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->g(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getDuration()J

    move-result-wide v3

    invoke-static {v3, v4}, Ldef/bcv;->cy(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 171
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->g(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 173
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->g(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 176
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/d$2;->cGm:Lcom/mimikko/mimikkoui/photo_process/album/ui/d;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/d;->h(Lcom/mimikko/mimikkoui/photo_process/album/ui/d;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->isEnable()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method
