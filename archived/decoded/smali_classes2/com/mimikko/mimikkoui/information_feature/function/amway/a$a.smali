.class public Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;
.super Ljava/lang/Object;
.source "SimpleDailyAmwayModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/function/amway/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a$a;
    }
.end annotation


# instance fields
.field private cih:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "TitleUrl"
    .end annotation
.end field

.field private cii:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "PublishDate"
    .end annotation
.end field

.field private cij:Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a$a;
    .annotation runtime Ldef/zt;
        value = "DayRecommendType"
    .end annotation
.end field

.field private dayRecommendId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "DayRecommendId"
    .end annotation
.end field

.field private description:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Description"
    .end annotation
.end field

.field private title:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Title"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahn()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->cih:Ljava/lang/String;

    return-object v0
.end method

.method public aho()Ljava/lang/String;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->cii:Ljava/lang/String;

    return-object v0
.end method

.method public ahp()Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a$a;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->cij:Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a$a;

    return-object v0
.end method

.method public getDayRecommendId()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->dayRecommendId:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->title:Ljava/lang/String;

    return-object v0
.end method
