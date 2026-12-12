.class public final Ldef/zb;
.super Ljava/lang/Object;
.source "Pinyin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/zb$a;
    }
.end annotation


# static fields
.field static aSS:Ldef/cel;

.field static aST:Ldef/zi;

.field static aSU:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/zg;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static C(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 78
    sget-object v0, Ldef/zb;->aSS:Ldef/cel;

    sget-object v1, Ldef/zb;->aSU:Ljava/util/List;

    sget-object v2, Ldef/zb;->aST:Ldef/zi;

    invoke-static {p0, v0, v1, p1, v2}, Ldef/yz;->a(Ljava/lang/String;Ldef/cel;Ljava/util/List;Ljava/lang/String;Ldef/zi;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static GV()Ldef/zb$a;
    .locals 2

    .line 65
    new-instance v0, Ldef/zb$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Ldef/zb$a;-><init>(Ljava/util/List;Ldef/zb$1;)V

    return-object v0
.end method

.method private static a([B[BI)S
    .locals 2

    .line 127
    div-int/lit8 v0, p2, 0x8

    .line 128
    rem-int/lit8 v1, p2, 0x8

    .line 130
    aget-byte p1, p1, p2

    and-int/lit16 p1, p1, 0xff

    int-to-short p1, p1

    .line 132
    aget-byte p0, p0, v0

    sget-object p2, Ldef/zf;->aTb:[I

    aget p2, p2, v1

    and-int/2addr p0, p2

    if-eqz p0, :cond_0

    or-int/lit16 p0, p1, 0x100

    int-to-short p1, p0

    :cond_0
    return p1
.end method

.method public static a(Ldef/zb$a;)V
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    .line 29
    sput-object p0, Ldef/zb;->aSU:Ljava/util/List;

    .line 30
    sput-object p0, Ldef/zb;->aSS:Ldef/cel;

    .line 31
    sput-object p0, Ldef/zb;->aST:Ldef/zi;

    return-void

    .line 35
    :cond_0
    invoke-virtual {p0}, Ldef/zb$a;->valid()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 39
    :cond_1
    invoke-virtual {p0}, Ldef/zb$a;->GX()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Ldef/zb;->aSU:Ljava/util/List;

    .line 40
    invoke-virtual {p0}, Ldef/zb$a;->GX()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ldef/zj;->K(Ljava/util/List;)Ldef/cel;

    move-result-object v0

    sput-object v0, Ldef/zb;->aSS:Ldef/cel;

    .line 41
    invoke-virtual {p0}, Ldef/zb$a;->GW()Ldef/zi;

    move-result-object p0

    sput-object p0, Ldef/zb;->aST:Ldef/zi;

    return-void
.end method

.method public static a(Ldef/zg;)V
    .locals 3

    if-eqz p0, :cond_1

    .line 52
    invoke-interface {p0}, Ldef/zg;->GY()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ldef/zg;->GY()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 56
    :cond_0
    new-instance v0, Ldef/zb$a;

    sget-object v1, Ldef/zb;->aSU:Ljava/util/List;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ldef/zb$a;-><init>(Ljava/util/List;Ldef/zb$1;)V

    invoke-virtual {v0, p0}, Ldef/zb$a;->b(Ldef/zg;)Ldef/zb$a;

    move-result-object p0

    invoke-static {p0}, Ldef/zb;->a(Ldef/zb$a;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static d(C)Ljava/lang/String;
    .locals 1

    .line 88
    invoke-static {p0}, Ldef/zb;->e(C)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x3007

    if-ne p0, v0, :cond_0

    const-string p0, "LING"

    return-object p0

    .line 92
    :cond_0
    sget-object v0, Ldef/zf;->aTd:[Ljava/lang/String;

    invoke-static {p0}, Ldef/zb;->f(C)I

    move-result p0

    aget-object p0, v0, p0

    return-object p0

    .line 95
    :cond_1
    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e(C)Z
    .locals 1

    const/16 v0, 0x4e00

    if-gt v0, p0, :cond_0

    const v0, 0x9fa5

    if-gt p0, v0, :cond_0

    .line 107
    invoke-static {p0}, Ldef/zb;->f(C)I

    move-result v0

    if-gtz v0, :cond_1

    :cond_0
    const/16 v0, 0x3007

    if-ne v0, p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static f(C)I
    .locals 3

    add-int/lit16 p0, p0, -0x4e00

    const/16 v0, 0x1b58

    if-ltz p0, :cond_0

    if-ge p0, v0, :cond_0

    .line 114
    sget-object v0, Ldef/zc;->aSV:[B

    sget-object v1, Ldef/zc;->aSW:[B

    invoke-static {v0, v1, p0}, Ldef/zb;->a([B[BI)S

    move-result p0

    return p0

    :cond_0
    const/16 v1, 0x36b0

    if-gt v0, p0, :cond_1

    if-ge p0, v1, :cond_1

    .line 117
    sget-object v1, Ldef/zd;->aSV:[B

    sget-object v2, Ldef/zd;->aSW:[B

    sub-int/2addr p0, v0

    invoke-static {v1, v2, p0}, Ldef/zb;->a([B[BI)S

    move-result p0

    return p0

    .line 120
    :cond_1
    sget-object v0, Ldef/ze;->aSV:[B

    sget-object v2, Ldef/ze;->aSW:[B

    sub-int/2addr p0, v1

    invoke-static {v0, v2, p0}, Ldef/zb;->a([B[BI)S

    move-result p0

    return p0
.end method
