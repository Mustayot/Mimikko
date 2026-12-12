.class public interface abstract Lcom/mimikko/servant/models/ServantHistoryRecord;
.super Ljava/lang/Object;
.source "ServantHistoryRecord.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Lio/requery/v;


# annotations
.annotation runtime Lio/requery/Entity;
.end annotation

.annotation runtime Lio/requery/aj;
    name = "ServantHistoryRecord"
.end annotation


# virtual methods
.method public abstract getDoc()Ljava/lang/String;
.end method

.method public abstract getId()Ljava/lang/String;
    .annotation runtime Lio/requery/m;
    .end annotation
.end method

.method public abstract getServantId()Ljava/lang/String;
.end method

.method public abstract getTimeStamp()J
    .annotation runtime Lio/requery/b;
        value = "0"
    .end annotation
.end method
