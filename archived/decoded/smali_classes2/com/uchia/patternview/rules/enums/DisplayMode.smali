.class public final enum Lcom/uchia/patternview/rules/enums/DisplayMode;
.super Ljava/lang/Enum;
.source "DisplayMode.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/uchia/patternview/rules/enums/DisplayMode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0005\u0008\u0086\u0001\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005\u00a8\u0006\u0006"
    }
    aMD = {
        "Lcom/uchia/patternview/rules/enums/DisplayMode;",
        "",
        "(Ljava/lang/String;I)V",
        "Correct",
        "Animate",
        "Wrong",
        "patternview_release"
    }
    k = 0x1
.end annotation


# static fields
.field public static final enum Animate:Lcom/uchia/patternview/rules/enums/DisplayMode;

.field public static final enum Correct:Lcom/uchia/patternview/rules/enums/DisplayMode;

.field public static final enum Wrong:Lcom/uchia/patternview/rules/enums/DisplayMode;

.field private static final synthetic dBT:[Lcom/uchia/patternview/rules/enums/DisplayMode;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/uchia/patternview/rules/enums/DisplayMode;

    new-instance v1, Lcom/uchia/patternview/rules/enums/DisplayMode;

    const-string v2, "Correct"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/uchia/patternview/rules/enums/DisplayMode;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/uchia/patternview/rules/enums/DisplayMode;->Correct:Lcom/uchia/patternview/rules/enums/DisplayMode;

    aput-object v1, v0, v3

    new-instance v1, Lcom/uchia/patternview/rules/enums/DisplayMode;

    const-string v2, "Animate"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/uchia/patternview/rules/enums/DisplayMode;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/uchia/patternview/rules/enums/DisplayMode;->Animate:Lcom/uchia/patternview/rules/enums/DisplayMode;

    aput-object v1, v0, v3

    new-instance v1, Lcom/uchia/patternview/rules/enums/DisplayMode;

    const-string v2, "Wrong"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/uchia/patternview/rules/enums/DisplayMode;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/uchia/patternview/rules/enums/DisplayMode;->Wrong:Lcom/uchia/patternview/rules/enums/DisplayMode;

    aput-object v1, v0, v3

    sput-object v0, Lcom/uchia/patternview/rules/enums/DisplayMode;->dBT:[Lcom/uchia/patternview/rules/enums/DisplayMode;

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 6
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/uchia/patternview/rules/enums/DisplayMode;
    .locals 1

    const-class v0, Lcom/uchia/patternview/rules/enums/DisplayMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/uchia/patternview/rules/enums/DisplayMode;

    return-object p0
.end method

.method public static values()[Lcom/uchia/patternview/rules/enums/DisplayMode;
    .locals 1

    sget-object v0, Lcom/uchia/patternview/rules/enums/DisplayMode;->dBT:[Lcom/uchia/patternview/rules/enums/DisplayMode;

    invoke-virtual {v0}, [Lcom/uchia/patternview/rules/enums/DisplayMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/uchia/patternview/rules/enums/DisplayMode;

    return-object v0
.end method
