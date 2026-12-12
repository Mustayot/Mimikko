.class final Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ShortcutMenuAnimationUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->a(ZLandroid/view/View;Landroid/view/View;Landroid/view/View;Ljava/lang/Runnable;)Landroid/animation/AnimatorSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic cpG:Z

.field final synthetic cpH:Landroid/view/View;


# direct methods
.method constructor <init>(ZLandroid/view/View;)V
    .locals 0

    .line 199
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$4;->cpG:Z

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$4;->cpH:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 209
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$4;->cpG:Z

    if-nez p1, :cond_0

    .line 210
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$4;->cpH:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 202
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$4;->cpG:Z

    if-eqz p1, :cond_0

    .line 203
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$4;->cpH:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method
