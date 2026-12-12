.class public final enum Lcom/android/launcher3/popup/PopupPopulator$Item;
.super Ljava/lang/Enum;
.source "PopupPopulator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/popup/PopupPopulator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Item"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/launcher3/popup/PopupPopulator$Item;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum NOTIFICATION:Lcom/android/launcher3/popup/PopupPopulator$Item;

.field public static final enum SHORTCUT:Lcom/android/launcher3/popup/PopupPopulator$Item;

.field public static final enum SYSTEM_SHORTCUT:Lcom/android/launcher3/popup/PopupPopulator$Item;

.field public static final enum SYSTEM_SHORTCUT_ICON:Lcom/android/launcher3/popup/PopupPopulator$Item;

.field private static final synthetic aij:[Lcom/android/launcher3/popup/PopupPopulator$Item;


# instance fields
.field public final isShortcut:Z

.field public final layoutId:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 62
    new-instance v0, Lcom/android/launcher3/popup/PopupPopulator$Item;

    const-string v1, "SHORTCUT"

    sget v2, Lcom/android/launcher3/ba$m;->deep_shortcut:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct {v0, v1, v3, v2, v4}, Lcom/android/launcher3/popup/PopupPopulator$Item;-><init>(Ljava/lang/String;IIZ)V

    sput-object v0, Lcom/android/launcher3/popup/PopupPopulator$Item;->SHORTCUT:Lcom/android/launcher3/popup/PopupPopulator$Item;

    .line 63
    new-instance v0, Lcom/android/launcher3/popup/PopupPopulator$Item;

    const-string v1, "NOTIFICATION"

    sget v2, Lcom/android/launcher3/ba$m;->notification:I

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/android/launcher3/popup/PopupPopulator$Item;-><init>(Ljava/lang/String;IIZ)V

    sput-object v0, Lcom/android/launcher3/popup/PopupPopulator$Item;->NOTIFICATION:Lcom/android/launcher3/popup/PopupPopulator$Item;

    .line 64
    new-instance v0, Lcom/android/launcher3/popup/PopupPopulator$Item;

    const-string v1, "SYSTEM_SHORTCUT"

    sget v2, Lcom/android/launcher3/ba$m;->system_shortcut:I

    const/4 v5, 0x2

    invoke-direct {v0, v1, v5, v2, v4}, Lcom/android/launcher3/popup/PopupPopulator$Item;-><init>(Ljava/lang/String;IIZ)V

    sput-object v0, Lcom/android/launcher3/popup/PopupPopulator$Item;->SYSTEM_SHORTCUT:Lcom/android/launcher3/popup/PopupPopulator$Item;

    .line 65
    new-instance v0, Lcom/android/launcher3/popup/PopupPopulator$Item;

    const-string v1, "SYSTEM_SHORTCUT_ICON"

    sget v2, Lcom/android/launcher3/ba$m;->system_shortcut_icon_only:I

    const/4 v6, 0x3

    invoke-direct {v0, v1, v6, v2, v4}, Lcom/android/launcher3/popup/PopupPopulator$Item;-><init>(Ljava/lang/String;IIZ)V

    sput-object v0, Lcom/android/launcher3/popup/PopupPopulator$Item;->SYSTEM_SHORTCUT_ICON:Lcom/android/launcher3/popup/PopupPopulator$Item;

    const/4 v0, 0x4

    .line 61
    new-array v0, v0, [Lcom/android/launcher3/popup/PopupPopulator$Item;

    sget-object v1, Lcom/android/launcher3/popup/PopupPopulator$Item;->SHORTCUT:Lcom/android/launcher3/popup/PopupPopulator$Item;

    aput-object v1, v0, v3

    sget-object v1, Lcom/android/launcher3/popup/PopupPopulator$Item;->NOTIFICATION:Lcom/android/launcher3/popup/PopupPopulator$Item;

    aput-object v1, v0, v4

    sget-object v1, Lcom/android/launcher3/popup/PopupPopulator$Item;->SYSTEM_SHORTCUT:Lcom/android/launcher3/popup/PopupPopulator$Item;

    aput-object v1, v0, v5

    sget-object v1, Lcom/android/launcher3/popup/PopupPopulator$Item;->SYSTEM_SHORTCUT_ICON:Lcom/android/launcher3/popup/PopupPopulator$Item;

    aput-object v1, v0, v6

    sput-object v0, Lcom/android/launcher3/popup/PopupPopulator$Item;->aij:[Lcom/android/launcher3/popup/PopupPopulator$Item;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)V"
        }
    .end annotation

    .line 70
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 71
    iput p3, p0, Lcom/android/launcher3/popup/PopupPopulator$Item;->layoutId:I

    .line 72
    iput-boolean p4, p0, Lcom/android/launcher3/popup/PopupPopulator$Item;->isShortcut:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/launcher3/popup/PopupPopulator$Item;
    .locals 1

    .line 61
    const-class v0, Lcom/android/launcher3/popup/PopupPopulator$Item;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/popup/PopupPopulator$Item;

    return-object p0
.end method

.method public static values()[Lcom/android/launcher3/popup/PopupPopulator$Item;
    .locals 1

    .line 61
    sget-object v0, Lcom/android/launcher3/popup/PopupPopulator$Item;->aij:[Lcom/android/launcher3/popup/PopupPopulator$Item;

    invoke-virtual {v0}, [Lcom/android/launcher3/popup/PopupPopulator$Item;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/launcher3/popup/PopupPopulator$Item;

    return-object v0
.end method
