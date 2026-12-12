.class public Ldef/ix$a;
.super Ljava/lang/Object;
.source "IndexedPredicate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ix;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static l(Ldef/jr;)Ldef/ix;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jr<",
            "-TT;>;)",
            "Ldef/ix<",
            "TT;>;"
        }
    .end annotation

    .line 36
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    new-instance v0, Ldef/ix$a$1;

    invoke-direct {v0, p0}, Ldef/ix$a$1;-><init>(Ldef/jr;)V

    return-object v0
.end method
