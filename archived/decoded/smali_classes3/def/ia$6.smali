.class Ldef/ia$6;
.super Ljava/lang/Object;
.source "RandomCompat.java"

# interfaces
.implements Ldef/io;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ia;->e(DD)Ldef/hp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aqI:Ldef/ia;

.field private final aqQ:D

.field final synthetic aqR:D

.field final synthetic aqS:D


# direct methods
.method constructor <init>(Ldef/ia;DD)V
    .locals 0

    .line 328
    iput-object p1, p0, Ldef/ia$6;->aqI:Ldef/ia;

    iput-wide p2, p0, Ldef/ia$6;->aqR:D

    iput-wide p4, p0, Ldef/ia$6;->aqS:D

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 330
    iget-wide p1, p0, Ldef/ia$6;->aqR:D

    iget-wide p3, p0, Ldef/ia$6;->aqS:D

    sub-double/2addr p1, p3

    iput-wide p1, p0, Ldef/ia$6;->aqQ:D

    return-void
.end method


# virtual methods
.method public getAsDouble()D
    .locals 5

    .line 334
    iget-object v0, p0, Ldef/ia$6;->aqI:Ldef/ia;

    invoke-static {v0}, Ldef/ia;->a(Ldef/ia;)Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextDouble()D

    move-result-wide v0

    iget-wide v2, p0, Ldef/ia$6;->aqQ:D

    mul-double v0, v0, v2

    iget-wide v2, p0, Ldef/ia$6;->aqS:D

    add-double/2addr v0, v2

    .line 335
    iget-wide v2, p0, Ldef/ia$6;->aqR:D

    cmpl-double v4, v0, v2

    if-ltz v4, :cond_0

    .line 336
    iget-wide v0, p0, Ldef/ia$6;->aqR:D

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    :cond_0
    return-wide v0
.end method
