.class Ljp/live2d/physics/PhysicsHair$e;
.super Ljp/live2d/physics/PhysicsHair$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/live2d/physics/PhysicsHair;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "e"
.end annotation


# static fields
.field private static synthetic dMT:[I


# instance fields
.field dMU:Ljp/live2d/physics/PhysicsHair$Target;


# direct methods
.method constructor <init>(Ljp/live2d/physics/PhysicsHair$Target;Ljava/lang/String;FF)V
    .locals 0

    invoke-direct {p0, p2, p3, p4}, Ljp/live2d/physics/PhysicsHair$b;-><init>(Ljava/lang/String;FF)V

    iput-object p1, p0, Ljp/live2d/physics/PhysicsHair$e;->dMU:Ljp/live2d/physics/PhysicsHair$Target;

    return-void
.end method

.method static synthetic aLW()[I
    .locals 3

    sget-object v0, Ljp/live2d/physics/PhysicsHair$e;->dMT:[I

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-static {}, Ljp/live2d/physics/PhysicsHair$Target;->values()[Ljp/live2d/physics/PhysicsHair$Target;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Ljp/live2d/physics/PhysicsHair$Target;->TARGET_FROM_ANGLE:Ljp/live2d/physics/PhysicsHair$Target;

    invoke-virtual {v1}, Ljp/live2d/physics/PhysicsHair$Target;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v1, Ljp/live2d/physics/PhysicsHair$Target;->TARGET_FROM_ANGLE_V:Ljp/live2d/physics/PhysicsHair$Target;

    invoke-virtual {v1}, Ljp/live2d/physics/PhysicsHair$Target;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    sput-object v0, Ljp/live2d/physics/PhysicsHair$e;->dMT:[I

    return-object v0
.end method


# virtual methods
.method a(Ljp/live2d/ALive2DModel;Ljp/live2d/physics/PhysicsHair;)V
    .locals 2

    invoke-static {}, Ljp/live2d/physics/PhysicsHair$e;->aLW()[I

    move-result-object v0

    iget-object v1, p0, Ljp/live2d/physics/PhysicsHair$e;->dMU:Ljp/live2d/physics/PhysicsHair$Target;

    invoke-virtual {v1}, Ljp/live2d/physics/PhysicsHair$Target;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair$e;->a:Ljava/lang/String;

    iget v1, p0, Ljp/live2d/physics/PhysicsHair$e;->b:F

    invoke-virtual {p2}, Ljp/live2d/physics/PhysicsHair;->Wi()F

    move-result p2

    :goto_0
    mul-float v1, v1, p2

    iget p2, p0, Ljp/live2d/physics/PhysicsHair$e;->c:F

    invoke-virtual {p1, v0, v1, p2}, Ljp/live2d/ALive2DModel;->c(Ljava/lang/String;FF)V

    goto :goto_1

    :cond_0
    iget-object v0, p0, Ljp/live2d/physics/PhysicsHair$e;->a:Ljava/lang/String;

    iget v1, p0, Ljp/live2d/physics/PhysicsHair$e;->b:F

    invoke-virtual {p2}, Ljp/live2d/physics/PhysicsHair;->e()F

    move-result p2

    goto :goto_0

    :goto_1
    return-void
.end method
