.class Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FloatingButtonMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->a(Landroid/view/View;ZLjava/lang/Runnable;)Landroid/animation/Animator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cCA:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;

.field final synthetic cCz:Ljava/lang/Runnable;

.field final synthetic cpB:Z

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;ZLandroid/view/View;Ljava/lang/Runnable;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$1;->cCA:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;

    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$1;->cpB:Z

    iput-object p3, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$1;->val$view:Landroid/view/View;

    iput-object p4, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$1;->cCz:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 200
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$1;->cpB:Z

    if-nez p1, :cond_0

    .line 201
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$1;->val$view:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 203
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$1;->cCz:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 204
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$1;->cCz:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 193
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$1;->cpB:Z

    if-eqz p1, :cond_0

    .line 194
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$1;->val$view:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method
