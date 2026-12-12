.class public Ldef/blk$b;
.super Ljava/lang/Object;
.source "DailySuggestionModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/blk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private CreationDate:Ljava/util/Date;

.field private DayRecommendTypeId:Ljava/lang/String;

.field private DayRecommendTypeName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCreationDate()Ljava/util/Date;
    .locals 1

    .line 234
    iget-object v0, p0, Ldef/blk$b;->CreationDate:Ljava/util/Date;

    return-object v0
.end method

.method public getDayRecommendTypeId()Ljava/lang/String;
    .locals 1

    .line 218
    iget-object v0, p0, Ldef/blk$b;->DayRecommendTypeId:Ljava/lang/String;

    return-object v0
.end method

.method public getDayRecommendTypeName()Ljava/lang/String;
    .locals 1

    .line 226
    iget-object v0, p0, Ldef/blk$b;->DayRecommendTypeName:Ljava/lang/String;

    return-object v0
.end method

.method public setCreationDate(Ljava/util/Date;)V
    .locals 0

    .line 238
    iput-object p1, p0, Ldef/blk$b;->CreationDate:Ljava/util/Date;

    return-void
.end method

.method public setDayRecommendTypeId(Ljava/lang/String;)V
    .locals 0

    .line 222
    iput-object p1, p0, Ldef/blk$b;->DayRecommendTypeId:Ljava/lang/String;

    return-void
.end method

.method public setDayRecommendTypeName(Ljava/lang/String;)V
    .locals 0

    .line 230
    iput-object p1, p0, Ldef/blk$b;->DayRecommendTypeName:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 243
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DayRecommendTypeBean{DayRecommendTypeId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/blk$b;->DayRecommendTypeId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", DayRecommendTypeName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/blk$b;->DayRecommendTypeName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", CreationDate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/blk$b;->CreationDate:Ljava/util/Date;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
