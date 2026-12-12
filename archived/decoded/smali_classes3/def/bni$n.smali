.class Ldef/bni$n;
.super Ldef/bni$a;
.source "CencSampleAuxiliaryDataFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bni;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "n"
.end annotation


# instance fields
.field final synthetic dzE:Ldef/bni;

.field private dzJ:S

.field private dzL:S


# direct methods
.method public constructor <init>(Ldef/bni;IJ)V
    .locals 1

    .line 203
    iput-object p1, p0, Ldef/bni$n;->dzE:Ldef/bni;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldef/bni$a;-><init>(Ldef/bni;Ldef/bni$a;)V

    int-to-short p1, p2

    .line 204
    iput-short p1, p0, Ldef/bni$n;->dzL:S

    long-to-int p1, p3

    int-to-short p1, p1

    .line 205
    iput-short p1, p0, Ldef/bni$n;->dzJ:S

    return-void
.end method


# virtual methods
.method public aEE()I
    .locals 1

    .line 209
    iget-short v0, p0, Ldef/bni$n;->dzL:S

    return v0
.end method

.method public aEF()J
    .locals 2

    .line 213
    iget-short v0, p0, Ldef/bni$n;->dzJ:S

    int-to-long v0, v0

    return-wide v0
.end method
