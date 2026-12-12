.class Ldef/bga$1;
.super Ljava/lang/Object;
.source "PromptDialogController.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bga;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cSv:Ldef/bga;


# direct methods
.method constructor <init>(Ldef/bga;)V
    .locals 0

    .line 97
    iput-object p1, p0, Ldef/bga$1;->cSv:Ldef/bga;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 101
    iget-object v0, p0, Ldef/bga$1;->cSv:Ldef/bga;

    invoke-static {v0}, Ldef/bga;->a(Ldef/bga;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Ldef/bga$1;->cSv:Ldef/bga;

    invoke-static {v0}, Ldef/bga;->b(Ldef/bga;)Landroid/os/Message;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 102
    iget-object p1, p0, Ldef/bga$1;->cSv:Ldef/bga;

    invoke-static {p1}, Ldef/bga;->b(Ldef/bga;)Landroid/os/Message;

    move-result-object p1

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object p1

    goto :goto_0

    .line 103
    :cond_0
    iget-object v0, p0, Ldef/bga$1;->cSv:Ldef/bga;

    invoke-static {v0}, Ldef/bga;->c(Ldef/bga;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Ldef/bga$1;->cSv:Ldef/bga;

    invoke-static {v0}, Ldef/bga;->d(Ldef/bga;)Landroid/os/Message;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 104
    iget-object p1, p0, Ldef/bga$1;->cSv:Ldef/bga;

    invoke-static {p1}, Ldef/bga;->d(Ldef/bga;)Landroid/os/Message;

    move-result-object p1

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object p1

    goto :goto_0

    .line 105
    :cond_1
    iget-object v0, p0, Ldef/bga$1;->cSv:Ldef/bga;

    invoke-static {v0}, Ldef/bga;->e(Ldef/bga;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Ldef/bga$1;->cSv:Ldef/bga;

    invoke-static {p1}, Ldef/bga;->f(Ldef/bga;)Landroid/os/Message;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 106
    iget-object p1, p0, Ldef/bga$1;->cSv:Ldef/bga;

    invoke-static {p1}, Ldef/bga;->f(Ldef/bga;)Landroid/os/Message;

    move-result-object p1

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    .line 112
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 115
    :cond_3
    iget-object p1, p0, Ldef/bga$1;->cSv:Ldef/bga;

    invoke-static {p1}, Ldef/bga;->g(Ldef/bga;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 116
    iget-object p1, p0, Ldef/bga$1;->cSv:Ldef/bga;

    invoke-static {p1}, Ldef/bga;->i(Ldef/bga;)Landroid/os/Handler;

    move-result-object p1

    const/4 v0, 0x1

    iget-object v1, p0, Ldef/bga$1;->cSv:Ldef/bga;

    .line 117
    invoke-static {v1}, Ldef/bga;->h(Ldef/bga;)Landroid/content/DialogInterface;

    move-result-object v1

    .line 116
    invoke-virtual {p1, v0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 117
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_4
    return-void
.end method
