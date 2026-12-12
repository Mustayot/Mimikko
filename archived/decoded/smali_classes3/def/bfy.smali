.class public Ldef/bfy;
.super Ljava/lang/Object;
.source "DialogUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fU(Landroid/content/Context;)Landroid/app/Dialog;
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 18
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/bfp$j;->prompt_dialog_loading_progress:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 19
    invoke-static {}, Ldef/bgc;->atT()Ldef/bgc;

    move-result-object v1

    iget v1, v1, Ldef/bgc;->themeColor:I

    if-eqz v1, :cond_0

    .line 20
    sget v1, Ldef/bfp$h;->progressBar:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    .line 21
    invoke-static {}, Ldef/bgc;->atT()Ldef/bgc;

    move-result-object v2

    iget v2, v2, Ldef/bgc;->themeColor:I

    .line 20
    invoke-static {v1, v2}, Ldef/bhs;->a(Landroid/widget/ProgressBar;I)V

    .line 23
    :cond_0
    new-instance v1, Landroid/app/Dialog;

    sget v2, Ldef/bfp$l;->Dialog_Progress:I

    invoke-direct {v1, p0, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 24
    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    const/4 p0, 0x0

    .line 25
    invoke-virtual {v1, p0}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 26
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    return-object v1
.end method
