.class public final Ldef/aak;
.super Ljava/lang/Object;
.source "WireFormatNano.java"


# static fields
.field public static final EMPTY_STRING_ARRAY:[Ljava/lang/String;

.field static final aZT:I = 0x0

.field static final aZU:I = 0x1

.field static final aZV:I = 0x2

.field static final aZW:I = 0x3

.field static final aZX:I = 0x4

.field static final aZY:I = 0x5

.field static final aZZ:I = 0x3

.field static final baa:I = 0x7

.field public static final bab:[I

.field public static final bac:[J

.field public static final bad:[F

.field public static final bae:[D

.field public static final baf:[Z

.field public static final bag:[[B

.field public static final bah:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    .line 75
    new-array v1, v0, [I

    sput-object v1, Ldef/aak;->bab:[I

    .line 76
    new-array v1, v0, [J

    sput-object v1, Ldef/aak;->bac:[J

    .line 77
    new-array v1, v0, [F

    sput-object v1, Ldef/aak;->bad:[F

    .line 78
    new-array v1, v0, [D

    sput-object v1, Ldef/aak;->bae:[D

    .line 79
    new-array v1, v0, [Z

    sput-object v1, Ldef/aak;->baf:[Z

    .line 80
    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Ldef/aak;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    .line 81
    new-array v1, v0, [[B

    sput-object v1, Ldef/aak;->bag:[[B

    .line 82
    new-array v0, v0, [B

    sput-object v0, Ldef/aak;->bah:[B

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static aQ(II)I
    .locals 0

    shl-int/lit8 p0, p0, 0x3

    or-int/2addr p0, p1

    return p0
.end method

.method public static b(Ldef/zy;I)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 95
    invoke-virtual {p0, p1}, Ldef/zy;->eN(I)Z

    move-result p0

    return p0
.end method

.method public static final c(Ldef/zy;I)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    invoke-virtual {p0}, Ldef/zy;->getPosition()I

    move-result v0

    .line 115
    invoke-virtual {p0, p1}, Ldef/zy;->eN(I)Z

    const/4 v1, 0x1

    .line 116
    :goto_0
    invoke-virtual {p0}, Ldef/zy;->IR()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 117
    invoke-virtual {p0, p1}, Ldef/zy;->eN(I)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 120
    :cond_0
    invoke-virtual {p0, v0}, Ldef/zy;->eT(I)V

    return v1
.end method

.method static fu(I)I
    .locals 0

    and-int/lit8 p0, p0, 0x7

    return p0
.end method

.method public static fv(I)I
    .locals 0

    ushr-int/lit8 p0, p0, 0x3

    return p0
.end method
