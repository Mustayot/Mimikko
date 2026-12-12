.class public Ldef/btw;
.super Ljp/live2d/ALive2DModel;


# instance fields
.field dMh:Ldef/bty;


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljp/live2d/ALive2DModel;-><init>()V

    new-instance v0, Ldef/bty;

    invoke-direct {v0}, Ldef/bty;-><init>()V

    iput-object v0, p0, Ldef/btw;->dMh:Ldef/bty;

    return-void
.end method

.method public static F(Ljava/io/InputStream;)Ldef/btw;
    .locals 1

    new-instance v0, Ldef/btw;

    invoke-direct {v0}, Ldef/btw;-><init>()V

    invoke-static {v0, p0}, Ljp/live2d/ALive2DModel;->a(Ljp/live2d/ALive2DModel;Ljava/io/InputStream;)V

    return-object v0
.end method

.method public static ag([B)Ldef/btw;
    .locals 1

    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    new-instance p0, Ldef/btw;

    invoke-direct {p0}, Ldef/btw;-><init>()V

    invoke-static {p0, v0}, Ljp/live2d/ALive2DModel;->a(Ljp/live2d/ALive2DModel;Ljava/io/InputStream;)V

    return-object p0
.end method

.method public static mL(Ljava/lang/String;)Ldef/btw;
    .locals 1

    new-instance v0, Ldef/btw;

    invoke-direct {v0}, Ldef/btw;-><init>()V

    invoke-static {v0, p0}, Ljp/live2d/ALive2DModel;->a(Ljp/live2d/ALive2DModel;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public a(IFFF)V
    .locals 6

    invoke-virtual {p0}, Ldef/btw;->aLl()Ldef/bun;

    move-result-object v0

    const/high16 v5, 0x3f800000    # 1.0f

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Ldef/bun;->a(IFFFF)V

    return-void
.end method

.method public aLg()I
    .locals 1

    iget-object v0, p0, Ldef/btw;->dMh:Ldef/bty;

    invoke-virtual {v0}, Ldef/bty;->aLg()I

    move-result v0

    return v0
.end method

.method public aLh()V
    .locals 1

    iget-object v0, p0, Ldef/btw;->dMh:Ldef/bty;

    invoke-virtual {v0}, Ldef/bty;->a()V

    return-void
.end method

.method public aLi()V
    .locals 2

    iget-object v0, p0, Ldef/btw;->dLo:Ljp/live2d/b;

    iget-object v1, p0, Ldef/btw;->dMh:Ldef/bty;

    invoke-virtual {v0, v1}, Ljp/live2d/b;->a(Ldef/bun;)V

    return-void
.end method

.method public aLl()Ldef/bun;
    .locals 1

    iget-object v0, p0, Ldef/btw;->dMh:Ldef/bty;

    return-object v0
.end method

.method public co(II)V
    .locals 2

    iget-object v0, p0, Ldef/btw;->dMh:Ldef/bty;

    if-nez v0, :cond_0

    const-string v0, "LIVE2D for QT ERROR / setQtWidget() is not called!!"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ldef/bvi;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    iget-object v0, p0, Ldef/btw;->dMh:Ldef/bty;

    invoke-virtual {v0, p1, p2}, Ldef/bty;->a(II)V

    return-void
.end method

.method public d(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 1

    iget-object v0, p0, Ldef/btw;->dMh:Ldef/bty;

    invoke-virtual {v0, p1}, Ldef/bty;->a(Ljavax/microedition/khronos/opengles/GL10;)V

    return-void
.end method

.method public qP(I)V
    .locals 1

    iget-object v0, p0, Ldef/btw;->dMh:Ldef/bty;

    invoke-virtual {v0, p1}, Ldef/bty;->qP(I)V

    return-void
.end method
