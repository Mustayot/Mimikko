.class public Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$RelatedCommodityBean;
.super Ljava/lang/Object;
.source "DailySuggestionModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RelatedCommodityBean"
.end annotation


# instance fields
.field private key:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Key"
    .end annotation
.end field

.field private value:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Value"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 1

    .line 429
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$RelatedCommodityBean;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 437
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$RelatedCommodityBean;->value:Ljava/lang/String;

    return-object v0
.end method

.method public setKey(Ljava/lang/String;)V
    .locals 0

    .line 433
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$RelatedCommodityBean;->key:Ljava/lang/String;

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0

    .line 441
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel$RelatedCommodityBean;->value:Ljava/lang/String;

    return-void
.end method
