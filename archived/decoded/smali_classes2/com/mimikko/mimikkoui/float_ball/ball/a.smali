.class public Lcom/mimikko/mimikkoui/float_ball/ball/a;
.super Ljava/lang/Object;
.source "LocationGravity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/float_ball/ball/a$a;
    }
.end annotation


# static fields
.field public static final BOTTOM:I = 0x40

.field public static final LEFT:I = 0x2

.field public static final RIGHT:I = 0x4

.field public static final TOP:I = 0x8

.field private static final cgA:I = 0x6

.field private static final cgB:I = 0x48

.field public static final cgw:I = 0xa

.field public static final cgx:I = 0xc

.field public static final cgy:I = 0x42

.field public static final cgz:I = 0x44


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static kU(I)I
    .locals 0

    and-int/lit8 p0, p0, 0x6

    return p0
.end method

.method public static kV(I)I
    .locals 0

    and-int/lit8 p0, p0, 0x48

    return p0
.end method

.method public static kW(I)Z
    .locals 0

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static kX(I)Z
    .locals 0

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
