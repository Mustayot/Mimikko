.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;
.super Ljava/lang/Object;
.source "HelpModel.java"


# instance fields
.field private answer:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Answer"
    .end annotation
.end field

.field private creationDate:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CreationDate"
    .end annotation
.end field

.field private helpEntryId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "HelpEntryId"
    .end annotation
.end field

.field private helpEntryType:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "HelpEntryType"
    .end annotation
.end field

.field private helpEntryTypeId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "HelpEntryTypeId"
    .end annotation
.end field

.field private index:I
    .annotation runtime Ldef/zt;
        value = "Index"
    .end annotation
.end field

.field private instructionPictureSource:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "InstructionPictureSource"
    .end annotation
.end field

.field private isCommon:Z
    .annotation runtime Ldef/zt;
        value = "IsCommon"
    .end annotation
.end field

.field private modifyDate:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ModifyDate"
    .end annotation
.end field

.field private question:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Question"
    .end annotation
.end field

.field private tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "Tags"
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
.method public getAnswer()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->answer:Ljava/lang/String;

    return-object v0
.end method

.method public getCreationDate()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->creationDate:Ljava/lang/String;

    return-object v0
.end method

.method public getHelpEntryId()Ljava/lang/String;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->helpEntryId:Ljava/lang/String;

    return-object v0
.end method

.method public getHelpEntryType()Ljava/lang/String;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->helpEntryType:Ljava/lang/String;

    return-object v0
.end method

.method public getHelpEntryTypeId()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->helpEntryTypeId:Ljava/lang/String;

    return-object v0
.end method

.method public getIndex()I
    .locals 1

    .line 118
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->index:I

    return v0
.end method

.method public getInstructionPictureSource()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->instructionPictureSource:Ljava/lang/String;

    return-object v0
.end method

.method public getModifyDate()Ljava/lang/String;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->modifyDate:Ljava/lang/String;

    return-object v0
.end method

.method public getQuestion()Ljava/lang/String;
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->question:Ljava/lang/String;

    return-object v0
.end method

.method public getTags()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 126
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->tags:Ljava/util/List;

    return-object v0
.end method

.method public isIsCommon()Z
    .locals 1

    .line 78
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->isCommon:Z

    return v0
.end method

.method public setAnswer(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->answer:Ljava/lang/String;

    return-void
.end method

.method public setCreationDate(Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->creationDate:Ljava/lang/String;

    return-void
.end method

.method public setHelpEntryId(Ljava/lang/String;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->helpEntryId:Ljava/lang/String;

    return-void
.end method

.method public setHelpEntryType(Ljava/lang/String;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->helpEntryType:Ljava/lang/String;

    return-void
.end method

.method public setHelpEntryTypeId(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->helpEntryTypeId:Ljava/lang/String;

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    .line 114
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->index:I

    return-void
.end method

.method public setInstructionPictureSource(Ljava/lang/String;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->instructionPictureSource:Ljava/lang/String;

    return-void
.end method

.method public setIsCommon(Z)V
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->isCommon:Z

    return-void
.end method

.method public setModifyDate(Ljava/lang/String;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->modifyDate:Ljava/lang/String;

    return-void
.end method

.method public setQuestion(Ljava/lang/String;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->question:Ljava/lang/String;

    return-void
.end method

.method public setTags(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 122
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->tags:Ljava/util/List;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Help{helpEntryTypeId = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->helpEntryTypeId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",answer = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->answer:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",creationDate = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->creationDate:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",instructionPictureSource = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->instructionPictureSource:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",isCommon = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->isCommon:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",helpEntryId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->helpEntryId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",modifyDate = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->modifyDate:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",helpEntryType = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->helpEntryType:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",question = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->question:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",index = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->index:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",tags = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpModel;->tags:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
