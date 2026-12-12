.class public Ldef/bmz;
.super Ldef/afk;
.source "TemporalLayerSampleGroup.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "tscl"


# instance fields
.field dzb:I

.field dzc:I

.field dzd:Z

.field dze:I

.field dzf:J

.field dzg:J

.field dzh:I

.field dzi:I

.field dzj:I

.field dzk:I

.field dzl:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ldef/afk;-><init>()V

    return-void
.end method


# virtual methods
.method public H(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 122
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/bmz;->dzb:I

    .line 123
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    and-int/lit16 v1, v0, 0xc0

    shr-int/lit8 v1, v1, 0x6

    .line 124
    iput v1, p0, Ldef/bmz;->dzc:I

    and-int/lit8 v1, v0, 0x20

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 125
    :goto_0
    iput-boolean v1, p0, Ldef/bmz;->dzd:Z

    and-int/lit8 v0, v0, 0x1f

    .line 126
    iput v0, p0, Ldef/bmz;->dze:I

    .line 127
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/bmz;->dzf:J

    .line 128
    invoke-static {p1}, Ldef/sm;->z(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/bmz;->dzg:J

    .line 129
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/bmz;->dzh:I

    .line 130
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/bmz;->dzi:I

    .line 131
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/bmz;->dzj:I

    .line 132
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/bmz;->dzk:I

    .line 133
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Ldef/bmz;->dzl:I

    return-void
.end method

.method public Ns()Ljava/nio/ByteBuffer;
    .locals 3

    const/16 v0, 0x14

    .line 138
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 140
    iget v1, p0, Ldef/bmz;->dzb:I

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 141
    iget v1, p0, Ldef/bmz;->dzc:I

    shl-int/lit8 v1, v1, 0x6

    iget-boolean v2, p0, Ldef/bmz;->dzd:Z

    if-eqz v2, :cond_0

    const/16 v2, 0x20

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    add-int/2addr v1, v2

    iget v2, p0, Ldef/bmz;->dze:I

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 143
    iget-wide v1, p0, Ldef/bmz;->dzf:J

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 144
    iget-wide v1, p0, Ldef/bmz;->dzg:J

    invoke-static {v0, v1, v2}, Ldef/so;->d(Ljava/nio/ByteBuffer;J)V

    .line 145
    iget v1, p0, Ldef/bmz;->dzh:I

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 146
    iget v1, p0, Ldef/bmz;->dzi:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 147
    iget v1, p0, Ldef/bmz;->dzj:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 148
    iget v1, p0, Ldef/bmz;->dzk:I

    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 149
    iget v1, p0, Ldef/bmz;->dzl:I

    invoke-static {v0, v1}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 150
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public aEc()I
    .locals 1

    .line 33
    iget v0, p0, Ldef/bmz;->dzb:I

    return v0
.end method

.method public aEd()I
    .locals 1

    .line 41
    iget v0, p0, Ldef/bmz;->dzc:I

    return v0
.end method

.method public aEe()Z
    .locals 1

    .line 49
    iget-boolean v0, p0, Ldef/bmz;->dzd:Z

    return v0
.end method

.method public aEf()I
    .locals 1

    .line 57
    iget v0, p0, Ldef/bmz;->dze:I

    return v0
.end method

.method public aEg()J
    .locals 2

    .line 65
    iget-wide v0, p0, Ldef/bmz;->dzf:J

    return-wide v0
.end method

.method public aEh()J
    .locals 2

    .line 73
    iget-wide v0, p0, Ldef/bmz;->dzg:J

    return-wide v0
.end method

.method public aEi()I
    .locals 1

    .line 81
    iget v0, p0, Ldef/bmz;->dzh:I

    return v0
.end method

.method public aEj()I
    .locals 1

    .line 89
    iget v0, p0, Ldef/bmz;->dzi:I

    return v0
.end method

.method public aEk()I
    .locals 1

    .line 97
    iget v0, p0, Ldef/bmz;->dzj:I

    return v0
.end method

.method public aEl()I
    .locals 1

    .line 105
    iget v0, p0, Ldef/bmz;->dzk:I

    return v0
.end method

.method public aEm()I
    .locals 1

    .line 113
    iget v0, p0, Ldef/bmz;->dzl:I

    return v0
.end method

.method public cX(J)V
    .locals 0

    .line 69
    iput-wide p1, p0, Ldef/bmz;->dzf:J

    return-void
.end method

.method public cY(J)V
    .locals 0

    .line 77
    iput-wide p1, p0, Ldef/bmz;->dzg:J

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_d

    .line 162
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 164
    :cond_1
    check-cast p1, Ldef/bmz;

    .line 166
    iget v2, p0, Ldef/bmz;->dzb:I

    iget v3, p1, Ldef/bmz;->dzb:I

    if-eq v2, v3, :cond_2

    return v1

    .line 167
    :cond_2
    iget v2, p0, Ldef/bmz;->dzj:I

    iget v3, p1, Ldef/bmz;->dzj:I

    if-eq v2, v3, :cond_3

    return v1

    .line 168
    :cond_3
    iget v2, p0, Ldef/bmz;->dzl:I

    iget v3, p1, Ldef/bmz;->dzl:I

    if-eq v2, v3, :cond_4

    return v1

    .line 169
    :cond_4
    iget v2, p0, Ldef/bmz;->dzk:I

    iget v3, p1, Ldef/bmz;->dzk:I

    if-eq v2, v3, :cond_5

    return v1

    .line 170
    :cond_5
    iget v2, p0, Ldef/bmz;->dzi:I

    iget v3, p1, Ldef/bmz;->dzi:I

    if-eq v2, v3, :cond_6

    return v1

    .line 171
    :cond_6
    iget-wide v2, p0, Ldef/bmz;->dzg:J

    iget-wide v4, p1, Ldef/bmz;->dzg:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_7

    return v1

    .line 172
    :cond_7
    iget v2, p0, Ldef/bmz;->dzh:I

    iget v3, p1, Ldef/bmz;->dzh:I

    if-eq v2, v3, :cond_8

    return v1

    .line 173
    :cond_8
    iget-wide v2, p0, Ldef/bmz;->dzf:J

    iget-wide v4, p1, Ldef/bmz;->dzf:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_9

    return v1

    .line 174
    :cond_9
    iget v2, p0, Ldef/bmz;->dze:I

    iget v3, p1, Ldef/bmz;->dze:I

    if-eq v2, v3, :cond_a

    return v1

    .line 175
    :cond_a
    iget v2, p0, Ldef/bmz;->dzc:I

    iget v3, p1, Ldef/bmz;->dzc:I

    if-eq v2, v3, :cond_b

    return v1

    .line 176
    :cond_b
    iget-boolean v2, p0, Ldef/bmz;->dzd:Z

    iget-boolean p1, p1, Ldef/bmz;->dzd:Z

    if-eq v2, p1, :cond_c

    return v1

    :cond_c
    return v0

    :cond_d
    :goto_0
    return v1
.end method

.method public fQ(Z)V
    .locals 0

    .line 53
    iput-boolean p1, p0, Ldef/bmz;->dzd:Z

    return-void
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    const-string v0, "tscl"

    return-object v0
.end method

.method public hashCode()I
    .locals 6

    .line 183
    iget v0, p0, Ldef/bmz;->dzb:I

    mul-int/lit8 v0, v0, 0x1f

    .line 184
    iget v1, p0, Ldef/bmz;->dzc:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 185
    iget-boolean v1, p0, Ldef/bmz;->dzd:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 186
    iget v1, p0, Ldef/bmz;->dze:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 187
    iget-wide v1, p0, Ldef/bmz;->dzf:J

    iget-wide v3, p0, Ldef/bmz;->dzf:J

    const/16 v5, 0x20

    ushr-long/2addr v3, v5

    xor-long/2addr v1, v3

    long-to-int v1, v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 188
    iget-wide v1, p0, Ldef/bmz;->dzg:J

    iget-wide v3, p0, Ldef/bmz;->dzg:J

    ushr-long/2addr v3, v5

    xor-long/2addr v1, v3

    long-to-int v1, v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 189
    iget v1, p0, Ldef/bmz;->dzh:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 190
    iget v1, p0, Ldef/bmz;->dzi:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 191
    iget v1, p0, Ldef/bmz;->dzj:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 192
    iget v1, p0, Ldef/bmz;->dzk:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 193
    iget v1, p0, Ldef/bmz;->dzl:I

    add-int/2addr v0, v1

    return v0
.end method

.method public pV(I)V
    .locals 0

    .line 37
    iput p1, p0, Ldef/bmz;->dzb:I

    return-void
.end method

.method public pW(I)V
    .locals 0

    .line 45
    iput p1, p0, Ldef/bmz;->dzc:I

    return-void
.end method

.method public pX(I)V
    .locals 0

    .line 61
    iput p1, p0, Ldef/bmz;->dze:I

    return-void
.end method

.method public pY(I)V
    .locals 0

    .line 85
    iput p1, p0, Ldef/bmz;->dzh:I

    return-void
.end method

.method public pZ(I)V
    .locals 0

    .line 93
    iput p1, p0, Ldef/bmz;->dzi:I

    return-void
.end method

.method public qa(I)V
    .locals 0

    .line 101
    iput p1, p0, Ldef/bmz;->dzj:I

    return-void
.end method

.method public qb(I)V
    .locals 0

    .line 109
    iput p1, p0, Ldef/bmz;->dzk:I

    return-void
.end method

.method public qc(I)V
    .locals 0

    .line 117
    iput p1, p0, Ldef/bmz;->dzl:I

    return-void
.end method

.method public size()I
    .locals 1

    const/16 v0, 0x14

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TemporalLayerSampleGroup{temporalLayerId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 200
    iget v1, p0, Ldef/bmz;->dzb:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", tlprofile_space="

    .line 201
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmz;->dzc:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", tltier_flag="

    .line 202
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/bmz;->dzd:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", tlprofile_idc="

    .line 203
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmz;->dze:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", tlprofile_compatibility_flags="

    .line 204
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/bmz;->dzf:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", tlconstraint_indicator_flags="

    .line 205
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/bmz;->dzg:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", tllevel_idc="

    .line 206
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmz;->dzh:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", tlMaxBitRate="

    .line 207
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmz;->dzi:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", tlAvgBitRate="

    .line 208
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmz;->dzj:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", tlConstantFrameRate="

    .line 209
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmz;->dzk:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", tlAvgFrameRate="

    .line 210
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/bmz;->dzl:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 211
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 199
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
