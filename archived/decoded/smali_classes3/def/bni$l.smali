.class Ldef/bni$l;
.super Ldef/bni$a;
.source "CencSampleAuxiliaryDataFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bni;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "l"
.end annotation


# instance fields
.field final synthetic dzE:Ldef/bni;

.field private dzH:I

.field private dzL:S


# direct methods
.method public constructor <init>(Ldef/bni;IJ)V
    .locals 1

    .line 221
    iput-object p1, p0, Ldef/bni$l;->dzE:Ldef/bni;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldef/bni$a;-><init>(Ldef/bni;Ldef/bni$a;)V

    int-to-short p1, p2

    .line 222
    iput-short p1, p0, Ldef/bni$l;->dzL:S

    long-to-int p1, p3

    .line 223
    iput p1, p0, Ldef/bni$l;->dzH:I

    return-void
.end method


# virtual methods
.method public aEE()I
    .locals 1

    .line 227
    iget-short v0, p0, Ldef/bni$l;->dzL:S

    return v0
.end method

.method public aEF()J
    .locals 2

    .line 231
    iget v0, p0, Ldef/bni$l;->dzH:I

    int-to-long v0, v0

    return-wide v0
.end method
