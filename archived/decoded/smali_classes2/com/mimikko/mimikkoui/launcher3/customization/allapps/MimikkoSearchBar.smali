.class public Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;
.super Landroid/widget/RelativeLayout;
.source "MimikkoSearchBar.java"

# interfaces
.implements Ldef/aye;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;
    }
.end annotation


# instance fields
.field private cms:Ldef/ayg;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 32
    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->a(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method protected a(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 36
    new-instance p1, Ldef/ayg;

    invoke-direct {p1, p0}, Ldef/ayg;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->cms:Ldef/ayg;

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)V
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->cms:Ldef/ayg;

    invoke-virtual {v0, p1, p2}, Ldef/ayg;->b(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)V

    return-void
.end method

.method public ajw()Z
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->cms:Ldef/ayg;

    invoke-virtual {v0}, Ldef/ayg;->ajw()Z

    move-result v0

    return v0
.end method

.method public getNewFolderTitle()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->cms:Ldef/ayg;

    invoke-virtual {v0}, Ldef/ayg;->getNewFolderTitle()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 48
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    .line 49
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->cms:Ldef/ayg;

    invoke-virtual {v0}, Ldef/ayg;->ahv()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 54
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    .line 55
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->cms:Ldef/ayg;

    invoke-virtual {v0}, Ldef/ayg;->ajG()V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 41
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onFinishInflate()V

    .line 42
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->cms:Ldef/ayg;

    invoke-virtual {v0}, Ldef/ayg;->initialize()V

    return-void
.end method

.method public ot()V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->cms:Ldef/ayg;

    invoke-virtual {v0}, Ldef/ayg;->ot()V

    return-void
.end method

.method public reset()V
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->cms:Ldef/ayg;

    invoke-virtual {v0}, Ldef/ayg;->reset()V

    return-void
.end method

.method public setChildViewTopMargin(I)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->cms:Ldef/ayg;

    invoke-virtual {v0, p1}, Ldef/ayg;->lp(I)V

    return-void
.end method

.method public setRightIconClickCallback(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;)V
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->cms:Ldef/ayg;

    invoke-virtual {v0, p1}, Ldef/ayg;->setRightIconClickCallback(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;)V

    return-void
.end method

.method public setSearchBarMode(I)V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar;->cms:Ldef/ayg;

    invoke-virtual {v0, p1}, Ldef/ayg;->setSearchBarMode(I)V

    return-void
.end method
