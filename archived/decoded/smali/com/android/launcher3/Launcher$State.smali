.class public final enum Lcom/android/launcher3/Launcher$State;
.super Ljava/lang/Enum;
.source "Launcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/Launcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/launcher3/Launcher$State;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum APPS:Lcom/android/launcher3/Launcher$State;

.field public static final enum APPS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

.field private static final synthetic Bw:[Lcom/android/launcher3/Launcher$State;

.field public static final enum HIDDEN:Lcom/android/launcher3/Launcher$State;

.field public static final enum LAUNCHER_MENU:Lcom/android/launcher3/Launcher$State;

.field public static final enum NONE:Lcom/android/launcher3/Launcher$State;

.field public static final enum WIDGETS:Lcom/android/launcher3/Launcher$State;

.field public static final enum WIDGETS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

.field public static final enum WORKSPACE:Lcom/android/launcher3/Launcher$State;

.field public static final enum WORKSPACE_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 232
    new-instance v0, Lcom/android/launcher3/Launcher$State;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/Launcher$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/launcher3/Launcher$State;->NONE:Lcom/android/launcher3/Launcher$State;

    new-instance v0, Lcom/android/launcher3/Launcher$State;

    const-string v1, "WORKSPACE"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/android/launcher3/Launcher$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    new-instance v0, Lcom/android/launcher3/Launcher$State;

    const-string v1, "WORKSPACE_SPRING_LOADED"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/android/launcher3/Launcher$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/launcher3/Launcher$State;->WORKSPACE_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    new-instance v0, Lcom/android/launcher3/Launcher$State;

    const-string v1, "APPS"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/android/launcher3/Launcher$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    new-instance v0, Lcom/android/launcher3/Launcher$State;

    const-string v1, "APPS_SPRING_LOADED"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lcom/android/launcher3/Launcher$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/launcher3/Launcher$State;->APPS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    .line 233
    new-instance v0, Lcom/android/launcher3/Launcher$State;

    const-string v1, "WIDGETS"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lcom/android/launcher3/Launcher$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/launcher3/Launcher$State;->WIDGETS:Lcom/android/launcher3/Launcher$State;

    new-instance v0, Lcom/android/launcher3/Launcher$State;

    const-string v1, "WIDGETS_SPRING_LOADED"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lcom/android/launcher3/Launcher$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/launcher3/Launcher$State;->WIDGETS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    new-instance v0, Lcom/android/launcher3/Launcher$State;

    const-string v1, "LAUNCHER_MENU"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9}, Lcom/android/launcher3/Launcher$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/launcher3/Launcher$State;->LAUNCHER_MENU:Lcom/android/launcher3/Launcher$State;

    new-instance v0, Lcom/android/launcher3/Launcher$State;

    const-string v1, "HIDDEN"

    const/16 v10, 0x8

    invoke-direct {v0, v1, v10}, Lcom/android/launcher3/Launcher$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/launcher3/Launcher$State;->HIDDEN:Lcom/android/launcher3/Launcher$State;

    const/16 v0, 0x9

    .line 231
    new-array v0, v0, [Lcom/android/launcher3/Launcher$State;

    sget-object v1, Lcom/android/launcher3/Launcher$State;->NONE:Lcom/android/launcher3/Launcher$State;

    aput-object v1, v0, v2

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    aput-object v1, v0, v3

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WORKSPACE_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    aput-object v1, v0, v4

    sget-object v1, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    aput-object v1, v0, v5

    sget-object v1, Lcom/android/launcher3/Launcher$State;->APPS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    aput-object v1, v0, v6

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WIDGETS:Lcom/android/launcher3/Launcher$State;

    aput-object v1, v0, v7

    sget-object v1, Lcom/android/launcher3/Launcher$State;->WIDGETS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    aput-object v1, v0, v8

    sget-object v1, Lcom/android/launcher3/Launcher$State;->LAUNCHER_MENU:Lcom/android/launcher3/Launcher$State;

    aput-object v1, v0, v9

    sget-object v1, Lcom/android/launcher3/Launcher$State;->HIDDEN:Lcom/android/launcher3/Launcher$State;

    aput-object v1, v0, v10

    sput-object v0, Lcom/android/launcher3/Launcher$State;->Bw:[Lcom/android/launcher3/Launcher$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 231
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/launcher3/Launcher$State;
    .locals 1

    .line 231
    const-class v0, Lcom/android/launcher3/Launcher$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/Launcher$State;

    return-object p0
.end method

.method public static values()[Lcom/android/launcher3/Launcher$State;
    .locals 1

    .line 231
    sget-object v0, Lcom/android/launcher3/Launcher$State;->Bw:[Lcom/android/launcher3/Launcher$State;

    invoke-virtual {v0}, [Lcom/android/launcher3/Launcher$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/launcher3/Launcher$State;

    return-object v0
.end method
