.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;
.super Ljava/lang/Object;
.source "HelpTypeModel.java"


# instance fields
.field private helpEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "HelpEntries"
    .end annotation
.end field

.field private helpEntryTypeId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "HelpEntryTypeId"
    .end annotation
.end field

.field private helpEntryTypeName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "HelpEntryTypeName"
    .end annotation
.end field

.field private isIntroduction:Z
    .annotation runtime Ldef/zt;
        value = "IsIntroduction"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getHelpEntries()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;",
            ">;"
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->helpEntries:Ljava/util/List;

    return-object v0
.end method

.method public getHelpEntryTypeId()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->helpEntryTypeId:Ljava/lang/String;

    return-object v0
.end method

.method public getHelpEntryTypeName()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->helpEntryTypeName:Ljava/lang/String;

    return-object v0
.end method

.method public isIsIntroduction()Z
    .locals 1

    .line 49
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->isIntroduction:Z

    return v0
.end method

.method public setHelpEntries(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;",
            ">;)V"
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->helpEntries:Ljava/util/List;

    return-void
.end method

.method public setHelpEntryTypeId(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->helpEntryTypeId:Ljava/lang/String;

    return-void
.end method

.method public setHelpEntryTypeName(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->helpEntryTypeName:Ljava/lang/String;

    return-void
.end method

.method public setIsIntroduction(Z)V
    .locals 0

    .line 45
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->isIntroduction:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HelpType{helpEntryTypeId = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->helpEntryTypeId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",helpEntryTypeName = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->helpEntryTypeName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",helpEntries = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->helpEntries:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",isIntroduction = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpTypeModel;->isIntroduction:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
