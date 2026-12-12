.class public final Ldef/cda;
.super Ljava/lang/Object;
.source "Process.kt"


# annotations
.annotation build Ldef/bwz;
    name = "ProcessKt"
.end annotation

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
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0001\n\u0000\n\u0002\u0010\u0008\n\u0000\u001a\u0011\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0087\u0008\u00a8\u0006\u0004"
    }
    aMD = {
        "exitProcess",
        "",
        "status",
        "",
        "kotlin-stdlib"
    }
    k = 0x2
.end annotation


# direct methods
.method private static final rU(I)Ljava/lang/Void;
    .locals 1
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 14
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    .line 15
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "System.exit returned normally, while it was supposed to halt JVM."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Throwable;

    throw p0
.end method
