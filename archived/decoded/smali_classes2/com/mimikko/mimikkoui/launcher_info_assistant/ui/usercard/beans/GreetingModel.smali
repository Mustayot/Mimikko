.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;
.super Ljava/lang/Object;
.source "GreetingModel.java"


# instance fields
.field private content:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private endTime:I

.field private startTime:I

.field private type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getContent()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->content:Ljava/util/List;

    return-object v0
.end method

.method public getEndTime()I
    .locals 1

    .line 33
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->endTime:I

    return v0
.end method

.method public getStartTime()I
    .locals 1

    .line 25
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->startTime:I

    return v0
.end method

.method public getType()I
    .locals 1

    .line 17
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->type:I

    return v0
.end method

.method public setContent(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 45
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->content:Ljava/util/List;

    return-void
.end method

.method public setEndTime(I)V
    .locals 0

    .line 37
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->endTime:I

    return-void
.end method

.method public setStartTime(I)V
    .locals 0

    .line 29
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->startTime:I

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 21
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->type:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{ Type = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->type:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\tStartTime: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->startTime:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\tEndTime: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->endTime:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\tContent: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->content:Ljava/util/List;

    .line 51
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
