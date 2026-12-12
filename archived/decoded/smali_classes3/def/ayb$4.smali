.class Ldef/ayb$4;
.super Ljava/lang/Object;
.source "MimikkoLauncherStateTransitionAnimation.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ayb;->a(Landroid/view/View;Lcom/android/launcher3/BaseContainerView;ZILjava/lang/Runnable;Lcom/android/launcher3/am$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cky:Ldef/ayb;


# direct methods
.method constructor <init>(Ldef/ayb;)V
    .locals 0

    .line 283
    iput-object p1, p0, Ldef/ayb$4;->cky:Ldef/ayb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 286
    iget-object p1, p0, Ldef/ayb$4;->cky:Ldef/ayb;

    invoke-static {p1}, Ldef/ayb;->b(Ldef/ayb;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragLayer;->px()V

    return-void
.end method
