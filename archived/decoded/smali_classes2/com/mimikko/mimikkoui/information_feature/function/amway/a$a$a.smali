.class public Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a$a;
.super Ljava/lang/Object;
.source "SimpleDailyAmwayModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private cik:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "DayRecommendTypeName"
    .end annotation
.end field

.field private creationDate:Ljava/util/Date;
    .annotation runtime Ldef/zt;
        value = "CreationDate"
    .end annotation
.end field

.field private dayRecommendTypeId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "DayRecommendTypeId"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCreationDate()Ljava/util/Date;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a$a;->creationDate:Ljava/util/Date;

    return-object v0
.end method

.method public getDayRecommendTypeId()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a$a;->dayRecommendTypeId:Ljava/lang/String;

    return-object v0
.end method

.method public getDayRecommendTypeName()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a$a;->cik:Ljava/lang/String;

    return-object v0
.end method
