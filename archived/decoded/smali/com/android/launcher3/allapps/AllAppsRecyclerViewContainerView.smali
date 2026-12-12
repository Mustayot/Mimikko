.class public Lcom/android/launcher3/allapps/AllAppsRecyclerViewContainerView;
.super Landroid/widget/RelativeLayout;
.source "AllAppsRecyclerViewContainerView.java"

# interfaces
.implements Lcom/android/launcher3/BubbleTextView$a;


# instance fields
.field private final sN:Lcom/android/launcher3/ClickShadowView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerViewContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 46
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerViewContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 52
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p2

    .line 53
    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object p2

    .line 55
    new-instance p3, Lcom/android/launcher3/ClickShadowView;

    invoke-direct {p3, p1}, Lcom/android/launcher3/ClickShadowView;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerViewContainerView;->sN:Lcom/android/launcher3/ClickShadowView;

    .line 58
    iget p1, p2, Lcom/android/launcher3/k;->wa:I

    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerViewContainerView;->sN:Lcom/android/launcher3/ClickShadowView;

    invoke-virtual {p2}, Lcom/android/launcher3/ClickShadowView;->getExtraSize()I

    move-result p2

    add-int/2addr p1, p2

    .line 59
    iget-object p2, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerViewContainerView;->sN:Lcom/android/launcher3/ClickShadowView;

    invoke-virtual {p0, p2, p1, p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerViewContainerView;->addView(Landroid/view/View;II)V

    return-void
.end method


# virtual methods
.method public setPressedIcon(Lcom/android/launcher3/BubbleTextView;Landroid/graphics/Bitmap;)V
    .locals 2

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 67
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerViewContainerView;->sN:Lcom/android/launcher3/ClickShadowView;

    invoke-virtual {v0, p2}, Lcom/android/launcher3/ClickShadowView;->c(Landroid/graphics/Bitmap;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 68
    sget p2, Lcom/android/launcher3/ba$j;->apps_list_view:I

    invoke-virtual {p0, p2}, Lcom/android/launcher3/allapps/AllAppsRecyclerViewContainerView;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 69
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerViewContainerView;->sN:Lcom/android/launcher3/ClickShadowView;

    invoke-virtual {p1}, Lcom/android/launcher3/BubbleTextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1, v1, p2}, Lcom/android/launcher3/ClickShadowView;->a(Lcom/android/launcher3/BubbleTextView;Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 70
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerViewContainerView;->sN:Lcom/android/launcher3/ClickShadowView;

    invoke-virtual {p1}, Lcom/android/launcher3/ClickShadowView;->hQ()V

    goto :goto_1

    .line 65
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerViewContainerView;->sN:Lcom/android/launcher3/ClickShadowView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/android/launcher3/ClickShadowView;->c(Landroid/graphics/Bitmap;)Z

    .line 66
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerViewContainerView;->sN:Lcom/android/launcher3/ClickShadowView;

    invoke-virtual {p1}, Lcom/android/launcher3/ClickShadowView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_2
    :goto_1
    return-void
.end method
