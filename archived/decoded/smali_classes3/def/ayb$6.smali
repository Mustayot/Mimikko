.class Ldef/ayb$6;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MimikkoLauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ayb;->a(Landroid/view/View;Lcom/android/launcher3/BaseContainerView;ZILcom/android/launcher3/am$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Fk:Lcom/android/launcher3/am$a;

.field final synthetic Fl:Landroid/view/View;

.field final synthetic cky:Ldef/ayb;


# direct methods
.method constructor <init>(Ldef/ayb;Landroid/view/View;Lcom/android/launcher3/am$a;)V
    .locals 0

    .line 446
    iput-object p1, p0, Ldef/ayb$6;->cky:Ldef/ayb;

    iput-object p2, p0, Ldef/ayb$6;->Fl:Landroid/view/View;

    iput-object p3, p0, Ldef/ayb$6;->Fk:Lcom/android/launcher3/am$a;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 450
    iget-object p1, p0, Ldef/ayb$6;->Fl:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 453
    iget-object p1, p0, Ldef/ayb$6;->cky:Ldef/ayb;

    invoke-static {p1}, Ldef/ayb;->d(Ldef/ayb;)V

    .line 454
    iget-object p1, p0, Ldef/ayb$6;->Fk:Lcom/android/launcher3/am$a;

    invoke-virtual {p1}, Lcom/android/launcher3/am$a;->lv()V

    return-void
.end method
