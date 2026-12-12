.class public Lcom/mimikko/servant/models/Models;
.super Ljava/lang/Object;
.source "Models.java"


# static fields
.field public static final DEFAULT:Lio/requery/meta/f;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 8
    new-instance v0, Lio/requery/meta/g;

    const-string v1, "default"

    invoke-direct {v0, v1}, Lio/requery/meta/g;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->$TYPE:Lio/requery/meta/r;

    .line 9
    invoke-virtual {v0, v1}, Lio/requery/meta/g;->d(Lio/requery/meta/r;)Lio/requery/meta/g;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->$TYPE:Lio/requery/meta/r;

    .line 10
    invoke-virtual {v0, v1}, Lio/requery/meta/g;->d(Lio/requery/meta/r;)Lio/requery/meta/g;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantHistoryRecordEntity;->$TYPE:Lio/requery/meta/r;

    .line 11
    invoke-virtual {v0, v1}, Lio/requery/meta/g;->d(Lio/requery/meta/r;)Lio/requery/meta/g;

    move-result-object v0

    .line 12
    invoke-virtual {v0}, Lio/requery/meta/g;->aHn()Lio/requery/meta/f;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/Models;->DEFAULT:Lio/requery/meta/f;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
