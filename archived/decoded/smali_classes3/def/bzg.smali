.class public final Ldef/bzg;
.super Ljava/lang/Object;
.source "PrimitiveCompanionObjects.kt"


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
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u000b\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u0014\u0010\u0003\u001a\u00020\u0004X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0004X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0006R\u0014\u0010\t\u001a\u00020\u0004X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0006R\u0014\u0010\u000b\u001a\u00020\u0004X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u0006R\u0014\u0010\r\u001a\u00020\u0004X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u0006\u00a8\u0006\u000f"
    }
    aMD = {
        "Lkotlin/jvm/internal/DoubleCompanionObject;",
        "",
        "()V",
        "MAX_VALUE",
        "",
        "getMAX_VALUE",
        "()D",
        "MIN_VALUE",
        "getMIN_VALUE",
        "NEGATIVE_INFINITY",
        "getNEGATIVE_INFINITY",
        "NaN",
        "getNaN",
        "POSITIVE_INFINITY",
        "getPOSITIVE_INFINITY",
        "kotlin-runtime"
    }
    k = 0x1
.end annotation


# static fields
# The value of this static final field might be set in the static constructor
.field private static final MAX_VALUE:D = 1.7976931348623157E308

# The value of this static final field might be set in the static constructor
.field private static final MIN_VALUE:D = 4.9E-324

# The value of this static final field might be set in the static constructor
.field private static final NEGATIVE_INFINITY:D = -Infinity

# The value of this static final field might be set in the static constructor
.field private static final NaN:D = NaN

# The value of this static final field might be set in the static constructor
.field private static final POSITIVE_INFINITY:D = Infinity

.field public static final dPx:Ldef/bzg;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    new-instance v0, Ldef/bzg;

    invoke-direct {v0}, Ldef/bzg;-><init>()V

    sput-object v0, Ldef/bzg;->dPx:Ldef/bzg;

    const-wide/16 v0, 0x1

    .line 20
    sput-wide v0, Ldef/bzg;->MIN_VALUE:D

    const-wide v0, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 21
    sput-wide v0, Ldef/bzg;->MAX_VALUE:D

    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    .line 22
    sput-wide v0, Ldef/bzg;->POSITIVE_INFINITY:D

    const-wide/high16 v0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    .line 23
    sput-wide v0, Ldef/bzg;->NEGATIVE_INFINITY:D

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 24
    sput-wide v0, Ldef/bzg;->NaN:D

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final aOR()D
    .locals 2

    .line 20
    sget-wide v0, Ldef/bzg;->MIN_VALUE:D

    return-wide v0
.end method

.method public final aOS()D
    .locals 2

    .line 21
    sget-wide v0, Ldef/bzg;->MAX_VALUE:D

    return-wide v0
.end method

.method public final aOT()D
    .locals 2

    .line 22
    sget-wide v0, Ldef/bzg;->POSITIVE_INFINITY:D

    return-wide v0
.end method

.method public final aOU()D
    .locals 2

    .line 23
    sget-wide v0, Ldef/bzg;->NEGATIVE_INFINITY:D

    return-wide v0
.end method

.method public final aOV()D
    .locals 2

    .line 24
    sget-wide v0, Ldef/bzg;->NaN:D

    return-wide v0
.end method
