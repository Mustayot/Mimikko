.class Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;
.super Ljava/lang/Object;
.source "ResolverEmuiActivity.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->aan()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 7

    .line 137
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTK:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 138
    sget-boolean v0, Ldef/avr;->Jy:Z

    if-eqz v0, :cond_0

    .line 139
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTM:Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->setLayerType(ILandroid/graphics/Paint;)V

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTK:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 142
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTM:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v3, 0x258

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v5, Landroid/view/animation/DecelerateInterpolator;

    const v6, 0x3f99999a    # 1.2f

    invoke-direct {v5, v6}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTJ:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v5, 0x14a

    invoke-virtual {v0, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 144
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTN:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v3, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2$1;

    invoke-direct {v3, p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2$1;-><init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;)V

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 151
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x3b6

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_1
    const/4 v0, 0x1

    return v0
.end method
