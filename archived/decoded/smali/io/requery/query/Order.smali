.class public final enum Lio/requery/query/Order;
.super Ljava/lang/Enum;
.source "Order.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/query/Order;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ASC:Lio/requery/query/Order;

.field public static final enum DESC:Lio/requery/query/Order;

.field private static final synthetic dGg:[Lio/requery/query/Order;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 20
    new-instance v0, Lio/requery/query/Order;

    const-string v1, "ASC"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/query/Order;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Order;->ASC:Lio/requery/query/Order;

    .line 21
    new-instance v0, Lio/requery/query/Order;

    const-string v1, "DESC"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/query/Order;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Order;->DESC:Lio/requery/query/Order;

    const/4 v0, 0x2

    .line 19
    new-array v0, v0, [Lio/requery/query/Order;

    sget-object v1, Lio/requery/query/Order;->ASC:Lio/requery/query/Order;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/query/Order;->DESC:Lio/requery/query/Order;

    aput-object v1, v0, v3

    sput-object v0, Lio/requery/query/Order;->dGg:[Lio/requery/query/Order;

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

.method public static valueOf(Ljava/lang/String;)Lio/requery/query/Order;
    .locals 1

    .line 19
    const-class v0, Lio/requery/query/Order;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/query/Order;

    return-object p0
.end method

.method public static values()[Lio/requery/query/Order;
    .locals 1

    .line 19
    sget-object v0, Lio/requery/query/Order;->dGg:[Lio/requery/query/Order;

    invoke-virtual {v0}, [Lio/requery/query/Order;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/query/Order;

    return-object v0
.end method
