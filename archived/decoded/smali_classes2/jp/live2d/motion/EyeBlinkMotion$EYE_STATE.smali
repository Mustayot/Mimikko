.class final enum Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/live2d/motion/EyeBlinkMotion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "EYE_STATE"
.end annotation


# static fields
.field public static final enum a:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

.field public static final enum b:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

.field public static final enum c:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

.field public static final enum d:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

.field private static final synthetic dMG:[Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

.field public static final enum e:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    const-string v1, "STATE_FIRST"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->a:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    new-instance v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    const-string v1, "STATE_INTERVAL"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->b:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    new-instance v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    const-string v1, "STATE_CLOSING"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->c:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    new-instance v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    const-string v1, "STATE_CLOSED"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->d:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    new-instance v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    const-string v1, "STATE_OPENING"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->e:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    const/4 v0, 0x5

    new-array v0, v0, [Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    sget-object v1, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->a:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    aput-object v1, v0, v2

    sget-object v1, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->b:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    aput-object v1, v0, v3

    sget-object v1, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->c:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    aput-object v1, v0, v4

    sget-object v1, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->d:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    aput-object v1, v0, v5

    sget-object v1, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->e:Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    aput-object v1, v0, v6

    sput-object v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->dMG:[Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;
    .locals 1

    const-class v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    return-object p0
.end method

.method public static values()[Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;
    .locals 4

    sget-object v0, Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;->dMG:[Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    array-length v1, v0

    new-array v2, v1, [Ljp/live2d/motion/EyeBlinkMotion$EYE_STATE;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
