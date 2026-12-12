.class public Ldef/awb;
.super Ljava/lang/Object;
.source "Utils.java"


# static fields
.field private static final bVV:I = 0x2710

.field private static final bVW:I = 0x64

.field private static final bVX:Ljava/util/TimeZone;

.field private static final bVY:Ljava/util/Calendar;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "Asia/Shanghai"

    .line 14
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    sput-object v0, Ldef/awb;->bVX:Ljava/util/TimeZone;

    .line 15
    sget-object v0, Ldef/awb;->bVX:Ljava/util/TimeZone;

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v0

    sput-object v0, Ldef/awb;->bVY:Ljava/util/Calendar;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/util/Calendar;)I
    .locals 3

    const/4 v0, 0x1

    .line 32
    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/4 v2, 0x2

    .line 33
    invoke-virtual {p0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/2addr v2, v0

    const/4 v0, 0x5

    .line 34
    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    mul-int/lit16 v1, v1, 0x2710

    mul-int/lit8 v2, v2, 0x64

    add-int/2addr v1, v2

    add-int/2addr v1, p0

    return v1
.end method

.method public static b(Ljava/util/Calendar;)I
    .locals 3

    const/4 v0, 0x1

    .line 45
    invoke-virtual {p0, v0}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/4 v2, 0x2

    .line 46
    invoke-virtual {p0, v2}, Ljava/util/Calendar;->get(I)I

    move-result p0

    add-int/2addr p0, v0

    mul-int/lit8 v1, v1, 0x64

    add-int/2addr v1, p0

    return v1
.end method

.method public static cc(J)I
    .locals 1

    .line 26
    sget-object v0, Ldef/awb;->bVY:Ljava/util/Calendar;

    .line 27
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 28
    invoke-static {v0}, Ldef/awb;->a(Ljava/util/Calendar;)I

    move-result p0

    return p0
.end method

.method public static cd(J)I
    .locals 1

    .line 39
    sget-object v0, Ldef/awb;->bVY:Ljava/util/Calendar;

    .line 40
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 41
    invoke-static {v0}, Ldef/awb;->b(Ljava/util/Calendar;)I

    move-result p0

    return p0
.end method

.method public static getCalendar()Ljava/util/Calendar;
    .locals 1

    .line 22
    sget-object v0, Ldef/awb;->bVY:Ljava/util/Calendar;

    return-object v0
.end method

.method public static getTimeZone()Ljava/util/TimeZone;
    .locals 1

    .line 18
    sget-object v0, Ldef/awb;->bVX:Ljava/util/TimeZone;

    return-object v0
.end method
