.class Ldef/axx$a;
.super Ljava/lang/Object;
.source "CheckLongPressHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/axx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic chK:Ldef/axx;


# direct methods
.method constructor <init>(Ldef/axx;)V
    .locals 0

    .line 31
    iput-object p1, p0, Ldef/axx$a;->chK:Ldef/axx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 33
    iget-object v0, p0, Ldef/axx$a;->chK:Ldef/axx;

    invoke-static {v0}, Ldef/axx;->a(Ldef/axx;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/axx$a;->chK:Ldef/axx;

    invoke-static {v0}, Ldef/axx;->b(Ldef/axx;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 35
    iget-object v0, p0, Ldef/axx$a;->chK:Ldef/axx;

    invoke-static {v0}, Ldef/axx;->c(Ldef/axx;)Landroid/view/View$OnLongClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 36
    iget-object v0, p0, Ldef/axx$a;->chK:Ldef/axx;

    invoke-static {v0}, Ldef/axx;->c(Ldef/axx;)Landroid/view/View$OnLongClickListener;

    move-result-object v0

    iget-object v1, p0, Ldef/axx$a;->chK:Ldef/axx;

    invoke-static {v1}, Ldef/axx;->a(Ldef/axx;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/View$OnLongClickListener;->onLongClick(Landroid/view/View;)Z

    move-result v0

    goto :goto_0

    .line 38
    :cond_0
    iget-object v0, p0, Ldef/axx$a;->chK:Ldef/axx;

    invoke-static {v0}, Ldef/axx;->a(Ldef/axx;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->performLongClick()Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    .line 41
    iget-object v0, p0, Ldef/axx$a;->chK:Ldef/axx;

    invoke-static {v0}, Ldef/axx;->a(Ldef/axx;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    .line 42
    iget-object v0, p0, Ldef/axx$a;->chK:Ldef/axx;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldef/axx;->a(Ldef/axx;Z)Z

    :cond_1
    return-void
.end method
