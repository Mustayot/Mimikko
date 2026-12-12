.class final Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ShortcutMenuAnimationUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->a(IZLandroid/view/View;Landroid/support/v7/widget/RecyclerView;Ljava/lang/Runnable;)Landroid/animation/Animator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic Mu:Ljava/lang/Runnable;

.field final synthetic cpB:Z

.field final synthetic cpC:I


# direct methods
.method constructor <init>(ZILjava/lang/Runnable;)V
    .locals 0

    .line 120
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$2;->cpB:Z

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$2;->cpC:I

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$2;->Mu:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    const-string p1, "ShortcutMenuAnimationUtil"

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAnimationEnd: isShow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$2;->cpB:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", allAnimateDuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$2;->cpC:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$2;->Mu:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 125
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$2;->Mu:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
