.class public Ldef/bqs;
.super Ldef/bqo;
.source "Now.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/bqo<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    const-string v0, "now"

    .line 24
    invoke-direct {p0, v0, p1}, Ldef/bqo;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method

.method public static aJh()Ldef/bqs;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bqs<",
            "Ljava/sql/Date;",
            ">;"
        }
    .end annotation

    .line 28
    new-instance v0, Ldef/bqs;

    const-class v1, Ljava/sql/Date;

    invoke-direct {v0, v1}, Ldef/bqs;-><init>(Ljava/lang/Class;)V

    return-object v0
.end method

.method public static ax(Ljava/lang/Class;)Ldef/bqs;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ldef/bqs<",
            "TT;>;"
        }
    .end annotation

    .line 32
    new-instance v0, Ldef/bqs;

    invoke-direct {v0, p0}, Ldef/bqs;-><init>(Ljava/lang/Class;)V

    return-object v0
.end method


# virtual methods
.method public aIf()[Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    .line 37
    new-array v0, v0, [Ljava/lang/Object;

    return-object v0
.end method
