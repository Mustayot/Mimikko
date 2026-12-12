.class Lcom/mimikko/user/function/login/LoginActivity$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "LoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/login/LoginActivity;->l(Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dqi:Z

.field final synthetic dqj:Lcom/mimikko/user/function/login/LoginActivity;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/login/LoginActivity;Landroid/view/View;Z)V
    .locals 0

    .line 290
    iput-object p1, p0, Lcom/mimikko/user/function/login/LoginActivity$1;->dqj:Lcom/mimikko/user/function/login/LoginActivity;

    iput-object p2, p0, Lcom/mimikko/user/function/login/LoginActivity$1;->val$view:Landroid/view/View;

    iput-boolean p3, p0, Lcom/mimikko/user/function/login/LoginActivity$1;->dqi:Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 293
    iget-object p1, p0, Lcom/mimikko/user/function/login/LoginActivity$1;->val$view:Landroid/view/View;

    iget-boolean v0, p0, Lcom/mimikko/user/function/login/LoginActivity$1;->dqi:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
