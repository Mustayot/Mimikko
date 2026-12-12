.class public Lcom/android/launcher3/am$b;
.super Ljava/lang/Object;
.source "LauncherStateTransitionAnimation.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/am;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "b"
.end annotation


# instance fields
.field final synthetic Fh:Lcom/android/launcher3/am;

.field private final Fr:Landroid/animation/AnimatorSet;

.field private final Fs:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/am;Landroid/animation/AnimatorSet;Landroid/view/View;)V
    .locals 0

    .line 712
    iput-object p1, p0, Lcom/android/launcher3/am$b;->Fh:Lcom/android/launcher3/am;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 713
    iput-object p2, p0, Lcom/android/launcher3/am$b;->Fr:Landroid/animation/AnimatorSet;

    .line 714
    iput-object p3, p0, Lcom/android/launcher3/am$b;->Fs:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 719
    iget-object v0, p0, Lcom/android/launcher3/am$b;->Fh:Lcom/android/launcher3/am;

    iget-object v0, v0, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    iget-object v1, p0, Lcom/android/launcher3/am$b;->Fr:Landroid/animation/AnimatorSet;

    if-eq v0, v1, :cond_0

    return-void

    .line 722
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/am$b;->Fs:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 723
    iget-object v0, p0, Lcom/android/launcher3/am$b;->Fs:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 725
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/am$b;->Fr:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method
