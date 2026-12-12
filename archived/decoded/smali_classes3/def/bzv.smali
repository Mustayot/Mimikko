.class public final Ldef/bzv;
.super Ljava/lang/Object;
.source "localVariableReferences.kt"


# annotations
.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0001\n\u0000\u001a\u0008\u0010\u0000\u001a\u00020\u0001H\u0002\u00a8\u0006\u0002"
    }
    aMD = {
        "notSupportedError",
        "",
        "kotlin-runtime"
    }
    k = 0x2
.end annotation


# direct methods
.method private static final aPk()Ljava/lang/Void;
    .locals 2

    .line 22
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Not supported for local property reference."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Throwable;

    throw v0
.end method

.method public static final synthetic aPl()Ljava/lang/Void;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 1
    invoke-static {}, Ldef/bzv;->aPk()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method
