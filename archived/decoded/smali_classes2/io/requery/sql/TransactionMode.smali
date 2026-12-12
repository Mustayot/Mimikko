.class public final enum Lio/requery/sql/TransactionMode;
.super Ljava/lang/Enum;
.source "TransactionMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/sql/TransactionMode;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AUTO:Lio/requery/sql/TransactionMode;

.field public static final enum MANAGED:Lio/requery/sql/TransactionMode;

.field public static final enum NONE:Lio/requery/sql/TransactionMode;

.field private static final synthetic dKf:[Lio/requery/sql/TransactionMode;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 29
    new-instance v0, Lio/requery/sql/TransactionMode;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/sql/TransactionMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/sql/TransactionMode;->NONE:Lio/requery/sql/TransactionMode;

    .line 37
    new-instance v0, Lio/requery/sql/TransactionMode;

    const-string v1, "MANAGED"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/sql/TransactionMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/sql/TransactionMode;->MANAGED:Lio/requery/sql/TransactionMode;

    .line 43
    new-instance v0, Lio/requery/sql/TransactionMode;

    const-string v1, "AUTO"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/sql/TransactionMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/sql/TransactionMode;->AUTO:Lio/requery/sql/TransactionMode;

    const/4 v0, 0x3

    .line 24
    new-array v0, v0, [Lio/requery/sql/TransactionMode;

    sget-object v1, Lio/requery/sql/TransactionMode;->NONE:Lio/requery/sql/TransactionMode;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/sql/TransactionMode;->MANAGED:Lio/requery/sql/TransactionMode;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/sql/TransactionMode;->AUTO:Lio/requery/sql/TransactionMode;

    aput-object v1, v0, v4

    sput-object v0, Lio/requery/sql/TransactionMode;->dKf:[Lio/requery/sql/TransactionMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/requery/sql/TransactionMode;
    .locals 1

    .line 24
    const-class v0, Lio/requery/sql/TransactionMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/sql/TransactionMode;

    return-object p0
.end method

.method public static values()[Lio/requery/sql/TransactionMode;
    .locals 1

    .line 24
    sget-object v0, Lio/requery/sql/TransactionMode;->dKf:[Lio/requery/sql/TransactionMode;

    invoke-virtual {v0}, [Lio/requery/sql/TransactionMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/sql/TransactionMode;

    return-object v0
.end method
