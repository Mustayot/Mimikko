.class public Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$BodyBean;
.super Ljava/lang/Object;
.source "DailySuggestionModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BodyBean"
.end annotation


# instance fields
.field private content:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Content"
    .end annotation
.end field

.field private contentTitle:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ContentTitle"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 322
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getContent()Ljava/lang/String;
    .locals 1

    .line 342
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$BodyBean;->content:Ljava/lang/String;

    return-object v0
.end method

.method public getContentTitle()Ljava/lang/String;
    .locals 1

    .line 334
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$BodyBean;->contentTitle:Ljava/lang/String;

    return-object v0
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 0

    .line 346
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$BodyBean;->content:Ljava/lang/String;

    return-void
.end method

.method public setContentTitle(Ljava/lang/String;)V
    .locals 0

    .line 338
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$BodyBean;->contentTitle:Ljava/lang/String;

    return-void
.end method
