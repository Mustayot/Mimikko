.class public Lcom/mimikko/user/beans/UserTitleInfo;
.super Ljava/lang/Object;
.source "UserTitleInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "ParcelCreator"
    }
.end annotation


# instance fields
.field protected professionName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ProfessionName"
    .end annotation
.end field

.field protected raceName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "RaceName"
    .end annotation
.end field

.field protected titleList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/e;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "TitleList"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/beans/UserTitleInfo;->raceName:Ljava/lang/String;

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/beans/UserTitleInfo;->titleList:Ljava/util/List;

    .line 57
    iget-object v0, p0, Lcom/mimikko/user/beans/UserTitleInfo;->titleList:Ljava/util/List;

    const-class v1, Lcom/mimikko/common/bean/e;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;)V

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/beans/UserTitleInfo;->professionName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/e;",
            ">;)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/mimikko/user/beans/UserTitleInfo;->titleList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getProfessionName()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/mimikko/user/beans/UserTitleInfo;->professionName:Ljava/lang/String;

    return-object v0
.end method

.method public getRaceName()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/mimikko/user/beans/UserTitleInfo;->raceName:Ljava/lang/String;

    return-object v0
.end method

.method public getTitleList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/e;",
            ">;"
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/mimikko/user/beans/UserTitleInfo;->titleList:Ljava/util/List;

    return-object v0
.end method

.method public setProfessionName(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/mimikko/user/beans/UserTitleInfo;->professionName:Ljava/lang/String;

    return-void
.end method

.method public setRaceName(Ljava/lang/String;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/mimikko/user/beans/UserTitleInfo;->raceName:Ljava/lang/String;

    return-void
.end method

.method public setTitleList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/e;",
            ">;)V"
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lcom/mimikko/user/beans/UserTitleInfo;->titleList:Ljava/util/List;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 49
    iget-object p2, p0, Lcom/mimikko/user/beans/UserTitleInfo;->raceName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 50
    iget-object p2, p0, Lcom/mimikko/user/beans/UserTitleInfo;->titleList:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 51
    iget-object p2, p0, Lcom/mimikko/user/beans/UserTitleInfo;->professionName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
