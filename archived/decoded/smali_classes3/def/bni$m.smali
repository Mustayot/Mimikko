.class Ldef/bni$m;
.super Ldef/bni$a;
.source "CencSampleAuxiliaryDataFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bni;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "m"
.end annotation


# instance fields
.field final synthetic dzE:Ldef/bni;

.field private dzI:J

.field private dzL:S


# direct methods
.method public constructor <init>(Ldef/bni;IJ)V
    .locals 1

    .line 239
    iput-object p1, p0, Ldef/bni$m;->dzE:Ldef/bni;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldef/bni$a;-><init>(Ldef/bni;Ldef/bni$a;)V

    int-to-short p1, p2

    .line 240
    iput-short p1, p0, Ldef/bni$m;->dzL:S

    .line 241
    iput-wide p3, p0, Ldef/bni$m;->dzI:J

    return-void
.end method


# virtual methods
.method public aEE()I
    .locals 1

    .line 245
    iget-short v0, p0, Ldef/bni$m;->dzL:S

    return v0
.end method

.method public aEF()J
    .locals 2

    .line 249
    iget-wide v0, p0, Ldef/bni$m;->dzI:J

    return-wide v0
.end method
