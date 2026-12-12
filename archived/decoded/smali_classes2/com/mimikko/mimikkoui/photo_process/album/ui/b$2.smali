.class Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;
.super Ljava/lang/Object;
.source "AlbumFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/ui/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)V
    .locals 0

    .line 334
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic lambda$lojRI3r0D4GSgU18NVBcXvWvd2E(Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->w(Landroid/view/View;I)V

    return-void
.end method

.method private synthetic w(Landroid/view/View;I)V
    .locals 0

    .line 343
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, p2, :cond_0

    .line 344
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;I)I

    .line 345
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->e(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)I

    move-result p2

    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;I)V

    .line 346
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->f(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Landroid/support/v7/widget/GridLayoutManager;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/GridLayoutManager;->scrollToPosition(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 337
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    move-result-object p1

    if-nez p1, :cond_0

    .line 338
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 339
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 340
    invoke-static {v2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->d(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    .line 341
    invoke-static {v3}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Ljava/util/List;

    move-result-object v3

    new-instance v4, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$b$2$lojRI3r0D4GSgU18NVBcXvWvd2E;

    invoke-direct {v4, p0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/-$$Lambda$b$2$lojRI3r0D4GSgU18NVBcXvWvd2E;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;)V

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/photo_process/album/api/widget/Widget;Ljava/util/List;Ldef/bcf;)V

    .line 338
    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;Lcom/mimikko/mimikkoui/photo_process/album/ui/a;)Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    .line 349
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->isShowing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 350
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/b$2;->cGb:Lcom/mimikko/mimikkoui/photo_process/album/ui/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/b;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/b;)Lcom/mimikko/mimikkoui/photo_process/album/ui/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/a;->show()V

    :cond_1
    return-void
.end method
