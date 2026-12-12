.class Ljp/live2d/physics/PhysicsHair$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/live2d/physics/PhysicsHair;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "c"
.end annotation


# instance fields
.field a:F

.field b:F

.field bEG:F

.field c:F

.field d:F

.field dLQ:F

.field e:F

.field g:F

.field h:F

.field k:F

.field od:F

.field oe:F

.field of:F


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->a:F

    const/4 v0, 0x0

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->d:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->e:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->dLQ:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->g:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->h:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->od:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->bEG:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->k:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->oe:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->of:F

    return-void
.end method


# virtual methods
.method a()V
    .locals 1

    iget v0, p0, Ljp/live2d/physics/PhysicsHair$c;->b:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->bEG:F

    iget v0, p0, Ljp/live2d/physics/PhysicsHair$c;->c:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->k:F

    iget v0, p0, Ljp/live2d/physics/PhysicsHair$c;->d:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->oe:F

    iget v0, p0, Ljp/live2d/physics/PhysicsHair$c;->e:F

    iput v0, p0, Ljp/live2d/physics/PhysicsHair$c;->of:F

    return-void
.end method
