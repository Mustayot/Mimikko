.class Lcom/android/launcher3/am$5;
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


# direct methods
.method constructor <init>(Lcom/android/launcher3/am;Lcom/android/launcher3/am$a;)V
    .locals 0

    .line 340
    iput-object p1, p0, Lcom/android/launcher3/am$5;->Fh:Lcom/android/launcher3/am;

    iput-object p2, p0, Lcom/android/launcher3/am$5;->Fk:Lcom/android/launcher3/am$a;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 343
    iget-object p1, p0, Lcom/android/launcher3/am$5;->Fh:Lcom/android/launcher3/am;

    invoke-virtual {p1}, Lcom/android/launcher3/am;->lt()V

    .line 344
    iget-object p1, p0, Lcom/android/launcher3/am$5;->Fk:Lcom/android/launcher3/am$a;

    invoke-virtual {p1}, Lcom/android/launcher3/am$a;->lv()V

    return-void
.end method
