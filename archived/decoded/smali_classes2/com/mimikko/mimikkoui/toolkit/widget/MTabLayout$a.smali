.class Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;
.super Ljava/lang/Object;
.source "MTabLayout.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnAdapterChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

.field private cUy:Z


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;)V
    .locals 0

    .line 2223
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdapterChanged(Landroid/support/v4/view/ViewPager;Landroid/support/v4/view/PagerAdapter;Landroid/support/v4/view/PagerAdapter;)V
    .locals 0
    .param p1    # Landroid/support/v4/view/ViewPager;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/support/v4/view/PagerAdapter;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/support/v4/view/PagerAdapter;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 2229
    iget-object p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iget-object p2, p2, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->bYc:Landroid/support/v4/view/ViewPager;

    if-ne p2, p1, :cond_0

    .line 2230
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;->cUy:Z

    invoke-virtual {p1, p3, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setPagerAdapter(Landroid/support/v4/view/PagerAdapter;Z)V

    :cond_0
    return-void
.end method

.method setAutoRefresh(Z)V
    .locals 0

    .line 2235
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;->cUy:Z

    return-void
.end method
