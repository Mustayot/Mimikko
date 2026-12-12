.class public Ldef/iv$a;
.super Ljava/lang/Object;
.source "IndexedConsumer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/iv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/iz;Ldef/ij;)Ldef/iv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/iz;",
            "Ldef/ij<",
            "-TT;>;)",
            "Ldef/iv<",
            "TT;>;"
        }
    .end annotation

    .line 64
    new-instance v0, Ldef/iv$a$2;

    invoke-direct {v0, p0, p1}, Ldef/iv$a$2;-><init>(Ldef/iz;Ldef/ij;)V

    return-object v0
.end method

.method public static g(Ldef/ij;)Ldef/iv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ij<",
            "-TT;>;)",
            "Ldef/iv<",
            "TT;>;"
        }
    .end annotation

    .line 36
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    new-instance v0, Ldef/iv$a$1;

    invoke-direct {v0, p0}, Ldef/iv$a$1;-><init>(Ldef/ij;)V

    return-object v0
.end method
