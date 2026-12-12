.class public Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;
.super Ljava/lang/Object;
.source "ReSignTimes.java"


# instance fields
.field private Value:I
    .annotation runtime Ldef/zt;
        value = "Value"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;->Value:I

    return v0
.end method

.method public setValue(I)V
    .locals 0

    .line 20
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;->Value:I

    return-void
.end method
