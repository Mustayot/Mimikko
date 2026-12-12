.class Ldef/bni$c;
.super Ldef/bni$a;
.source "CencSampleAuxiliaryDataFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bni;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field final synthetic dzE:Ldef/bni;

.field private dzF:B

.field private dzH:I


# direct methods
.method public constructor <init>(Ldef/bni;IJ)V
    .locals 1

    .line 149
    iput-object p1, p0, Ldef/bni$c;->dzE:Ldef/bni;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldef/bni$a;-><init>(Ldef/bni;Ldef/bni$a;)V

    int-to-byte p1, p2

    .line 150
    iput-byte p1, p0, Ldef/bni$c;->dzF:B

    long-to-int p1, p3

    .line 151
    iput p1, p0, Ldef/bni$c;->dzH:I

    return-void
.end method


# virtual methods
.method public aEE()I
    .locals 1

    .line 155
    iget-byte v0, p0, Ldef/bni$c;->dzF:B

    return v0
.end method

.method public aEF()J
    .locals 2

    .line 159
    iget v0, p0, Ldef/bni$c;->dzH:I

    int-to-long v0, v0

    return-wide v0
.end method
