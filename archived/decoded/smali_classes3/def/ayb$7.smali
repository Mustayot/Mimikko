.class Ldef/ayb$7;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MimikkoLauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ayb;->a(ZLcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V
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

    .line 587
    iput-object p1, p0, Ldef/ayb$7;->cky:Ldef/ayb;

    iput-object p2, p0, Ldef/ayb$7;->ckB:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 590
    iget-object p1, p0, Ldef/ayb$7;->ckB:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->setVisibility(I)V

    return-void
.end method
