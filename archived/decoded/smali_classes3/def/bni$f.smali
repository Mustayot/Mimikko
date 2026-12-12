.class Ldef/bni$f;
.super Ldef/bni$a;
.source "CencSampleAuxiliaryDataFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bni;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "f"
.end annotation


# instance fields
.field final synthetic dzE:Ldef/bni;

.field private dzG:B

.field private dzK:I


# direct methods
.method public constructor <init>(Ldef/bni;IJ)V
    .locals 1

    .line 257
    iput-object p1, p0, Ldef/bni$f;->dzE:Ldef/bni;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldef/bni$a;-><init>(Ldef/bni;Ldef/bni$a;)V

    .line 258
    iput p2, p0, Ldef/bni$f;->dzK:I

    long-to-int p1, p3

    int-to-byte p1, p1

    .line 259
    iput-byte p1, p0, Ldef/bni$f;->dzG:B

    return-void
.end method


# virtual methods
.method public aEE()I
    .locals 1

    .line 263
    iget v0, p0, Ldef/bni$f;->dzK:I

    return v0
.end method

.method public aEF()J
    .locals 2

    .line 267
    iget-byte v0, p0, Ldef/bni$f;->dzG:B

    int-to-long v0, v0

    return-wide v0
.end method
