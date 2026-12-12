.class public Ldef/aug;
.super Ljava/lang/Object;
.source "BufferUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/nio/IntBuffer;[I)Ljava/nio/Buffer;
    .locals 2

    if-eqz p0, :cond_1

    .line 124
    invoke-virtual {p0}, Ljava/nio/IntBuffer;->capacity()I

    move-result v0

    array-length v1, p1

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 127
    :cond_0
    invoke-virtual {p0}, Ljava/nio/IntBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_1

    .line 125
    :cond_1
    :goto_0
    array-length p0, p1

    mul-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ldef/aug;->jy(I)Ljava/nio/IntBuffer;

    move-result-object p0

    .line 130
    :goto_1
    invoke-virtual {p0}, Ljava/nio/IntBuffer;->clear()Ljava/nio/Buffer;

    .line 131
    invoke-virtual {p0, p1}, Ljava/nio/IntBuffer;->put([I)Ljava/nio/IntBuffer;

    const/4 p1, 0x0

    .line 132
    invoke-virtual {p0, p1}, Ljava/nio/IntBuffer;->position(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method public static a(Ljava/nio/ByteBuffer;[B)Ljava/nio/ByteBuffer;
    .locals 2

    if-eqz p0, :cond_1

    .line 112
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    array-length v1, p1

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 115
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_1

    .line 113
    :cond_1
    :goto_0
    array-length p0, p1

    mul-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ldef/aug;->jx(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 117
    :goto_1
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    .line 118
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method public static a(Ljava/nio/FloatBuffer;[F)Ljava/nio/FloatBuffer;
    .locals 2

    if-eqz p0, :cond_1

    .line 49
    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->capacity()I

    move-result v0

    array-length v1, p1

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 52
    :cond_0
    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_1

    .line 50
    :cond_1
    :goto_0
    array-length p0, p1

    mul-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ldef/aug;->jv(I)Ljava/nio/FloatBuffer;

    move-result-object p0

    .line 54
    :goto_1
    invoke-virtual {p0, p1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    const/4 p1, 0x0

    .line 55
    invoke-virtual {p0, p1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method public static a(Ljava/nio/ShortBuffer;[S)Ljava/nio/ShortBuffer;
    .locals 2

    if-eqz p0, :cond_1

    .line 84
    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->capacity()I

    move-result v0

    array-length v1, p1

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 87
    :cond_0
    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_1

    .line 85
    :cond_1
    :goto_0
    array-length p0, p1

    mul-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ldef/aug;->jw(I)Ljava/nio/ShortBuffer;

    move-result-object p0

    .line 90
    :goto_1
    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->clear()Ljava/nio/Buffer;

    .line 91
    invoke-virtual {p0, p1}, Ljava/nio/ShortBuffer;->put([S)Ljava/nio/ShortBuffer;

    const/4 p1, 0x0

    .line 92
    invoke-virtual {p0, p1}, Ljava/nio/ShortBuffer;->position(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method public static jv(I)Ljava/nio/FloatBuffer;
    .locals 1

    mul-int/lit8 p0, p0, 0x4

    .line 32
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 33
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 34
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static jw(I)Ljava/nio/ShortBuffer;
    .locals 1

    mul-int/lit8 p0, p0, 0x4

    .line 67
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 68
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 69
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static jx(I)Ljava/nio/ByteBuffer;
    .locals 1

    mul-int/lit8 p0, p0, 0x4

    .line 105
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 106
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public static jy(I)Ljava/nio/IntBuffer;
    .locals 1

    mul-int/lit8 p0, p0, 0x4

    .line 138
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 139
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 140
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object p0

    return-object p0
.end method
