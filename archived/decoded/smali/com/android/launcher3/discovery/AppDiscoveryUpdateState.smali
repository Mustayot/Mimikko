.class public final enum Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;
.super Ljava/lang/Enum;
.source "AppDiscoveryUpdateState.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum END:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

.field public static final enum START:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

.field public static final enum UPDATE:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

.field private static final synthetic Uh:[Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 20
    new-instance v0, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    const-string v1, "START"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;->START:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    new-instance v0, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    const-string v1, "UPDATE"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;->UPDATE:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    new-instance v0, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    const-string v1, "END"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;->END:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    const/4 v0, 0x3

    .line 19
    new-array v0, v0, [Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    sget-object v1, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;->START:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    aput-object v1, v0, v2

    sget-object v1, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;->UPDATE:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    aput-object v1, v0, v3

    sget-object v1, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;->END:Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    aput-object v1, v0, v4

    sput-object v0, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;->Uh:[Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;
    .locals 1

    .line 19
    const-class v0, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    return-object p0
.end method

.method public static values()[Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;
    .locals 1

    .line 19
    sget-object v0, Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;->Uh:[Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    invoke-virtual {v0}, [Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/launcher3/discovery/AppDiscoveryUpdateState;

    return-object v0
.end method
