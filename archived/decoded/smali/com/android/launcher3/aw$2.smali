.class Lcom/android/launcher3/aw$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PinchAnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/aw;->a(FFILcom/android/launcher3/ax;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic HH:Lcom/android/launcher3/ax;

.field final synthetic HI:Lcom/android/launcher3/aw;


# direct methods
.method constructor <init>(Lcom/android/launcher3/aw;Lcom/android/launcher3/ax;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/android/launcher3/aw$2;->HI:Lcom/android/launcher3/aw;

    iput-object p2, p0, Lcom/android/launcher3/aw$2;->HH:Lcom/android/launcher3/ax;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 110
    iget-object p1, p0, Lcom/android/launcher3/aw$2;->HI:Lcom/android/launcher3/aw;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/launcher3/aw;->a(Lcom/android/launcher3/aw;Z)Z

    .line 111
    iget-object p1, p0, Lcom/android/launcher3/aw$2;->HH:Lcom/android/launcher3/ax;

    invoke-virtual {p1}, Lcom/android/launcher3/ax;->reset()V

    .line 112
    iget-object p1, p0, Lcom/android/launcher3/aw$2;->HI:Lcom/android/launcher3/aw;

    invoke-static {p1}, Lcom/android/launcher3/aw;->a(Lcom/android/launcher3/aw;)Lcom/android/launcher3/Workspace;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/Workspace;->nu()V

    return-void
.end method
