.class public Lcom/mimikko/user/beans/AwardModel;
.super Ljava/lang/Object;
.source "AwardModel.java"


# instance fields
.field public cover:Ljava/lang/String;

.field public exchangeable:Z

.field public exchanged:Z

.field public id:Ljava/lang/String;

.field public max:I

.field public name:Ljava/lang/String;

.field public progress:I

.field public summary:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public copyFrom(Lcom/mimikko/user/beans/AwardModel;)V
    .locals 1
    .param p1    # Lcom/mimikko/user/beans/AwardModel;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 60
    iget-object v0, p1, Lcom/mimikko/user/beans/AwardModel;->name:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimikko/user/beans/AwardModel;->name:Ljava/lang/String;

    .line 61
    iget-object v0, p1, Lcom/mimikko/user/beans/AwardModel;->summary:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimikko/user/beans/AwardModel;->summary:Ljava/lang/String;

    .line 62
    iget-object v0, p1, Lcom/mimikko/user/beans/AwardModel;->cover:Ljava/lang/String;

    iput-object v0, p0, Lcom/mimikko/user/beans/AwardModel;->cover:Ljava/lang/String;

    .line 63
    iget v0, p1, Lcom/mimikko/user/beans/AwardModel;->progress:I

    iput v0, p0, Lcom/mimikko/user/beans/AwardModel;->progress:I

    .line 64
    iget v0, p1, Lcom/mimikko/user/beans/AwardModel;->max:I

    iput v0, p0, Lcom/mimikko/user/beans/AwardModel;->max:I

    .line 65
    iget-boolean v0, p1, Lcom/mimikko/user/beans/AwardModel;->exchangeable:Z

    iput-boolean v0, p0, Lcom/mimikko/user/beans/AwardModel;->exchangeable:Z

    .line 66
    iget-boolean p1, p1, Lcom/mimikko/user/beans/AwardModel;->exchanged:Z

    iput-boolean p1, p0, Lcom/mimikko/user/beans/AwardModel;->exchanged:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AwardModel{id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/user/beans/AwardModel;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", name=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/user/beans/AwardModel;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", summary=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/AwardModel;->summary:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", cover=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/AwardModel;->cover:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", progress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/AwardModel;->progress:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", max="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/AwardModel;->max:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", exchangeable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/user/beans/AwardModel;->exchangeable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", exchanged="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/user/beans/AwardModel;->exchanged:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
