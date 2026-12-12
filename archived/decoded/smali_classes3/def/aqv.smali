.class public abstract Ldef/aqv;
.super Ljava/lang/Object;
.source "Request.java"


# instance fields
.field bDr:Ljava/net/Proxy;

.field c:I

.field d:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x4e20

    iput v0, p0, Ldef/aqv;->c:I

    iput v0, p0, Ldef/aqv;->d:I

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/aqv;->bDr:Ljava/net/Proxy;

    return-void
.end method


# virtual methods
.method public abstract a()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public final a(I)V
    .locals 0

    iput p1, p0, Ldef/aqv;->c:I

    return-void
.end method

.method public abstract b()Ljava/lang/String;
.end method

.method public final b(I)V
    .locals 0

    iput p1, p0, Ldef/aqv;->d:I

    return-void
.end method

.method public final b(Ljava/net/Proxy;)V
    .locals 0

    iput-object p1, p0, Ldef/aqv;->bDr:Ljava/net/Proxy;

    return-void
.end method

.method public abstract c()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public d()[B
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
