.class Ldef/ayb$9;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MimikkoLauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ayb;->b(ZLcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ckB:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

.field final synthetic cky:Ldef/ayb;


# direct methods
.method constructor <init>(Ldef/ayb;Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)V
    .locals 0

    .line 704
    iput-object p1, p0, Ldef/ayb$9;->cky:Ldef/ayb;

    iput-object p2, p0, Ldef/ayb$9;->ckB:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 707
    iget-object p1, p0, Ldef/ayb$9;->ckB:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->setVisibility(I)V

    .line 708
    iget-object p1, p0, Ldef/ayb$9;->ckB:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getBlurBackgroundView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
