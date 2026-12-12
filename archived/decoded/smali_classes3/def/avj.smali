.class public Ldef/avj;
.super Ljava/lang/Object;
.source "ToastWindow.java"


# instance fields
.field protected bUj:Landroid/widget/Toast;

.field protected context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;I)V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Ldef/avj;->context:Landroid/content/Context;

    .line 26
    new-instance v0, Landroid/widget/Toast;

    invoke-direct {v0, p1}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldef/avj;->bUj:Landroid/widget/Toast;

    .line 27
    iget-object p1, p0, Ldef/avj;->bUj:Landroid/widget/Toast;

    invoke-virtual {p1, p2}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 28
    iget-object p1, p0, Ldef/avj;->bUj:Landroid/widget/Toast;

    invoke-virtual {p1, p3}, Landroid/widget/Toast;->setDuration(I)V

    return-void
.end method


# virtual methods
.method public p(III)Ldef/avj;
    .locals 1

    .line 32
    iget-object v0, p0, Ldef/avj;->bUj:Landroid/widget/Toast;

    invoke-virtual {v0, p1, p2, p3}, Landroid/widget/Toast;->setGravity(III)V

    return-object p0
.end method

.method public release()V
    .locals 1

    .line 52
    iget-object v0, p0, Ldef/avj;->bUj:Landroid/widget/Toast;

    if-eqz v0, :cond_0

    .line 53
    iget-object v0, p0, Ldef/avj;->bUj:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    :cond_0
    return-void
.end method

.method public u(JJ)V
    .locals 2

    .line 37
    invoke-static {}, Ldef/avx;->abH()Ldef/avx;

    move-result-object v0

    new-instance v1, Ldef/avj$1;

    invoke-direct {v1, p0}, Ldef/avj$1;-><init>(Ldef/avj;)V

    invoke-virtual {v0, v1, p3, p4}, Ldef/avx;->b(Ljava/lang/Runnable;J)V

    .line 43
    invoke-static {}, Ldef/avx;->abH()Ldef/avx;

    move-result-object p3

    new-instance p4, Ldef/avj$2;

    invoke-direct {p4, p0}, Ldef/avj$2;-><init>(Ldef/avj;)V

    invoke-virtual {p3, p4, p1, p2}, Ldef/avx;->b(Ljava/lang/Runnable;J)V

    return-void
.end method
