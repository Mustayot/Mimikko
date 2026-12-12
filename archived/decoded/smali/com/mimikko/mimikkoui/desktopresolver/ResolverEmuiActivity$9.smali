.class Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$9;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ResolverEmuiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->f()V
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

    .line 479
    iput-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$9;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;Z)V
    .locals 1

    .line 488
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$9;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTL:Ldef/avk;

    invoke-virtual {p1}, Ldef/avk;->aaD()V

    .line 489
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$9;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->handler:Landroid/os/Handler;

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 490
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$9;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$9;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTO:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 491
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$9;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iput-object p2, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->handler:Landroid/os/Handler;

    .line 493
    :cond_0
    sget-boolean p1, Ldef/avr;->Jy:Z

    if-eqz p1, :cond_1

    .line 494
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$9;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTM:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;Z)V
    .locals 0

    .line 482
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$9;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTJ:Landroid/view/View;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 483
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$9;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTN:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method
