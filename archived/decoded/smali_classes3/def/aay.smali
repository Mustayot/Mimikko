.class public abstract Ldef/aay;
.super Ljava/lang/Object;
.source "AbstractTrack.java"

# interfaces
.implements Ldef/abf;


# instance fields
.field baB:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/aba;",
            ">;"
        }
    .end annotation
.end field

.field baC:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ldef/afk;",
            "[J>;"
        }
    .end annotation
.end field

.field name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/aay;->baB:Ljava/util/List;

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldef/aay;->baC:Ljava/util/Map;

    .line 38
    iput-object p1, p0, Ldef/aay;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public JJ()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public JK()[J
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public JL()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/uj$a;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public JM()Ldef/us;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public JN()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/aba;",
            ">;"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Ldef/aay;->baB:Ljava/util/List;

    return-object v0
.end method

.method public JO()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ldef/afk;",
            "[J>;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Ldef/aay;->baC:Ljava/util/Map;

    return-object v0
.end method

.method public getDuration()J
    .locals 7

    .line 59
    invoke-virtual {p0}, Ldef/aay;->JZ()[J

    move-result-object v0

    array-length v1, v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    if-lt v4, v1, :cond_0

    return-wide v2

    :cond_0
    aget-wide v5, v0, v4

    add-long/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Ldef/aay;->name:Ljava/lang/String;

    return-object v0
.end method
