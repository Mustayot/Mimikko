.class public Ldef/ic$a;
.super Ljava/lang/Object;
.source "BiConsumer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/ic;Ldef/ic;)Ldef/ic;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ic<",
            "-TT;-TU;>;",
            "Ldef/ic<",
            "-TT;-TU;>;)",
            "Ldef/ic<",
            "TT;TU;>;"
        }
    .end annotation

    .line 40
    new-instance v0, Ldef/ic$a$1;

    invoke-direct {v0, p0, p1}, Ldef/ic$a$1;-><init>(Ldef/ic;Ldef/ic;)V

    return-object v0
.end method
