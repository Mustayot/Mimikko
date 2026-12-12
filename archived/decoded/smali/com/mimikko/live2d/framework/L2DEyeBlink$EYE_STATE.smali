.class final enum Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;
.super Ljava/lang/Enum;
.source "L2DEyeBlink.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/live2d/framework/L2DEyeBlink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "EYE_STATE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum STATE_CLOSED:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

.field public static final enum STATE_CLOSING:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

.field public static final enum STATE_FIRST:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

.field public static final enum STATE_INTERVAL:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

.field public static final enum STATE_OPENING:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

.field private static final synthetic bNn:[Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 16
    new-instance v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    const-string v1, "STATE_FIRST"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_FIRST:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    .line 17
    new-instance v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    const-string v1, "STATE_INTERVAL"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_INTERVAL:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    .line 18
    new-instance v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    const-string v1, "STATE_CLOSING"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_CLOSING:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    .line 19
    new-instance v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    const-string v1, "STATE_CLOSED"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_CLOSED:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    .line 20
    new-instance v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    const-string v1, "STATE_OPENING"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_OPENING:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    const/4 v0, 0x5

    .line 15
    new-array v0, v0, [Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    sget-object v1, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_FIRST:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_INTERVAL:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_CLOSING:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_CLOSED:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_OPENING:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    aput-object v1, v0, v6

    sput-object v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->bNn:[Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 15
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;
    .locals 1

    .line 15
    const-class v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;
    .locals 1

    .line 15
    sget-object v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->bNn:[Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    invoke-virtual {v0}, [Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    return-object v0
.end method
