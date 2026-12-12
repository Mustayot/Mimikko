.class public final enum Ljp/live2d/physics/PhysicsHair$Target;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/live2d/physics/PhysicsHair;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Target"
.end annotation


# static fields
.field public static final enum TARGET_FROM_ANGLE:Ljp/live2d/physics/PhysicsHair$Target;

.field public static final enum TARGET_FROM_ANGLE_V:Ljp/live2d/physics/PhysicsHair$Target;

.field private static final synthetic dMR:[Ljp/live2d/physics/PhysicsHair$Target;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Ljp/live2d/physics/PhysicsHair$Target;

    const-string v1, "TARGET_FROM_ANGLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljp/live2d/physics/PhysicsHair$Target;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/live2d/physics/PhysicsHair$Target;->TARGET_FROM_ANGLE:Ljp/live2d/physics/PhysicsHair$Target;

    new-instance v0, Ljp/live2d/physics/PhysicsHair$Target;

    const-string v1, "TARGET_FROM_ANGLE_V"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Ljp/live2d/physics/PhysicsHair$Target;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/live2d/physics/PhysicsHair$Target;->TARGET_FROM_ANGLE_V:Ljp/live2d/physics/PhysicsHair$Target;

    const/4 v0, 0x2

    new-array v0, v0, [Ljp/live2d/physics/PhysicsHair$Target;

    sget-object v1, Ljp/live2d/physics/PhysicsHair$Target;->TARGET_FROM_ANGLE:Ljp/live2d/physics/PhysicsHair$Target;

    aput-object v1, v0, v2

    sget-object v1, Ljp/live2d/physics/PhysicsHair$Target;->TARGET_FROM_ANGLE_V:Ljp/live2d/physics/PhysicsHair$Target;

    aput-object v1, v0, v3

    sput-object v0, Ljp/live2d/physics/PhysicsHair$Target;->dMR:[Ljp/live2d/physics/PhysicsHair$Target;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/live2d/physics/PhysicsHair$Target;
    .locals 1

    const-class v0, Ljp/live2d/physics/PhysicsHair$Target;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/live2d/physics/PhysicsHair$Target;

    return-object p0
.end method

.method public static values()[Ljp/live2d/physics/PhysicsHair$Target;
    .locals 4

    sget-object v0, Ljp/live2d/physics/PhysicsHair$Target;->dMR:[Ljp/live2d/physics/PhysicsHair$Target;

    array-length v1, v0

    new-array v2, v1, [Ljp/live2d/physics/PhysicsHair$Target;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
