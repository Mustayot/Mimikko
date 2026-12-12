.class Lcom/android/launcher3/am$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "LauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/am;->a(Lcom/android/launcher3/Workspace$State;Landroid/view/View;Lcom/android/launcher3/BaseContainerView;ZILcom/android/launcher3/am$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Fh:Lcom/android/launcher3/am;

.field final synthetic Fk:Lcom/android/launcher3/am$a;

.field final synthetic Fl:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/launcher3/am;Landroid/view/View;Lcom/android/launcher3/am$a;)V
    .locals 0

    .line 315
    iput-object p1, p0, Lcom/android/launcher3/am$4;->Fh:Lcom/android/launcher3/am;

    iput-object p2, p0, Lcom/android/launcher3/am$4;->Fl:Landroid/view/View;

    iput-object p3, p0, Lcom/android/launcher3/am$4;->Fk:Lcom/android/launcher3/am$a;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 319
    iget-object p1, p0, Lcom/android/launcher3/am$4;->Fl:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 322
    iget-object p1, p0, Lcom/android/launcher3/am$4;->Fh:Lcom/android/launcher3/am;

    invoke-virtual {p1}, Lcom/android/launcher3/am;->lt()V

    .line 323
    iget-object p1, p0, Lcom/android/launcher3/am$4;->Fk:Lcom/android/launcher3/am$a;

    invoke-virtual {p1}, Lcom/android/launcher3/am$a;->lv()V

    return-void
.end method
