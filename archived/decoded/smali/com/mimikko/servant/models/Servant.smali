.class public interface abstract Lcom/mimikko/servant/models/Servant;
.super Ljava/lang/Object;
.source "Servant.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Lio/requery/v;


# annotations
.annotation runtime Lio/requery/Entity;
.end annotation

.annotation runtime Lio/requery/aj;
    name = "Servant"
.end annotation


# virtual methods
.method public abstract getCover()Ljava/lang/String;
.end method

.method public abstract getId()Ljava/lang/String;
    .annotation runtime Lio/requery/m;
    .end annotation
.end method

.method public abstract getLanguage()Ljava/lang/String;
.end method

.method public abstract getMaxLevel()I
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract getViewMatrix()Lcom/mimikko/servant/beans/ViewMatrix;
    .annotation runtime Lio/requery/c;
        value = Lcom/mimikko/servant/utils/h;
    .end annotation
.end method

.method public abstract getViewMatrix1()Lcom/mimikko/servant/beans/ViewMatrix;
    .annotation runtime Lio/requery/c;
        value = Lcom/mimikko/servant/utils/h;
    .end annotation
.end method
