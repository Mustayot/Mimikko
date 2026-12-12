.class public final Lcom/mimikko/mimikkoui/information_feature/function/news/a$b;
.super Landroid/support/v4/app/FragmentPagerAdapter;
.source "AllNewsTypesFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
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
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\r\n\u0000\u0018\u00002\u00020\u0001B\u001b\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0002\u0010\u0007J\u0008\u0010\u000c\u001a\u00020\rH\u0016J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\rH\u0016J\u0012\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0010\u001a\u00020\rH\u0016R.\u0010\u0008\u001a\"\u0012\u000c\u0012\n \n*\u0004\u0018\u00010\u00060\u00060\tj\u0010\u0012\u000c\u0012\n \n*\u0004\u0018\u00010\u00060\u0006`\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/news/AllNewsTypesFragment$NewsTabFragmentPageAdapter;",
        "Landroid/support/v4/app/FragmentPagerAdapter;",
        "fragmentManager",
        "Landroid/support/v4/app/FragmentManager;",
        "data",
        "",
        "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;",
        "(Landroid/support/v4/app/FragmentManager;Ljava/util/List;)V",
        "mData",
        "Ljava/util/ArrayList;",
        "kotlin.jvm.PlatformType",
        "Lkotlin/collections/ArrayList;",
        "getCount",
        "",
        "getItem",
        "Landroid/support/v4/app/Fragment;",
        "position",
        "getPageTitle",
        "",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private final ciH:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/support/v4/app/FragmentManager;Ljava/util/List;)V
    .locals 1
    .param p1    # Landroid/support/v4/app/FragmentManager;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/app/FragmentManager;",
            "Ljava/util/List<",
            "+",
            "Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "fragmentManager"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "data"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 154
    invoke-direct {p0, p1}, Landroid/support/v4/app/FragmentPagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    .line 156
    new-instance p1, Ljava/util/ArrayList;

    check-cast p2, Ljava/util/Collection;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$b;->ciH:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$b;->ciH:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Landroid/support/v4/app/Fragment;
    .locals 2
    .annotation build Ldef/cka;
    .end annotation

    .line 159
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ciN:Lcom/mimikko/mimikkoui/information_feature/function/news/b$a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$b;->ciH:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "mData[position]"

    invoke-static {p1, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->getNewsTypeId()Ljava/lang/String;

    move-result-object p1

    const-string v1, "mData[position].newsTypeId"

    invoke-static {p1, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/news/b$a;->gk(Ljava/lang/String;)Lcom/mimikko/mimikkoui/information_feature/function/news/b;

    move-result-object p1

    check-cast p1, Landroid/support/v4/app/Fragment;

    return-object p1
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 167
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$b;->ciH:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "mData[position]"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->getNewsTypeName()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method
