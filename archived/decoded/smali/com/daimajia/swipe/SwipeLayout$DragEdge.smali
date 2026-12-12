.class public final enum Lcom/daimajia/swipe/SwipeLayout$DragEdge;
.super Ljava/lang/Enum;
.source "SwipeLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/daimajia/swipe/SwipeLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DragEdge"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/daimajia/swipe/SwipeLayout$DragEdge;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum Bottom:Lcom/daimajia/swipe/SwipeLayout$DragEdge;

.field public static final enum Left:Lcom/daimajia/swipe/SwipeLayout$DragEdge;

.field public static final enum Right:Lcom/daimajia/swipe/SwipeLayout$DragEdge;

.field public static final enum Top:Lcom/daimajia/swipe/SwipeLayout$DragEdge;

.field private static final synthetic aPx:[Lcom/daimajia/swipe/SwipeLayout$DragEdge;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 63
    new-instance v0, Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    const-string v1, "Left"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/daimajia/swipe/SwipeLayout$DragEdge;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/daimajia/swipe/SwipeLayout$DragEdge;->Left:Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    .line 64
    new-instance v0, Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    const-string v1, "Top"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/daimajia/swipe/SwipeLayout$DragEdge;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/daimajia/swipe/SwipeLayout$DragEdge;->Top:Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    .line 65
    new-instance v0, Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    const-string v1, "Right"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/daimajia/swipe/SwipeLayout$DragEdge;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/daimajia/swipe/SwipeLayout$DragEdge;->Right:Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    .line 66
    new-instance v0, Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    const-string v1, "Bottom"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/daimajia/swipe/SwipeLayout$DragEdge;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/daimajia/swipe/SwipeLayout$DragEdge;->Bottom:Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    const/4 v0, 0x4

    .line 62
    new-array v0, v0, [Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    sget-object v1, Lcom/daimajia/swipe/SwipeLayout$DragEdge;->Left:Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    aput-object v1, v0, v2

    sget-object v1, Lcom/daimajia/swipe/SwipeLayout$DragEdge;->Top:Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    aput-object v1, v0, v3

    sget-object v1, Lcom/daimajia/swipe/SwipeLayout$DragEdge;->Right:Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    aput-object v1, v0, v4

    sget-object v1, Lcom/daimajia/swipe/SwipeLayout$DragEdge;->Bottom:Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    aput-object v1, v0, v5

    sput-object v0, Lcom/daimajia/swipe/SwipeLayout$DragEdge;->aPx:[Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 62
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/daimajia/swipe/SwipeLayout$DragEdge;
    .locals 1

    .line 62
    const-class v0, Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    return-object p0
.end method

.method public static values()[Lcom/daimajia/swipe/SwipeLayout$DragEdge;
    .locals 1

    .line 62
    sget-object v0, Lcom/daimajia/swipe/SwipeLayout$DragEdge;->aPx:[Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    invoke-virtual {v0}, [Lcom/daimajia/swipe/SwipeLayout$DragEdge;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/daimajia/swipe/SwipeLayout$DragEdge;

    return-object v0
.end method
