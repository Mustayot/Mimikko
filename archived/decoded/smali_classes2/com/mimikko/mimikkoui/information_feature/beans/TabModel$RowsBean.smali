.class public Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;
.super Ljava/lang/Object;
.source "TabModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/beans/TabModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RowsBean"
.end annotation


# instance fields
.field private newsTypeId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "NewsTypeId"
    .end annotation
.end field

.field private newsTypeName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "NewsTypeName"
    .end annotation
.end field

.field private nreationDate:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CreationDate"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 91
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 92
    :cond_1
    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;

    .line 93
    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->newsTypeId:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->newsTypeId:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->newsTypeName:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->newsTypeName:Ljava/lang/String;

    .line 94
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->nreationDate:Ljava/lang/String;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->nreationDate:Ljava/lang/String;

    .line 95
    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public getCreationDate()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->nreationDate:Ljava/lang/String;

    return-object v0
.end method

.method public getNewsTypeId()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->newsTypeId:Ljava/lang/String;

    return-object v0
.end method

.method public getNewsTypeName()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->newsTypeName:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x3

    .line 100
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->newsTypeId:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->newsTypeName:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->nreationDate:Ljava/lang/String;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public setCreationDate(Ljava/lang/String;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->nreationDate:Ljava/lang/String;

    return-void
.end method

.method public setNewsTypeId(Ljava/lang/String;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->newsTypeId:Ljava/lang/String;

    return-void
.end method

.method public setNewsTypeName(Ljava/lang/String;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->newsTypeName:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RowsBean{NewsTypeId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->newsTypeId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", NewsTypeName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->newsTypeName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", CreationDate=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/beans/TabModel$RowsBean;->nreationDate:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
