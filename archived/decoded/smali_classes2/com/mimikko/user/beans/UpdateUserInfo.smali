.class public Lcom/mimikko/user/beans/UpdateUserInfo;
.super Ljava/lang/Object;
.source "UpdateUserInfo.java"

# interfaces
.implements Lcom/mimikko/common/network/d;


# instance fields
.field private professionId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ProfessionId"
    .end annotation
.end field

.field private raceId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "RaceId"
    .end annotation
.end field

.field private selectedTitleId:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "SelectedTitleId"
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/mimikko/user/beans/UpdateUserInfo;->selectedTitleId:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getProfessionId()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/mimikko/user/beans/UpdateUserInfo;->professionId:Ljava/lang/String;

    return-object v0
.end method

.method public getRaceId()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/mimikko/user/beans/UpdateUserInfo;->raceId:Ljava/lang/String;

    return-object v0
.end method

.method public getSelectedTitleId()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lcom/mimikko/user/beans/UpdateUserInfo;->selectedTitleId:Ljava/util/List;

    return-object v0
.end method

.method public setProfessionId(Ljava/lang/String;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/user/beans/UpdateUserInfo;->professionId:Ljava/lang/String;

    return-void
.end method

.method public setRaceId(Ljava/lang/String;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/mimikko/user/beans/UpdateUserInfo;->raceId:Ljava/lang/String;

    return-void
.end method

.method public setSelectedTitleId(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 33
    iput-object p1, p0, Lcom/mimikko/user/beans/UpdateUserInfo;->selectedTitleId:Ljava/util/List;

    return-void
.end method

.method public toJson()Ljava/lang/String;
    .locals 1

    .line 60
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {v0, p0}, Lcom/google/gson/e;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UpdateUserInfo{professionId = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/user/beans/UpdateUserInfo;->professionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",selectedTitleId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UpdateUserInfo;->selectedTitleId:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",raceId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/UpdateUserInfo;->raceId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
