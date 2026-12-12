.class public Ldef/bqt;
.super Ldef/bqo;
.source "Random.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bqo<",
        "Ljava/lang/Float;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "random"

    .line 22
    const-class v1, Ljava/lang/Float;

    invoke-direct {p0, v0, v1}, Ldef/bqo;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public aIf()[Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    .line 27
    new-array v0, v0, [Ljava/lang/Object;

    return-object v0
.end method
