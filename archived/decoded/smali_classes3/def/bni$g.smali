.class Ldef/bni$g;
.super Ldef/bni$a;
.source "CencSampleAuxiliaryDataFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bni;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "g"
.end annotation


# instance fields
.field final synthetic dzE:Ldef/bni;

.field private dzH:I

.field private dzK:I


# direct methods
.method public constructor <init>(Ldef/bni;IJ)V
    .locals 1

    .line 293
    iput-object p1, p0, Ldef/bni$g;->dzE:Ldef/bni;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldef/bni$a;-><init>(Ldef/bni;Ldef/bni$a;)V

    .line 294
    iput p2, p0, Ldef/bni$g;->dzK:I

    long-to-int p1, p3

    .line 295
    iput p1, p0, Ldef/bni$g;->dzH:I

    return-void
.end method


# virtual methods
.method public aEE()I
    .locals 1

    .line 299
    iget v0, p0, Ldef/bni$g;->dzK:I

    return v0
.end method

.method public aEF()J
    .locals 2

    .line 303
    iget v0, p0, Ldef/bni$g;->dzH:I

    int-to-long v0, v0

    return-wide v0
.end method
