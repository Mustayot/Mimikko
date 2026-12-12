.class public Ldef/bni;
.super Ljava/lang/Object;
.source "CencSampleAuxiliaryDataFormat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bni$a;,
        Ldef/bni$b;,
        Ldef/bni$c;,
        Ldef/bni$d;,
        Ldef/bni$e;,
        Ldef/bni$f;,
        Ldef/bni$g;,
        Ldef/bni$h;,
        Ldef/bni$i;,
        Ldef/bni$j;,
        Ldef/bni$k;,
        Ldef/bni$l;,
        Ldef/bni$m;,
        Ldef/bni$n;
    }
.end annotation


# instance fields
.field public dzD:[Ldef/bni$j;

.field public iv:[B


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 21
    new-array v0, v0, [B

    iput-object v0, p0, Ldef/bni;->iv:[B

    const/4 v0, 0x0

    .line 22
    iput-object v0, p0, Ldef/bni;->dzD:[Ldef/bni$j;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_5

    .line 73
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 77
    :cond_1
    check-cast p1, Ldef/bni;

    .line 79
    new-instance v2, Ljava/math/BigInteger;

    iget-object v3, p0, Ldef/bni;->iv:[B

    invoke-direct {v2, v3}, Ljava/math/BigInteger;-><init>([B)V

    new-instance v3, Ljava/math/BigInteger;

    iget-object v4, p1, Ldef/bni;->iv:[B

    invoke-direct {v3, v4}, Ljava/math/BigInteger;-><init>([B)V

    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 82
    :cond_2
    iget-object v2, p0, Ldef/bni;->dzD:[Ldef/bni$j;

    if-eqz v2, :cond_3

    iget-object v2, p0, Ldef/bni;->dzD:[Ldef/bni$j;

    iget-object p1, p1, Ldef/bni;->dzD:[Ldef/bni$j;

    invoke-static {v2, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_3
    iget-object p1, p1, Ldef/bni;->dzD:[Ldef/bni$j;

    if-eqz p1, :cond_4

    :goto_0
    return v1

    :cond_4
    return v0

    :cond_5
    :goto_1
    return v1
.end method

.method public getSize()I
    .locals 2

    .line 25
    iget-object v0, p0, Ldef/bni;->iv:[B

    array-length v0, v0

    .line 26
    iget-object v1, p0, Ldef/bni;->dzD:[Ldef/bni$j;

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldef/bni;->dzD:[Ldef/bni$j;

    array-length v1, v1

    if-lez v1, :cond_0

    add-int/lit8 v0, v0, 0x2

    .line 28
    iget-object v1, p0, Ldef/bni;->dzD:[Ldef/bni$j;

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x6

    add-int/2addr v0, v1

    :cond_0
    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 91
    iget-object v0, p0, Ldef/bni;->iv:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bni;->iv:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    .line 92
    iget-object v2, p0, Ldef/bni;->dzD:[Ldef/bni$j;

    if-eqz v2, :cond_1

    iget-object v1, p0, Ldef/bni;->dzD:[Ldef/bni$j;

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v1

    :cond_1
    add-int/2addr v0, v1

    return v0
.end method

.method public o(IJ)Ldef/bni$j;
    .locals 7

    const-wide/32 v0, 0x7fffffff

    const-wide/16 v2, 0x7fff

    const-wide/16 v4, 0x7f

    const/16 v6, 0x7f

    if-gt p1, v6, :cond_3

    cmp-long v6, p2, v4

    if-gtz v6, :cond_0

    .line 37
    new-instance v0, Ldef/bni$b;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/bni$b;-><init>(Ldef/bni;IJ)V

    return-object v0

    :cond_0
    cmp-long v4, p2, v2

    if-gtz v4, :cond_1

    .line 39
    new-instance v0, Ldef/bni$e;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/bni$e;-><init>(Ldef/bni;IJ)V

    return-object v0

    :cond_1
    cmp-long v2, p2, v0

    if-gtz v2, :cond_2

    .line 41
    new-instance v0, Ldef/bni$c;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/bni$c;-><init>(Ldef/bni;IJ)V

    return-object v0

    .line 43
    :cond_2
    new-instance v0, Ldef/bni$d;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/bni$d;-><init>(Ldef/bni;IJ)V

    return-object v0

    :cond_3
    const/16 v6, 0x7fff

    if-gt p1, v6, :cond_7

    cmp-long v6, p2, v4

    if-gtz v6, :cond_4

    .line 47
    new-instance v0, Ldef/bni$k;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/bni$k;-><init>(Ldef/bni;IJ)V

    return-object v0

    :cond_4
    cmp-long v4, p2, v2

    if-gtz v4, :cond_5

    .line 49
    new-instance v0, Ldef/bni$n;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/bni$n;-><init>(Ldef/bni;IJ)V

    return-object v0

    :cond_5
    cmp-long v2, p2, v0

    if-gtz v2, :cond_6

    .line 51
    new-instance v0, Ldef/bni$l;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/bni$l;-><init>(Ldef/bni;IJ)V

    return-object v0

    .line 53
    :cond_6
    new-instance v0, Ldef/bni$m;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/bni$m;-><init>(Ldef/bni;IJ)V

    return-object v0

    :cond_7
    cmp-long v6, p2, v4

    if-gtz v6, :cond_8

    .line 57
    new-instance v0, Ldef/bni$f;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/bni$f;-><init>(Ldef/bni;IJ)V

    return-object v0

    :cond_8
    cmp-long v4, p2, v2

    if-gtz v4, :cond_9

    .line 59
    new-instance v0, Ldef/bni$i;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/bni$i;-><init>(Ldef/bni;IJ)V

    return-object v0

    :cond_9
    cmp-long v2, p2, v0

    if-gtz v2, :cond_a

    .line 61
    new-instance v0, Ldef/bni$g;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/bni$g;-><init>(Ldef/bni;IJ)V

    return-object v0

    .line 63
    :cond_a
    new-instance v0, Ldef/bni$h;

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/bni$h;-><init>(Ldef/bni;IJ)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Entry{iv="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 99
    iget-object v1, p0, Ldef/bni;->iv:[B

    invoke-static {v1}, Ldef/sk;->z([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", pairs="

    .line 100
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/bni;->dzD:[Ldef/bni$j;

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 101
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 98
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
