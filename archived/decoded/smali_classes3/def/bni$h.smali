.class Ldef/bni$h;
.super Ldef/bni$a;
.source "CencSampleAuxiliaryDataFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bni;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "h"
.end annotation


# instance fields
.field final synthetic dzE:Ldef/bni;

.field private dzI:J

.field private dzK:I


# direct methods
.method public constructor <init>(Ldef/bni;IJ)V
    .locals 1

    .line 311
    iput-object p1, p0, Ldef/bni$h;->dzE:Ldef/bni;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldef/bni$a;-><init>(Ldef/bni;Ldef/bni$a;)V

    .line 312
    iput p2, p0, Ldef/bni$h;->dzK:I

    .line 313
    iput-wide p3, p0, Ldef/bni$h;->dzI:J

    return-void
.end method


# virtual methods
.method public aEE()I
    .locals 1

    .line 317
    iget v0, p0, Ldef/bni$h;->dzK:I

    return v0
.end method

.method public aEF()J
    .locals 2

    .line 321
    iget-wide v0, p0, Ldef/bni$h;->dzI:J

    return-wide v0
.end method
