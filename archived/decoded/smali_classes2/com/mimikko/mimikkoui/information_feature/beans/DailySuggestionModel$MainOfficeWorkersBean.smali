.class public Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MainOfficeWorkersBean;
.super Ljava/lang/Object;
.source "DailySuggestionModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MainOfficeWorkersBean"
.end annotation


# instance fields
.field private duty:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Duty"
    .end annotation
.end field

.field private name:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Name"
    .end annotation
.end field

.field private pictureUrl:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "PictureUrl"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 350
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDuty()Ljava/lang/String;
    .locals 1

    .line 381
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MainOfficeWorkersBean;->duty:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 373
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MainOfficeWorkersBean;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPictureUrl()Ljava/lang/String;
    .locals 1

    .line 365
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MainOfficeWorkersBean;->pictureUrl:Ljava/lang/String;

    return-object v0
.end method

.method public setDuty(Ljava/lang/String;)V
    .locals 0

    .line 385
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MainOfficeWorkersBean;->duty:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 377
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MainOfficeWorkersBean;->name:Ljava/lang/String;

    return-void
.end method

.method public setPictureUrl(Ljava/lang/String;)V
    .locals 0

    .line 369
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$MainOfficeWorkersBean;->pictureUrl:Ljava/lang/String;

    return-void
.end method
