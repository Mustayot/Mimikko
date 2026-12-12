.class final Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "QuickMenuAnimationUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b;->a(IZLandroid/view/View;Landroid/support/v7/widget/RecyclerView;Ljava/lang/Runnable;)Landroid/animation/Animator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic coF:F

.field final synthetic coG:I

.field final synthetic val$child:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;FI)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b$1;->val$child:Landroid/view/View;

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b$1;->coF:F

    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b$1;->coG:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 58
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b$1;->val$child:Landroid/view/View;

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b$1;->coF:F

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 59
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b$1;->val$child:Landroid/view/View;

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b$1;->coG:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method
