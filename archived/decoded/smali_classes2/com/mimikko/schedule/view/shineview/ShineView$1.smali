.class Lcom/mimikko/schedule/view/shineview/ShineView$1;
.super Ljava/lang/Object;
.source "ShineView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/schedule/view/shineview/ShineView;-><init>(Landroid/content/Context;Lcom/mimikko/schedule/view/shineview/ShineView$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dfH:Lcom/mimikko/schedule/view/shineview/ShineView;


# direct methods
.method constructor <init>(Lcom/mimikko/schedule/view/shineview/ShineView;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView$1;->dfH:Lcom/mimikko/schedule/view/shineview/ShineView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 106
    iget-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView$1;->dfH:Lcom/mimikko/schedule/view/shineview/ShineView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mimikko/schedule/view/shineview/ShineView;->a(Lcom/mimikko/schedule/view/shineview/ShineView;F)F

    .line 107
    iget-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView$1;->dfH:Lcom/mimikko/schedule/view/shineview/ShineView;

    invoke-virtual {p1}, Lcom/mimikko/schedule/view/shineview/ShineView;->invalidate()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method
