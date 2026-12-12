.class Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$2;
.super Ljava/lang/Object;
.source "MimikkoAllAppsContainerView.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->onFinishInflate()V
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

    .line 188
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$2;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/support/v7/widget/RecyclerView;I)V
    .locals 0

    if-nez p2, :cond_0

    .line 192
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->ajp()Z

    move-result p1

    if-nez p1, :cond_0

    .line 194
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$2;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$2;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/azk;->a(Landroid/content/Context;Landroid/view/View;)Z

    :cond_0
    return-void
.end method

.method public b(ZF)V
    .locals 1

    if-nez p1, :cond_0

    .line 202
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$2;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$2;->clG:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->b(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;

    move-result-object p2

    sget v0, Lcom/android/launcher3/ba$j;->batch_add_icon:I

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/azk;->b(Landroid/content/Context;Landroid/view/View;)Z

    :cond_0
    return-void
.end method
