.class public Ldef/ie$a;
.super Ljava/lang/Object;
.source "BinaryOperator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ie;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static l(Ljava/util/Comparator;)Ldef/ie;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Ldef/ie<",
            "TT;>;"
        }
    .end annotation

    .line 29
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    new-instance v0, Ldef/ie$a$1;

    invoke-direct {v0, p0}, Ldef/ie$a$1;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public static m(Ljava/util/Comparator;)Ldef/ie;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Ldef/ie<",
            "TT;>;"
        }
    .end annotation

    .line 49
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    new-instance v0, Ldef/ie$a$2;

    invoke-direct {v0, p0}, Ldef/ie$a$2;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method
