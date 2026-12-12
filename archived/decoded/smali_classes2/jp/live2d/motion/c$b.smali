.class Ljp/live2d/motion/c$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/live2d/motion/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field b:I

.field dMJ:[F


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    new-array v0, v0, [F

    iput-object v0, p0, Ljp/live2d/motion/c$b;->dMJ:[F

    const/4 v0, 0x0

    iput v0, p0, Ljp/live2d/motion/c$b;->b:I

    return-void
.end method


# virtual methods
.method a()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ljp/live2d/motion/c$b;->b:I

    return-void
.end method

.method a(F)V
    .locals 4

    iget-object v0, p0, Ljp/live2d/motion/c$b;->dMJ:[F

    array-length v0, v0

    iget v1, p0, Ljp/live2d/motion/c$b;->b:I

    if-gt v0, v1, :cond_0

    iget v0, p0, Ljp/live2d/motion/c$b;->b:I

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [F

    iget-object v1, p0, Ljp/live2d/motion/c$b;->dMJ:[F

    iget v2, p0, Ljp/live2d/motion/c$b;->b:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Ljp/live2d/motion/c$b;->dMJ:[F

    :cond_0
    iget-object v0, p0, Ljp/live2d/motion/c$b;->dMJ:[F

    iget v1, p0, Ljp/live2d/motion/c$b;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ljp/live2d/motion/c$b;->b:I

    aput p1, v0, v1

    return-void
.end method

.method b()[F
    .locals 4

    iget v0, p0, Ljp/live2d/motion/c$b;->b:I

    new-array v0, v0, [F

    iget-object v1, p0, Ljp/live2d/motion/c$b;->dMJ:[F

    iget v2, p0, Ljp/live2d/motion/c$b;->b:I

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method
