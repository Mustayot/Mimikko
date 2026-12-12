.class public Ldef/cgy;
.super Ljava/lang/Object;
.source "ThreadStackFactoryImpl.java"

# interfaces
.implements Ldef/cgx;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/cgy$a;,
        Ldef/cgy$b;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aXd()Ldef/cgw;
    .locals 2

    .line 32
    new-instance v0, Ldef/cgy$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/cgy$b;-><init>(Ldef/cgy$1;)V

    return-object v0
.end method

.method public aXe()Ldef/cgu;
    .locals 2

    .line 58
    new-instance v0, Ldef/cgy$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/cgy$a;-><init>(Ldef/cgy$1;)V

    return-object v0
.end method
