.class public final enum Lio/requery/CascadeAction;
.super Ljava/lang/Enum;
.source "CascadeAction.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/CascadeAction;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DELETE:Lio/requery/CascadeAction;

.field public static final enum NONE:Lio/requery/CascadeAction;

.field public static final enum SAVE:Lio/requery/CascadeAction;

.field private static final synthetic dCR:[Lio/requery/CascadeAction;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 31
    new-instance v0, Lio/requery/CascadeAction;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/CascadeAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/CascadeAction;->NONE:Lio/requery/CascadeAction;

    .line 36
    new-instance v0, Lio/requery/CascadeAction;

    const-string v1, "SAVE"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/CascadeAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/CascadeAction;->SAVE:Lio/requery/CascadeAction;

    .line 41
    new-instance v0, Lio/requery/CascadeAction;

    const-string v1, "DELETE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/CascadeAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/CascadeAction;->DELETE:Lio/requery/CascadeAction;

    const/4 v0, 0x3

    .line 25
    new-array v0, v0, [Lio/requery/CascadeAction;

    sget-object v1, Lio/requery/CascadeAction;->NONE:Lio/requery/CascadeAction;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/CascadeAction;->SAVE:Lio/requery/CascadeAction;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/CascadeAction;->DELETE:Lio/requery/CascadeAction;

    aput-object v1, v0, v4

    sput-object v0, Lio/requery/CascadeAction;->dCR:[Lio/requery/CascadeAction;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/requery/CascadeAction;
    .locals 1

    .line 25
    const-class v0, Lio/requery/CascadeAction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/CascadeAction;

    return-object p0
.end method

.method public static values()[Lio/requery/CascadeAction;
    .locals 1

    .line 25
    sget-object v0, Lio/requery/CascadeAction;->dCR:[Lio/requery/CascadeAction;

    invoke-virtual {v0}, [Lio/requery/CascadeAction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/CascadeAction;

    return-object v0
.end method
