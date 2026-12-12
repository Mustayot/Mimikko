.class Lcom/android/launcher3/x$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "InterruptibleInOutAnimator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/x;-><init>(Landroid/view/View;JFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic yA:Lcom/android/launcher3/x;


# direct methods
.method constructor <init>(Lcom/android/launcher3/x;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/android/launcher3/x$1;->yA:Lcom/android/launcher3/x;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 59
    iget-object p1, p0, Lcom/android/launcher3/x$1;->yA:Lcom/android/launcher3/x;

    const/4 v0, 0x0

    iput v0, p1, Lcom/android/launcher3/x;->mDirection:I

    return-void
.end method
