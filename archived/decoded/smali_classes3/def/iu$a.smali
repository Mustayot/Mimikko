.class public Ldef/iu$a;
.super Ljava/lang/Object;
.source "IndexedBiFunction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/iu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ldef/id;)Ldef/iu;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/id<",
            "-TT;-TU;+TR;>;)",
            "Ldef/iu<",
            "TT;TU;TR;>;"
        }
    .end annotation

    .line 42
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    new-instance v0, Ldef/iu$a$1;

    invoke-direct {v0, p0}, Ldef/iu$a$1;-><init>(Ldef/id;)V

    return-object v0
.end method
