.class Ldef/bni$i;
.super Ldef/bni$a;
.source "CencSampleAuxiliaryDataFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bni;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "i"
.end annotation


# instance fields
.field final synthetic dzE:Ldef/bni;

.field private dzJ:S

.field private dzK:I


# direct methods
.method public constructor <init>(Ldef/bni;IJ)V
    .locals 1

    .line 275
    iput-object p1, p0, Ldef/bni$i;->dzE:Ldef/bni;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldef/bni$a;-><init>(Ldef/bni;Ldef/bni$a;)V

    .line 276
    iput p2, p0, Ldef/bni$i;->dzK:I

    long-to-int p1, p3

    int-to-short p1, p1

    .line 277
    iput-short p1, p0, Ldef/bni$i;->dzJ:S

    return-void
.end method


# virtual methods
.method public aEE()I
    .locals 1

    .line 281
    iget v0, p0, Ldef/bni$i;->dzK:I

    return v0
.end method

.method public aEF()J
    .locals 2

    .line 285
    iget-short v0, p0, Ldef/bni$i;->dzJ:S

    int-to-long v0, v0

    return-wide v0
.end method
