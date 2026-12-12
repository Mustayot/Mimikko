.class public Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$DayRecommendTypeBean;
.super Ljava/lang/Object;
.source "DailySuggestionModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DayRecommendTypeBean"
.end annotation


# instance fields
.field private CreationDate:Ljava/util/Date;

.field private DayRecommendTypeId:Ljava/lang/String;

.field private DayRecommendTypeName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 219
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCreationDate()Ljava/util/Date;
    .locals 1

    .line 247
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$DayRecommendTypeBean;->CreationDate:Ljava/util/Date;

    return-object v0
.end method

.method public getDayRecommendTypeId()Ljava/lang/String;
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$DayRecommendTypeBean;->DayRecommendTypeId:Ljava/lang/String;

    return-object v0
.end method

.method public getDayRecommendTypeName()Ljava/lang/String;
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$DayRecommendTypeBean;->DayRecommendTypeName:Ljava/lang/String;

    return-object v0
.end method

.method public setCreationDate(Ljava/util/Date;)V
    .locals 0

    .line 251
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$DayRecommendTypeBean;->CreationDate:Ljava/util/Date;

    return-void
.end method

.method public setDayRecommendTypeId(Ljava/lang/String;)V
    .locals 0

    .line 235
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$DayRecommendTypeBean;->DayRecommendTypeId:Ljava/lang/String;

    return-void
.end method

.method public setDayRecommendTypeName(Ljava/lang/String;)V
    .locals 0

    .line 243
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$DayRecommendTypeBean;->DayRecommendTypeName:Ljava/lang/String;

    return-void
.end method
