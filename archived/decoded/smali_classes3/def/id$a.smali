.class public Ldef/id$a;
.super Ljava/lang/Object;
.source "BiFunction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/id;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/id;Ldef/is;)Ldef/id;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/id<",
            "-TT;-TU;+TR;>;",
            "Ldef/is<",
            "-TR;+TV;>;)",
            "Ldef/id<",
            "TT;TU;TV;>;"
        }
    .end annotation

    .line 45
    new-instance v0, Ldef/id$a$1;

    invoke-direct {v0, p1, p0}, Ldef/id$a$1;-><init>(Ldef/is;Ldef/id;)V

    return-object v0
.end method

.method public static c(Ldef/id;)Ldef/id;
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
            "Ldef/id<",
            "TU;TT;TR;>;"
        }
    .end annotation

    .line 71
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    new-instance v0, Ldef/id$a$2;

    invoke-direct {v0, p0}, Ldef/id$a$2;-><init>(Ldef/id;)V

    return-object v0
.end method
