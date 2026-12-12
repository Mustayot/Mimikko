.class Lcom/mimikko/mimikkoui/float_ball/d$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FloatingWindowManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/float_ball/d;->i(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cfM:Ljava/lang/Runnable;

.field final synthetic cfN:Lcom/mimikko/mimikkoui/float_ball/d;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/float_ball/d;Ljava/lang/Runnable;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d$1;->cfN:Lcom/mimikko/mimikkoui/float_ball/d;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/d$1;->cfM:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 198
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 199
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/d$1;->cfM:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
