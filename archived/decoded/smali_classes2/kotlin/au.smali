.class public final Lkotlin/au;
.super Ljava/lang/Object;
.source "AssertionsJVM.kt"


# annotations
.annotation build Lkotlin/aa;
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
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u0016\u0010\u0003\u001a\u00020\u00048\u0000X\u0081\u0004\u00a2\u0006\u0008\n\u0000\u0012\u0004\u0008\u0005\u0010\u0002\u00a8\u0006\u0006"
    }
    aMD = {
        "Lkotlin/_Assertions;",
        "",
        "()V",
        "ENABLED",
        "",
        "ENABLED$annotations",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# static fields
.field public static final aci:Z
    .annotation build Ldef/bwx;
    .end annotation
.end field

.field public static final dNi:Lkotlin/au;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 7
    new-instance v0, Lkotlin/au;

    invoke-direct {v0}, Lkotlin/au;-><init>()V

    sput-object v0, Lkotlin/au;->dNi:Lkotlin/au;

    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    sput-boolean v0, Lkotlin/au;->aci:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic aNa()V
    .locals 0
    .annotation build Lkotlin/aa;
    .end annotation

    return-void
.end method
