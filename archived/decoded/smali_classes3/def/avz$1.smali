.class Ldef/avz$1;
.super Ljava/lang/Object;
.source "WindowManagerUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/avz;->aao()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bVe:Ldef/avz;


# direct methods
.method constructor <init>(Ldef/avz;)V
    .locals 0

    .line 193
    iput-object p1, p0, Ldef/avz$1;->bVe:Ldef/avz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 196
    iget-object v0, p0, Ldef/avz$1;->bVe:Ldef/avz;

    iget-object v0, v0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/avz$1;->bVe:Ldef/avz;

    iget-object v0, v0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 199
    :cond_0
    iget-object v0, p0, Ldef/avz$1;->bVe:Ldef/avz;

    iget-object v0, v0, Ldef/avz;->bUY:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x3e8

    new-instance v2, Ldef/avz$1$1;

    invoke-direct {v2, p0}, Ldef/avz$1$1;-><init>(Ldef/avz$1;)V

    invoke-static {v0, v1, v2}, Ldef/avm;->b(Landroid/view/View;ILandroid/view/animation/Animation$AnimationListener;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method
