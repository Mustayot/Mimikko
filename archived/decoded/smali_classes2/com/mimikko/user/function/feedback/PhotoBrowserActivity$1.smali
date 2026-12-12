.class Lcom/mimikko/user/function/feedback/PhotoBrowserActivity$1;
.super Ldef/qu;
.source "PhotoBrowserActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/qu<",
        "Landroid/graphics/drawable/Drawable;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dnm:Landroid/widget/ProgressBar;

.field final synthetic dnn:Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;Landroid/widget/ProgressBar;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity$1;->dnn:Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;

    iput-object p2, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity$1;->dnm:Landroid/widget/ProgressBar;

    invoke-direct {p0}, Ldef/qu;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/drawable/Drawable;Ldef/re;)V
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/re;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/drawable/Drawable;",
            "Ldef/re<",
            "-",
            "Landroid/graphics/drawable/Drawable;",
            ">;)V"
        }
    .end annotation

    const-string p2, "PhotoBrowserActivity"

    const-string v0, "Glide onResourceReady: "

    .line 86
    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    iget-object p2, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity$1;->dnn:Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;

    invoke-static {p2}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->a(Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;)Lcom/github/chrisbanes/photoview/PhotoView;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/github/chrisbanes/photoview/PhotoView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 88
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity$1;->dnm:Landroid/widget/ProgressBar;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;Ldef/re;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/re;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 82
    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity$1;->a(Landroid/graphics/drawable/Drawable;Ldef/re;)V

    return-void
.end method

.method public k(Landroid/graphics/drawable/Drawable;)V
    .locals 2
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 93
    invoke-super {p0, p1}, Ldef/qu;->k(Landroid/graphics/drawable/Drawable;)V

    const-string p1, "PhotoBrowserActivity"

    const-string v0, "Glide onLoadFailed: "

    .line 94
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity$1;->dnm:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 96
    iget-object p1, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity$1;->dnn:Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;->a(Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;)Lcom/github/chrisbanes/photoview/PhotoView;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity$1;->dnn:Lcom/mimikko/user/function/feedback/PhotoBrowserActivity;

    sget v1, Lcom/mimikko/user/b$h;->blank_nothing:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/github/chrisbanes/photoview/PhotoView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 114
    invoke-super {p0}, Ldef/qu;->onDestroy()V

    const-string v0, "PhotoBrowserActivity"

    const-string v1, "Glide onDestroy: "

    .line 115
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 102
    invoke-super {p0}, Ldef/qu;->onStart()V

    const-string v0, "PhotoBrowserActivity"

    const-string v1, "Glide onStart: "

    .line 103
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStop()V
    .locals 2

    const-string v0, "PhotoBrowserActivity"

    const-string v1, "Glide onStop: "

    .line 108
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    iget-object v0, p0, Lcom/mimikko/user/function/feedback/PhotoBrowserActivity$1;->dnm:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method
