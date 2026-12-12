.class Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity$a;
.super Landroid/support/v4/app/FragmentPagerAdapter;
.source "BangumiCenterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field mFragments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bfv;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/support/v4/app/FragmentManager;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/app/FragmentManager;",
            "Ljava/util/List<",
            "Ldef/bfv;",
            ">;)V"
        }
    .end annotation

    .line 128
    invoke-direct {p0, p1}, Landroid/support/v4/app/FragmentPagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    .line 129
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity$a;->mFragments:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity$a;->mFragments:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity$a;->mFragments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getItem(I)Landroid/support/v4/app/Fragment;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/BangumiCenterActivity$a;->mFragments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/support/v4/app/Fragment;

    return-object p1
.end method
