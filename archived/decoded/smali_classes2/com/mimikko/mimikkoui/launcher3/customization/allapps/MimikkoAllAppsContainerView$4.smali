.class Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MimikkoAllAppsContainerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->dJ(Z)Landroid/animation/Animator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)V
    .locals 0

    .line 510
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$4;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 527
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$4;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 3

    .line 513
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$4;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->c(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 515
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$4;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->d(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 517
    :cond_0
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$4;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 518
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$4;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->d(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 519
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$4;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->d(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 520
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$4;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->d(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 521
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$4;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->d(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    return-void
.end method
