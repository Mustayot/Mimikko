.class Ldef/ayb$3$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MimikkoLauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ayb$3;->a(Landroid/view/View;Landroid/view/View;)Landroid/animation/AnimatorListenerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Fl:Landroid/view/View;

.field final synthetic ckA:Ldef/ayb$3;


# direct methods
.method constructor <init>(Ldef/ayb$3;Landroid/view/View;)V
    .locals 0

    .line 144
    iput-object p1, p0, Ldef/ayb$3$1;->ckA:Ldef/ayb$3;

    iput-object p2, p0, Ldef/ayb$3$1;->Fl:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 148
    iget-object p1, p0, Ldef/ayb$3$1;->Fl:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
