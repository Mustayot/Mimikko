.class final Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$c;
.super Ljava/lang/Object;
.source "NewsActivity.kt"

# interfaces
.implements Landroid/support/design/widget/BottomNavigationView$OnNavigationItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->acf()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    aMD = {
        "<anonymous>",
        "",
        "it",
        "Landroid/view/MenuItem;",
        "onNavigationItemSelected"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic ciT:Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$c;->ciT:Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onNavigationItemSelected(Landroid/view/MenuItem;)Z
    .locals 4
    .param p1    # Landroid/view/MenuItem;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "it"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$i;->navigation_daily_recommand:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    .line 57
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$c;->ciT:Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;)Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    move-result-object p1

    invoke-virtual {p1, v3, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;->setCurrentItem(IZ)V

    goto :goto_0

    .line 58
    :cond_0
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$i;->navigation_discovery:I

    if-ne p1, v0, :cond_1

    .line 59
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$c;->ciT:Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;)Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/NoScrollableViewPager;->setCurrentItem(IZ)V

    :cond_1
    :goto_0
    return v2
.end method
