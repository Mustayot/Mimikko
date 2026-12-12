.class public final Ldef/aac;
.super Ljava/lang/Object;
.source "FieldArray.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field private static final aZK:Ldef/aad;


# instance fields
.field private aZL:[I

.field private aZM:[Ldef/aad;

.field private mGarbage:Z

.field private mSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    new-instance v0, Ldef/aad;

    invoke-direct {v0}, Ldef/aad;-><init>()V

    sput-object v0, Ldef/aac;->aZK:Ldef/aad;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/16 v0, 0xa

    .line 55
    invoke-direct {p0, v0}, Ldef/aac;-><init>(I)V

    return-void
.end method

.method constructor <init>(I)V
    .locals 2

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Ldef/aac;->mGarbage:Z

    .line 64
    invoke-direct {p0, p1}, Ldef/aac;->idealIntArraySize(I)I

    move-result p1

    .line 65
    new-array v1, p1, [I

    iput-object v1, p0, Ldef/aac;->aZL:[I

    .line 66
    new-array p1, p1, [Ldef/aad;

    iput-object p1, p0, Ldef/aac;->aZM:[Ldef/aad;

    .line 67
    iput v0, p0, Ldef/aac;->mSize:I

    return-void
.end method

.method private a([I[II)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p3, :cond_1

    .line 261
    aget v2, p1, v1

    aget v3, p2, v1

    if-eq v2, v3, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private a([Ldef/aad;[Ldef/aad;I)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p3, :cond_1

    .line 270
    aget-object v2, p1, v1

    aget-object v3, p2, v1

    invoke-virtual {v2, v3}, Ldef/aad;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private fr(I)I
    .locals 4

    .line 242
    iget v0, p0, Ldef/aac;->mSize:I

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-gt v1, v0, :cond_2

    add-int v2, v1, v0

    ushr-int/lit8 v2, v2, 0x1

    .line 246
    iget-object v3, p0, Ldef/aac;->aZL:[I

    aget v3, v3, v2

    if-ge v3, p1, :cond_0

    add-int/lit8 v2, v2, 0x1

    move v1, v2

    goto :goto_0

    :cond_0
    if-le v3, p1, :cond_1

    add-int/lit8 v2, v2, -0x1

    move v0, v2

    goto :goto_0

    :cond_1
    return v2

    :cond_2
    xor-int/lit8 p1, v1, -0x1

    return p1
.end method

.method private gc()V
    .locals 8

    .line 97
    iget v0, p0, Ldef/aac;->mSize:I

    .line 99
    iget-object v1, p0, Ldef/aac;->aZL:[I

    .line 100
    iget-object v2, p0, Ldef/aac;->aZM:[Ldef/aad;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v4, v0, :cond_2

    .line 103
    aget-object v6, v2, v4

    .line 105
    sget-object v7, Ldef/aac;->aZK:Ldef/aad;

    if-eq v6, v7, :cond_1

    if-eq v4, v5, :cond_0

    .line 107
    aget v7, v1, v4

    aput v7, v1, v5

    .line 108
    aput-object v6, v2, v5

    const/4 v6, 0x0

    .line 109
    aput-object v6, v2, v4

    :cond_0
    add-int/lit8 v5, v5, 0x1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 116
    :cond_2
    iput-boolean v3, p0, Ldef/aac;->mGarbage:Z

    .line 117
    iput v5, p0, Ldef/aac;->mSize:I

    return-void
.end method

.method private idealByteArraySize(I)I
    .locals 2

    const/4 v0, 0x4

    :goto_0
    const/16 v1, 0x20

    if-ge v0, v1, :cond_1

    const/4 v1, 0x1

    shl-int/2addr v1, v0

    add-int/lit8 v1, v1, -0xc

    if-gt p1, v1, :cond_0

    return v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return p1
.end method

.method private idealIntArraySize(I)I
    .locals 0

    mul-int/lit8 p1, p1, 0x4

    .line 229
    invoke-direct {p0, p1}, Ldef/aac;->idealByteArraySize(I)I

    move-result p1

    div-int/lit8 p1, p1, 0x4

    return p1
.end method


# virtual methods
.method public final Js()Ldef/aac;
    .locals 5

    .line 280
    invoke-virtual {p0}, Ldef/aac;->size()I

    move-result v0

    .line 281
    new-instance v1, Ldef/aac;

    invoke-direct {v1, v0}, Ldef/aac;-><init>(I)V

    .line 282
    iget-object v2, p0, Ldef/aac;->aZL:[I

    iget-object v3, v1, Ldef/aac;->aZL:[I

    const/4 v4, 0x0

    invoke-static {v2, v4, v3, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_0
    if-ge v4, v0, :cond_1

    .line 284
    iget-object v2, p0, Ldef/aac;->aZM:[Ldef/aad;

    aget-object v2, v2, v4

    if-eqz v2, :cond_0

    .line 285
    iget-object v2, v1, Ldef/aac;->aZM:[Ldef/aad;

    iget-object v3, p0, Ldef/aac;->aZM:[Ldef/aad;

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ldef/aad;->Ju()Ldef/aad;

    move-result-object v3

    aput-object v3, v2, v4

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 288
    :cond_1
    iput v0, v1, Ldef/aac;->mSize:I

    return-object v1
.end method

.method a(ILdef/aad;)V
    .locals 6

    .line 125
    invoke-direct {p0, p1}, Ldef/aac;->fr(I)I

    move-result v0

    if-ltz v0, :cond_0

    .line 128
    iget-object p1, p0, Ldef/aac;->aZM:[Ldef/aad;

    aput-object p2, p1, v0

    goto/16 :goto_0

    :cond_0
    xor-int/lit8 v0, v0, -0x1

    .line 132
    iget v1, p0, Ldef/aac;->mSize:I

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Ldef/aac;->aZM:[Ldef/aad;

    aget-object v1, v1, v0

    sget-object v2, Ldef/aac;->aZK:Ldef/aad;

    if-ne v1, v2, :cond_1

    .line 133
    iget-object v1, p0, Ldef/aac;->aZL:[I

    aput p1, v1, v0

    .line 134
    iget-object p1, p0, Ldef/aac;->aZM:[Ldef/aad;

    aput-object p2, p1, v0

    return-void

    .line 138
    :cond_1
    iget-boolean v1, p0, Ldef/aac;->mGarbage:Z

    if-eqz v1, :cond_2

    iget v1, p0, Ldef/aac;->mSize:I

    iget-object v2, p0, Ldef/aac;->aZL:[I

    array-length v2, v2

    if-lt v1, v2, :cond_2

    .line 139
    invoke-direct {p0}, Ldef/aac;->gc()V

    .line 142
    invoke-direct {p0, p1}, Ldef/aac;->fr(I)I

    move-result v0

    xor-int/lit8 v0, v0, -0x1

    .line 145
    :cond_2
    iget v1, p0, Ldef/aac;->mSize:I

    iget-object v2, p0, Ldef/aac;->aZL:[I

    array-length v2, v2

    if-lt v1, v2, :cond_3

    .line 146
    iget v1, p0, Ldef/aac;->mSize:I

    add-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v1}, Ldef/aac;->idealIntArraySize(I)I

    move-result v1

    .line 148
    new-array v2, v1, [I

    .line 149
    new-array v1, v1, [Ldef/aad;

    .line 151
    iget-object v3, p0, Ldef/aac;->aZL:[I

    iget-object v4, p0, Ldef/aac;->aZL:[I

    array-length v4, v4

    const/4 v5, 0x0

    invoke-static {v3, v5, v2, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 152
    iget-object v3, p0, Ldef/aac;->aZM:[Ldef/aad;

    iget-object v4, p0, Ldef/aac;->aZM:[Ldef/aad;

    array-length v4, v4

    invoke-static {v3, v5, v1, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 154
    iput-object v2, p0, Ldef/aac;->aZL:[I

    .line 155
    iput-object v1, p0, Ldef/aac;->aZM:[Ldef/aad;

    .line 158
    :cond_3
    iget v1, p0, Ldef/aac;->mSize:I

    sub-int/2addr v1, v0

    if-eqz v1, :cond_4

    .line 159
    iget-object v1, p0, Ldef/aac;->aZL:[I

    iget-object v2, p0, Ldef/aac;->aZL:[I

    add-int/lit8 v3, v0, 0x1

    iget v4, p0, Ldef/aac;->mSize:I

    sub-int/2addr v4, v0

    invoke-static {v1, v0, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 160
    iget-object v1, p0, Ldef/aac;->aZM:[Ldef/aad;

    iget-object v2, p0, Ldef/aac;->aZM:[Ldef/aad;

    iget v4, p0, Ldef/aac;->mSize:I

    sub-int/2addr v4, v0

    invoke-static {v1, v0, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 163
    :cond_4
    iget-object v1, p0, Ldef/aac;->aZL:[I

    aput p1, v1, v0

    .line 164
    iget-object p1, p0, Ldef/aac;->aZM:[Ldef/aad;

    aput-object p2, p1, v0

    .line 165
    iget p1, p0, Ldef/aac;->mSize:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ldef/aac;->mSize:I

    :goto_0
    return-void
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 43
    invoke-virtual {p0}, Ldef/aac;->Js()Ldef/aac;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 203
    :cond_0
    instance-of v1, p1, Ldef/aac;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 207
    :cond_1
    check-cast p1, Ldef/aac;

    .line 208
    invoke-virtual {p0}, Ldef/aac;->size()I

    move-result v1

    invoke-virtual {p1}, Ldef/aac;->size()I

    move-result v3

    if-eq v1, v3, :cond_2

    return v2

    .line 211
    :cond_2
    iget-object v1, p0, Ldef/aac;->aZL:[I

    iget-object v3, p1, Ldef/aac;->aZL:[I

    iget v4, p0, Ldef/aac;->mSize:I

    invoke-direct {p0, v1, v3, v4}, Ldef/aac;->a([I[II)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Ldef/aac;->aZM:[Ldef/aad;

    iget-object p1, p1, Ldef/aac;->aZM:[Ldef/aad;

    iget v3, p0, Ldef/aac;->mSize:I

    .line 212
    invoke-direct {p0, v1, p1, v3}, Ldef/aac;->a([Ldef/aad;[Ldef/aad;I)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method fp(I)Ldef/aad;
    .locals 2

    .line 75
    invoke-direct {p0, p1}, Ldef/aac;->fr(I)I

    move-result p1

    if-ltz p1, :cond_1

    .line 77
    iget-object v0, p0, Ldef/aac;->aZM:[Ldef/aad;

    aget-object v0, v0, p1

    sget-object v1, Ldef/aac;->aZK:Ldef/aad;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 80
    :cond_0
    iget-object v0, p0, Ldef/aac;->aZM:[Ldef/aad;

    aget-object p1, v0, p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method fq(I)Ldef/aad;
    .locals 1

    .line 191
    iget-boolean v0, p0, Ldef/aac;->mGarbage:Z

    if-eqz v0, :cond_0

    .line 192
    invoke-direct {p0}, Ldef/aac;->gc()V

    .line 195
    :cond_0
    iget-object v0, p0, Ldef/aac;->aZM:[Ldef/aad;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public hashCode()I
    .locals 3

    .line 217
    iget-boolean v0, p0, Ldef/aac;->mGarbage:Z

    if-eqz v0, :cond_0

    .line 218
    invoke-direct {p0}, Ldef/aac;->gc()V

    :cond_0
    const/16 v0, 0x11

    const/4 v1, 0x0

    .line 221
    :goto_0
    iget v2, p0, Ldef/aac;->mSize:I

    if-ge v1, v2, :cond_1

    mul-int/lit8 v0, v0, 0x1f

    .line 222
    iget-object v2, p0, Ldef/aac;->aZL:[I

    aget v2, v2, v1

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 223
    iget-object v2, p0, Ldef/aac;->aZM:[Ldef/aad;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Ldef/aad;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 182
    invoke-virtual {p0}, Ldef/aac;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method remove(I)V
    .locals 2

    .line 88
    invoke-direct {p0, p1}, Ldef/aac;->fr(I)I

    move-result p1

    if-ltz p1, :cond_0

    .line 90
    iget-object v0, p0, Ldef/aac;->aZM:[Ldef/aad;

    aget-object v0, v0, p1

    sget-object v1, Ldef/aac;->aZK:Ldef/aad;

    if-eq v0, v1, :cond_0

    .line 91
    iget-object v0, p0, Ldef/aac;->aZM:[Ldef/aad;

    sget-object v1, Ldef/aac;->aZK:Ldef/aad;

    aput-object v1, v0, p1

    const/4 p1, 0x1

    .line 92
    iput-boolean p1, p0, Ldef/aac;->mGarbage:Z

    :cond_0
    return-void
.end method

.method size()I
    .locals 1

    .line 174
    iget-boolean v0, p0, Ldef/aac;->mGarbage:Z

    if-eqz v0, :cond_0

    .line 175
    invoke-direct {p0}, Ldef/aac;->gc()V

    .line 178
    :cond_0
    iget v0, p0, Ldef/aac;->mSize:I

    return v0
.end method
