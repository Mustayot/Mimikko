.class public Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;
.super Ljava/lang/Object;
.source "DailyShareModel.java"


# instance fields
.field private ciq:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "cover_image"
    .end annotation
.end field

.field private cir:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "publication_date"
    .end annotation
.end field

.field private id:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "id"
    .end annotation
.end field

.field private title:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "title"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahq()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->ciq:Ljava/lang/String;

    return-object v0
.end method

.method public ahr()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->cir:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->title:Ljava/lang/String;

    return-object v0
.end method

.method public gh(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->ciq:Ljava/lang/String;

    return-void
.end method

.method public gi(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->cir:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->id:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->title:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DailyShareModel{image=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->ciq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", id=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", publicationDate=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->cir:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", title=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
