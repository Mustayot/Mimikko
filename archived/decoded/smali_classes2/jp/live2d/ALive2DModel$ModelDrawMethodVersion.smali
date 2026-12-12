.class public final enum Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/live2d/ALive2DModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ModelDrawMethodVersion"
.end annotation


# static fields
.field public static final enum DRAW_2_0:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

.field public static final enum DRAW_2_1:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

.field public static final enum NOT_SPECIFIED:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

.field private static final synthetic dLq:[Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    const-string v1, "NOT_SPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;->NOT_SPECIFIED:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    new-instance v0, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    const-string v1, "DRAW_2_0"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;->DRAW_2_0:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    new-instance v0, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    const-string v1, "DRAW_2_1"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;->DRAW_2_1:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    const/4 v0, 0x3

    new-array v0, v0, [Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    sget-object v1, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;->NOT_SPECIFIED:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    aput-object v1, v0, v2

    sget-object v1, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;->DRAW_2_0:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    aput-object v1, v0, v3

    sget-object v1, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;->DRAW_2_1:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    aput-object v1, v0, v4

    sput-object v0, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;->dLq:[Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;
    .locals 1

    const-class v0, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    return-object p0
.end method

.method public static values()[Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;
    .locals 4

    sget-object v0, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;->dLq:[Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    array-length v1, v0

    new-array v2, v1, [Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
