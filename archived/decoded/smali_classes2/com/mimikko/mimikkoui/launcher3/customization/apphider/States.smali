.class public final enum Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;
.super Ljava/lang/Enum;
.source "States.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum New:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

.field public static final enum NewConfirm:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

.field public static final enum Normal:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

.field public static final enum Reset:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

.field public static final enum SwitchPatternMode:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

.field private static final synthetic cnL:[Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 4
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    const-string v1, "New"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->New:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    .line 5
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    const-string v1, "Reset"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Reset:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    .line 6
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    const-string v1, "Normal"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Normal:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    .line 7
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    const-string v1, "NewConfirm"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->NewConfirm:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    .line 8
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    const-string v1, "SwitchPatternMode"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->SwitchPatternMode:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    const/4 v0, 0x5

    .line 3
    new-array v0, v0, [Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->New:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Reset:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->Normal:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->NewConfirm:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->SwitchPatternMode:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    aput-object v1, v0, v6

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->cnL:[Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;
    .locals 1

    .line 3
    const-class v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;
    .locals 1

    .line 3
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->cnL:[Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    invoke-virtual {v0}, [Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/mimikkoui/launcher3/customization/apphider/States;

    return-object v0
.end method
