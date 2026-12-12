.class public Lcom/mimikko/mimikkoui/compressor/compression/f;
.super Ljava/lang/Object;
.source "TextureRenderer.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x10
.end annotation


# static fields
.field private static final bSW:I = 0x4

.field private static final bSX:I = 0x14

.field private static final bSY:I = 0x0

.field private static final bSZ:I = 0x3

.field private static final bTa:[F

.field private static final bTc:Ljava/lang/String; = "uniform mat4 uMVPMatrix;\nuniform mat4 uSTMatrix;\nattribute vec4 aPosition;\nattribute vec4 aTextureCoord;\nvarying vec2 vTextureCoord;\nvoid main() {\n  gl_Position = uMVPMatrix * aPosition;\n  vTextureCoord = (uSTMatrix * aTextureCoord).xy;\n}\n"

.field private static final bTd:Ljava/lang/String; = "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nvarying vec2 vTextureCoord;\nuniform samplerExternalOES sTexture;\nvoid main() {\n  gl_FragColor = texture2D(sTexture, vTextureCoord);\n}\n"


# instance fields
.field private bTb:Ljava/nio/FloatBuffer;

.field private bTe:[F

.field private bTf:[F

.field private bTg:I

.field private bTh:I

.field private bTi:I

.field private bTj:I

.field private bTk:I

.field private bTl:I

.field private bTm:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x14

    .line 36
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTa:[F

    return-void

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        0x0
        0x3f800000    # 1.0f
        0x0
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(I)V
    .locals 2

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    .line 64
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTe:[F

    .line 65
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTf:[F

    const/16 v0, -0x3039

    .line 67
    iput v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTh:I

    const/4 v0, 0x0

    .line 72
    iput v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTm:I

    .line 75
    iput p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTm:I

    .line 76
    sget-object p1, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTa:[F

    array-length p1, p1

    mul-int/lit8 p1, p1, 0x4

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTb:Ljava/nio/FloatBuffer;

    .line 77
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTb:Ljava/nio/FloatBuffer;

    sget-object v1, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTa:[F

    invoke-virtual {p1, v1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 78
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTf:[F

    invoke-static {p1, v0}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    return-void
.end method

.method private V(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    const v0, 0x8b31

    .line 180
    invoke-direct {p0, v0, p1}, Lcom/mimikko/mimikkoui/compressor/compression/f;->t(ILjava/lang/String;)I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const v1, 0x8b30

    .line 184
    invoke-direct {p0, v1, p2}, Lcom/mimikko/mimikkoui/compressor/compression/f;->t(ILjava/lang/String;)I

    move-result p2

    if-nez p2, :cond_1

    return v0

    .line 188
    :cond_1
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v1

    const-string v2, "glCreateProgram"

    .line 189
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    if-nez v1, :cond_2

    return v0

    .line 193
    :cond_2
    invoke-static {v1, p1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    const-string p1, "glAttachShader"

    .line 194
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 195
    invoke-static {v1, p2}, Landroid/opengl/GLES20;->glAttachShader(II)V

    const-string p1, "glAttachShader"

    .line 196
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 197
    invoke-static {v1}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    const/4 p1, 0x1

    .line 198
    new-array p2, p1, [I

    const v2, 0x8b82

    .line 199
    invoke-static {v1, v2, p2, v0}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 200
    aget p2, p2, v0

    if-eq p2, p1, :cond_3

    .line 201
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    goto :goto_0

    :cond_3
    move v0, v1

    :goto_0
    return v0
.end method

.method private t(ILjava/lang/String;)I
    .locals 3

    .line 166
    invoke-static {p1}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result v0

    .line 167
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "glCreateShader type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 168
    invoke-static {v0, p2}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 169
    invoke-static {v0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    const/4 p1, 0x1

    .line 170
    new-array p1, p1, [I

    const/4 p2, 0x0

    const v1, 0x8b81

    .line 171
    invoke-static {v0, v1, p1, p2}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 172
    aget p1, p1, p2

    if-nez p1, :cond_0

    .line 173
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    goto :goto_0

    :cond_0
    move p2, v0

    :goto_0
    return p2
.end method


# virtual methods
.method public a(Landroid/graphics/SurfaceTexture;Z)V
    .locals 8

    const-string v0, "onDrawFrame start"

    .line 86
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 87
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTf:[F

    invoke-virtual {p1, v0}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    const/4 p1, 0x5

    if-eqz p2, :cond_0

    .line 90
    iget-object p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTf:[F

    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTf:[F

    aget v0, v0, p1

    neg-float v0, v0

    aput v0, p2, p1

    .line 91
    iget-object p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTf:[F

    const/high16 v0, 0x3f800000    # 1.0f

    iget-object v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTf:[F

    const/16 v2, 0xd

    aget v1, v1, v2

    sub-float/2addr v0, v1

    aput v0, p2, v2

    .line 94
    :cond_0
    iget p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTg:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const-string p2, "glUseProgram"

    .line 95
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    const p2, 0x84c0

    .line 96
    invoke-static {p2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const p2, 0x8d65

    .line 97
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTh:I

    invoke-static {p2, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 98
    iget-object p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTb:Ljava/nio/FloatBuffer;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 99
    iget v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTk:I

    const/4 v2, 0x3

    const/16 v3, 0x1406

    const/4 v4, 0x0

    const/16 v5, 0x14

    iget-object v6, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTb:Ljava/nio/FloatBuffer;

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    const-string p2, "glVertexAttribPointer maPosition"

    .line 100
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 101
    iget p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTk:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    const-string p2, "glEnableVertexAttribArray maPositionHandle"

    .line 102
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 103
    iget-object p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTb:Ljava/nio/FloatBuffer;

    const/4 v1, 0x3

    invoke-virtual {p2, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 104
    iget v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTl:I

    const/4 v3, 0x2

    const/16 v4, 0x1406

    const/4 v5, 0x0

    const/16 v6, 0x14

    iget-object v7, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTb:Ljava/nio/FloatBuffer;

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    const-string p2, "glVertexAttribPointer maTextureHandle"

    .line 105
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 106
    iget p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTl:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    const-string p2, "glEnableVertexAttribArray maTextureHandle"

    .line 107
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 108
    iget p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTj:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTf:[F

    const/4 v2, 0x1

    invoke-static {p2, v2, v0, v1, v0}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 109
    iget p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTi:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTe:[F

    invoke-static {p2, v2, v0, v1, v0}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    const/4 p2, 0x4

    .line 110
    invoke-static {p1, v0, p2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    const-string p1, "glDrawArrays"

    .line 111
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 112
    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V

    return-void
.end method

.method public aag()I
    .locals 1

    .line 82
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTh:I

    return v0
.end method

.method public aah()V
    .locals 7

    const-string v0, "uniform mat4 uMVPMatrix;\nuniform mat4 uSTMatrix;\nattribute vec4 aPosition;\nattribute vec4 aTextureCoord;\nvarying vec2 vTextureCoord;\nvoid main() {\n  gl_Position = uMVPMatrix * aPosition;\n  vTextureCoord = (uSTMatrix * aTextureCoord).xy;\n}\n"

    const-string v1, "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nvarying vec2 vTextureCoord;\nuniform samplerExternalOES sTexture;\nvoid main() {\n  gl_FragColor = texture2D(sTexture, vTextureCoord);\n}\n"

    .line 116
    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/compressor/compression/f;->V(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTg:I

    .line 117
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTg:I

    if-eqz v0, :cond_5

    .line 120
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTg:I

    const-string v1, "aPosition"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTk:I

    const-string v0, "glGetAttribLocation aPosition"

    .line 121
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 122
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTk:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_4

    .line 125
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTg:I

    const-string v2, "aTextureCoord"

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTl:I

    const-string v0, "glGetAttribLocation aTextureCoord"

    .line 126
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 127
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTl:I

    if-eq v0, v1, :cond_3

    .line 130
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTg:I

    const-string v2, "uMVPMatrix"

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTi:I

    const-string v0, "glGetUniformLocation uMVPMatrix"

    .line 131
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 132
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTi:I

    if-eq v0, v1, :cond_2

    .line 135
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTg:I

    const-string v2, "uSTMatrix"

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTj:I

    const-string v0, "glGetUniformLocation uSTMatrix"

    .line 136
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 137
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTj:I

    if-eq v0, v1, :cond_1

    const/4 v0, 0x1

    .line 140
    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 141
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 142
    aget v0, v1, v2

    iput v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTh:I

    .line 143
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTh:I

    const v1, 0x8d65

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const-string v0, "glBindTexture mTextureID"

    .line 144
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    const/16 v0, 0x2801

    const/high16 v3, 0x46180000    # 9728.0f

    .line 145
    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v0, 0x2800

    const v3, 0x46180400    # 9729.0f

    .line 146
    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v0, 0x2802

    const v3, 0x812f

    .line 147
    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2803

    .line 148
    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const-string v0, "glTexParameter"

    .line 149
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/compressor/compression/f;->fj(Ljava/lang/String;)V

    .line 151
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTe:[F

    invoke-static {v0, v2}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 152
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTm:I

    if-eqz v0, :cond_0

    .line 153
    iget-object v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTe:[F

    const/4 v2, 0x0

    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTm:I

    int-to-float v3, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static/range {v1 .. v6}, Landroid/opengl/Matrix;->rotateM([FIFFFF)V

    :cond_0
    return-void

    .line 138
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Could not get attrib location for uSTMatrix"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 133
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Could not get attrib location for uMVPMatrix"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 128
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Could not get attrib location for aTextureCoord"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 123
    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Could not get attrib location for aPosition"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 118
    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "failed creating program"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public fi(Ljava/lang/String;)V
    .locals 1

    .line 158
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTg:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    const-string v0, "uniform mat4 uMVPMatrix;\nuniform mat4 uSTMatrix;\nattribute vec4 aPosition;\nattribute vec4 aTextureCoord;\nvarying vec2 vTextureCoord;\nvoid main() {\n  gl_Position = uMVPMatrix * aPosition;\n  vTextureCoord = (uSTMatrix * aTextureCoord).xy;\n}\n"

    .line 159
    invoke-direct {p0, v0, p1}, Lcom/mimikko/mimikkoui/compressor/compression/f;->V(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTg:I

    .line 160
    iget p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/f;->bTg:I

    if-eqz p1, :cond_0

    return-void

    .line 161
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "failed creating program"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public fj(Ljava/lang/String;)V
    .locals 3

    .line 209
    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 210
    :cond_0
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": glError "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
