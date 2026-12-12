.class Ldef/bni$d;
.super Ldef/bni$a;
.source "CencSampleAuxiliaryDataFormat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bni;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "d"
.end annotation


# instance fields
.field final synthetic dzE:Ldef/bni;

.field private dzF:B

.field private dzI:J


# direct methods
.method public constructor <init>(Ldef/bni;IJ)V
    .locals 1

    .line 167
    iput-object p1, p0, Ldef/bni$d;->dzE:Ldef/bni;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ldef/bni$a;-><init>(Ldef/bni;Ldef/bni$a;)V

    int-to-byte p1, p2

    .line 168
    iput-byte p1, p0, Ldef/bni$d;->dzF:B

    .line 169
    iput-wide p3, p0, Ldef/bni$d;->dzI:J

    return-void
.end method


# virtual methods
.method public aEE()I
    .locals 1

    .line 173
    iget-byte v0, p0, Ldef/bni$d;->dzF:B

    return v0
.end method

.method public aEF()J
    .locals 2

    .line 177
    iget-wide v0, p0, Ldef/bni$d;->dzI:J

    return-wide v0
.end method
