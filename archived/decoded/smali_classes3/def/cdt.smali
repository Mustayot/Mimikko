.class public final Ldef/cdt;
.super Ljava/util/AbstractList;
.source "Options.java"

# interfaces
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ldef/cdi;",
        ">;",
        "Ljava/util/RandomAccess;"
    }
.end annotation


# instance fields
.field final dYR:[Ldef/cdi;


# direct methods
.method private constructor <init>([Ldef/cdi;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 26
    iput-object p1, p0, Ldef/cdt;->dYR:[Ldef/cdi;

    return-void
.end method

.method public static varargs a([Ldef/cdi;)Ldef/cdt;
    .locals 1

    .line 30
    new-instance v0, Ldef/cdt;

    invoke-virtual {p0}, [Ldef/cdi;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ldef/cdi;

    invoke-direct {v0, p0}, Ldef/cdt;-><init>([Ldef/cdi;)V

    return-object v0
.end method


# virtual methods
.method public synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 22
    invoke-virtual {p0, p1}, Ldef/cdt;->sF(I)Ldef/cdi;

    move-result-object p1

    return-object p1
.end method

.method public sF(I)Ldef/cdi;
    .locals 1

    .line 34
    iget-object v0, p0, Ldef/cdt;->dYR:[Ldef/cdi;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 38
    iget-object v0, p0, Ldef/cdt;->dYR:[Ldef/cdi;

    array-length v0, v0

    return v0
.end method
