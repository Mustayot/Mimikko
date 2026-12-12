.class public final enum Ljp/live2d/physics/PhysicsHair$Src;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/live2d/physics/PhysicsHair;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Src"
.end annotation


# static fields
.field public static final enum SRC_TO_G_ANGLE:Ljp/live2d/physics/PhysicsHair$Src;

.field public static final enum SRC_TO_X:Ljp/live2d/physics/PhysicsHair$Src;

.field public static final enum SRC_TO_Y:Ljp/live2d/physics/PhysicsHair$Src;

.field private static final synthetic dMQ:[Ljp/live2d/physics/PhysicsHair$Src;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Ljp/live2d/physics/PhysicsHair$Src;

    const-string v1, "SRC_TO_X"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljp/live2d/physics/PhysicsHair$Src;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/live2d/physics/PhysicsHair$Src;->SRC_TO_X:Ljp/live2d/physics/PhysicsHair$Src;

    new-instance v0, Ljp/live2d/physics/PhysicsHair$Src;

    const-string v1, "SRC_TO_Y"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Ljp/live2d/physics/PhysicsHair$Src;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/live2d/physics/PhysicsHair$Src;->SRC_TO_Y:Ljp/live2d/physics/PhysicsHair$Src;

    new-instance v0, Ljp/live2d/physics/PhysicsHair$Src;

    const-string v1, "SRC_TO_G_ANGLE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Ljp/live2d/physics/PhysicsHair$Src;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/live2d/physics/PhysicsHair$Src;->SRC_TO_G_ANGLE:Ljp/live2d/physics/PhysicsHair$Src;

    const/4 v0, 0x3

    new-array v0, v0, [Ljp/live2d/physics/PhysicsHair$Src;

    sget-object v1, Ljp/live2d/physics/PhysicsHair$Src;->SRC_TO_X:Ljp/live2d/physics/PhysicsHair$Src;

    aput-object v1, v0, v2

    sget-object v1, Ljp/live2d/physics/PhysicsHair$Src;->SRC_TO_Y:Ljp/live2d/physics/PhysicsHair$Src;

    aput-object v1, v0, v3

    sget-object v1, Ljp/live2d/physics/PhysicsHair$Src;->SRC_TO_G_ANGLE:Ljp/live2d/physics/PhysicsHair$Src;

    aput-object v1, v0, v4

    sput-object v0, Ljp/live2d/physics/PhysicsHair$Src;->dMQ:[Ljp/live2d/physics/PhysicsHair$Src;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/live2d/physics/PhysicsHair$Src;
    .locals 1

    const-class v0, Ljp/live2d/physics/PhysicsHair$Src;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/live2d/physics/PhysicsHair$Src;

    return-object p0
.end method

.method public static values()[Ljp/live2d/physics/PhysicsHair$Src;
    .locals 4

    sget-object v0, Ljp/live2d/physics/PhysicsHair$Src;->dMQ:[Ljp/live2d/physics/PhysicsHair$Src;

    array-length v1, v0

    new-array v2, v1, [Ljp/live2d/physics/PhysicsHair$Src;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
