.class Lcom/android/launcher3/Hotseat$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Hotseat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Hotseat;->a(Lcom/android/launcher3/dynamicui/b;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic xe:Lcom/android/launcher3/Hotseat;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Hotseat;)V
    .locals 0

    .line 224
    iput-object p1, p0, Lcom/android/launcher3/Hotseat$2;->xe:Lcom/android/launcher3/Hotseat;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 227
    iget-object p1, p0, Lcom/android/launcher3/Hotseat$2;->xe:Lcom/android/launcher3/Hotseat;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/launcher3/Hotseat;->a(Lcom/android/launcher3/Hotseat;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;

    return-void
.end method
