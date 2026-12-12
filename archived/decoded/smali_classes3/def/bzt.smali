.class public abstract Ldef/bzt;
.super Ljava/lang/Object;
.source "Lambda.kt"

# interfaces
.implements Ldef/bzl;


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
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008&\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0003H\u0016J\u0010\u0010\u0006\u001a\n \u0008*\u0004\u0018\u00010\u00070\u0007H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\t"
    }
    aMD = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/internal/FunctionBase;",
        "arity",
        "",
        "(I)V",
        "getArity",
        "toString",
        "",
        "kotlin.jvm.PlatformType",
        "kotlin-runtime"
    }
    k = 0x1
.end annotation


# instance fields
.field private final arity:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ldef/bzt;->arity:I

    return-void
.end method


# virtual methods
.method public getArity()I
    .locals 1

    .line 20
    iget v0, p0, Ldef/bzt;->arity:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 22
    invoke-static {p0}, Ldef/car;->a(Ldef/bzt;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
