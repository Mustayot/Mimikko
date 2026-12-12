.class public Ldef/bfz;
.super Landroid/app/Dialog;
.source "PromptDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bfz$a;
    }
.end annotation


# instance fields
.field private cSb:Ldef/bga;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 34
    invoke-direct {p0, p1, v0}, Ldef/bfz;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 38
    invoke-static {p2}, Ldef/bfz;->nK(I)I

    move-result p2

    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 39
    iput-object p1, p0, Ldef/bfz;->mContext:Landroid/content/Context;

    .line 40
    new-instance p1, Ldef/bga;

    invoke-virtual {p0}, Ldef/bfz;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p0}, Ldef/bfz;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-direct {p1, p2, p0, v0}, Ldef/bga;-><init>(Landroid/content/Context;Landroid/content/DialogInterface;Landroid/view/Window;)V

    iput-object p1, p0, Ldef/bfz;->cSb:Ldef/bga;

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 1

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, v0}, Ldef/bfz;-><init>(Landroid/content/Context;I)V

    .line 45
    invoke-virtual {p0, p2}, Ldef/bfz;->setCancelable(Z)V

    .line 46
    invoke-virtual {p0, p3}, Ldef/bfz;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method

.method static synthetic c(Ldef/bfz;)Ldef/bga;
    .locals 0

    .line 27
    iget-object p0, p0, Ldef/bfz;->cSb:Ldef/bga;

    return-object p0
.end method

.method private static nK(I)I
    .locals 1

    const/high16 v0, 0x1000000

    if-lt p0, v0, :cond_0

    return p0

    .line 53
    :cond_0
    sget p0, Ldef/bfp$l;->OsDialogAlert:I

    return p0
.end method

.method static synthetic nL(I)I
    .locals 0

    .line 27
    invoke-static {p0}, Ldef/bfz;->nK(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public atK()Landroid/widget/ImageView;
    .locals 1

    .line 70
    iget-object v0, p0, Ldef/bfz;->cSb:Ldef/bga;

    invoke-virtual {v0}, Ldef/bga;->atK()Landroid/widget/ImageView;

    move-result-object v0

    return-object v0
.end method

.method public bi(Ljava/util/List;)V
    .locals 1
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Ldef/bfz;->cSb:Ldef/bga;

    invoke-virtual {v0, p1}, Ldef/bga;->bi(Ljava/util/List;)V

    return-void
.end method

.method public getButton(I)Landroid/widget/Button;
    .locals 1

    .line 74
    iget-object v0, p0, Ldef/bfz;->cSb:Ldef/bga;

    invoke-virtual {v0, p1}, Ldef/bga;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    return-object p1
.end method

.method public getListView()Landroid/widget/ListView;
    .locals 1

    .line 78
    iget-object v0, p0, Ldef/bfz;->cSb:Ldef/bga;

    invoke-virtual {v0}, Ldef/bga;->getListView()Landroid/widget/ListView;

    move-result-object v0

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 59
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 60
    iget-object p1, p0, Ldef/bfz;->cSb:Ldef/bga;

    invoke-virtual {p1}, Ldef/bga;->installContent()V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 1

    .line 65
    invoke-super {p0, p1}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 66
    iget-object v0, p0, Ldef/bfz;->cSb:Ldef/bga;

    invoke-virtual {v0, p1}, Ldef/bga;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method
