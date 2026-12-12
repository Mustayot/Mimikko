.class public Lcom/mimikko/user/beans/models/SignRecord;
.super Ljava/lang/Object;
.source "SignRecord.java"


# annotations
.annotation runtime Lio/requery/Entity;
.end annotation

.annotation runtime Lio/requery/aj;
    name = "SignRecord"
.end annotation


# instance fields
.field key:Ljava/lang/Long;
    .annotation runtime Lio/requery/j;
    .end annotation

    .annotation runtime Lio/requery/m;
    .end annotation
.end field

.field localTime:J

.field serverTime:J

.field userId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
