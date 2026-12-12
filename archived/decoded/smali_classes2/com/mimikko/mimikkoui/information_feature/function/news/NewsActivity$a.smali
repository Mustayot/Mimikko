.class public final Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$a;
.super Landroid/support/v4/app/FragmentPagerAdapter;
.source "NewsActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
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
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0006H\u0016\u00a8\u0006\n"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/news/NewsActivity$NewsMainPageAdapter;",
        "Landroid/support/v4/app/FragmentPagerAdapter;",
        "fragmentManger",
        "Landroid/support/v4/app/FragmentManager;",
        "(Landroid/support/v4/app/FragmentManager;)V",
        "getCount",
        "",
        "getItem",
        "Landroid/support/v4/app/Fragment;",
        "position",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# direct methods
.method public constructor <init>(Landroid/support/v4/app/FragmentManager;)V
    .locals 1
    .param p1    # Landroid/support/v4/app/FragmentManager;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "fragmentManger"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    invoke-direct {p0, p1}, Landroid/support/v4/app/FragmentPagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public getItem(I)Landroid/support/v4/app/Fragment;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    if-nez p1, :cond_0

    .line 114
    sget-object p1, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->cja:Lcom/mimikko/mimikkoui/information_feature/function/news/c$a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c$a;->ahH()Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    move-result-object p1

    check-cast p1, Landroid/support/v4/app/Fragment;

    goto :goto_0

    .line 116
    :cond_0
    new-instance p1, Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    invoke-direct {p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;-><init>()V

    check-cast p1, Landroid/support/v4/app/Fragment;

    :goto_0
    return-object p1
.end method
