.class Ljp/live2d/physics/PhysicsHair$d;
.super Ljp/live2d/physics/PhysicsHair$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/live2d/physics/PhysicsHair;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "d"
.end annotation


# static fields
.field private static synthetic dMT:[I


# instance fields
.field dMS:Ljp/live2d/physics/PhysicsHair$Src;


# direct methods
.method constructor <init>(Ljp/live2d/physics/PhysicsHair$Src;Ljava/lang/String;FF)V
    .locals 0

    invoke-direct {p0, p2, p3, p4}, Ljp/live2d/physics/PhysicsHair$a;-><init>(Ljava/lang/String;FF)V

    iput-object p1, p0, Ljp/live2d/physics/PhysicsHair$d;->dMS:Ljp/live2d/physics/PhysicsHair$Src;

    return-void
.end method

.method static synthetic aLW()[I
    .locals 3

    sget-object v0, Ljp/live2d/physics/PhysicsHair$d;->dMT:[I

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-static {}, Ljp/live2d/physics/PhysicsHair$Src;->values()[Ljp/live2d/physics/PhysicsHair$Src;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Ljp/live2d/physics/PhysicsHair$Src;->SRC_TO_G_ANGLE:Ljp/live2d/physics/PhysicsHair$Src;

    invoke-virtual {v1}, Ljp/live2d/physics/PhysicsHair$Src;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v1, Ljp/live2d/physics/PhysicsHair$Src;->SRC_TO_X:Ljp/live2d/physics/PhysicsHair$Src;

    invoke-virtual {v1}, Ljp/live2d/physics/PhysicsHair$Src;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v1, Ljp/live2d/physics/PhysicsHair$Src;->SRC_TO_Y:Ljp/live2d/physics/PhysicsHair$Src;

    invoke-virtual {v1}, Ljp/live2d/physics/PhysicsHair$Src;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    sput-object v0, Ljp/live2d/physics/PhysicsHair$d;->dMT:[I

    return-object v0
.end method


# virtual methods
.method a(Ljp/live2d/ALive2DModel;Ljp/live2d/physics/PhysicsHair;)V
    .locals 3

    iget v0, p0, Ljp/live2d/physics/PhysicsHair$d;->b:F

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair$d;->a:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljp/live2d/ALive2DModel;->mG(Ljava/lang/String;)F

    move-result p1

    mul-float v0, v0, p1

    invoke-virtual {p2}, Ljp/live2d/physics/PhysicsHair;->aMc()Ljp/live2d/physics/PhysicsHair$c;

    move-result-object p1

    invoke-static {}, Ljp/live2d/physics/PhysicsHair$d;->aLW()[I

    move-result-object v1

    iget-object v2, p0, Ljp/live2d/physics/PhysicsHair$d;->dMS:Ljp/live2d/physics/PhysicsHair$Src;

    invoke-virtual {v2}, Ljp/live2d/physics/PhysicsHair$Src;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    iget p2, p1, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iget v1, p1, Ljp/live2d/physics/PhysicsHair$c;->b:F

    sub-float/2addr v0, v1

    iget v1, p0, Ljp/live2d/physics/PhysicsHair$d;->c:F

    mul-float v0, v0, v1

    add-float/2addr p2, v0

    iput p2, p1, Ljp/live2d/physics/PhysicsHair$c;->b:F

    goto :goto_0

    :pswitch_0
    invoke-virtual {p2}, Ljp/live2d/physics/PhysicsHair;->aMe()F

    move-result p1

    sub-float/2addr v0, p1

    iget v1, p0, Ljp/live2d/physics/PhysicsHair$d;->c:F

    mul-float v0, v0, v1

    add-float/2addr p1, v0

    invoke-virtual {p2, p1}, Ljp/live2d/physics/PhysicsHair;->a(F)V

    goto :goto_0

    :pswitch_1
    iget p2, p1, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iget v1, p1, Ljp/live2d/physics/PhysicsHair$c;->c:F

    sub-float/2addr v0, v1

    iget v1, p0, Ljp/live2d/physics/PhysicsHair$d;->c:F

    mul-float v0, v0, v1

    add-float/2addr p2, v0

    iput p2, p1, Ljp/live2d/physics/PhysicsHair$c;->c:F

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
