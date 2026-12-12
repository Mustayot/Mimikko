.class Ldef/avz$1$1;
.super Ljava/lang/Object;
.source "WindowManagerUtil.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/avz$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bVf:Ldef/avz$1;


# direct methods
.method constructor <init>(Ldef/avz$1;)V
    .locals 0

    .line 199
    iput-object p1, p0, Ldef/avz$1$1;->bVf:Ldef/avz$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 0

    .line 206
    iget-object p1, p0, Ldef/avz$1$1;->bVf:Ldef/avz$1;

    iget-object p1, p1, Ldef/avz$1;->bVe:Ldef/avz;

    invoke-virtual {p1}, Ldef/avz;->aap()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method
