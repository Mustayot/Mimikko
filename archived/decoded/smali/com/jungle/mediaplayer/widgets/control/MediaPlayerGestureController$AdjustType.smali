.class final enum Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;
.super Ljava/lang/Enum;
.source "MediaPlayerGestureController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "AdjustType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum Brightness:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

.field public static final enum FastBackwardOrForward:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

.field public static final enum None:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

.field public static final enum Volume:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

.field private static final synthetic bsp:[Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 52
    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    const-string v1, "None"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->None:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    .line 53
    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    const-string v1, "Volume"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->Volume:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    .line 54
    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    const-string v1, "Brightness"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->Brightness:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    .line 55
    new-instance v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    const-string v1, "FastBackwardOrForward"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->FastBackwardOrForward:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    const/4 v0, 0x4

    .line 51
    new-array v0, v0, [Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    sget-object v1, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->None:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->Volume:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->Brightness:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->FastBackwardOrForward:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    aput-object v1, v0, v5

    sput-object v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->bsp:[Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 51
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;
    .locals 1

    .line 51
    const-class v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    return-object p0
.end method

.method public static values()[Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;
    .locals 1

    .line 51
    sget-object v0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->bsp:[Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    invoke-virtual {v0}, [Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    return-object v0
.end method
