.class public final enum Lio/requery/TransactionIsolation;
.super Ljava/lang/Enum;
.source "TransactionIsolation.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/TransactionIsolation;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum NONE:Lio/requery/TransactionIsolation;

.field public static final enum READ_COMMITTED:Lio/requery/TransactionIsolation;

.field public static final enum READ_UNCOMMITTED:Lio/requery/TransactionIsolation;

.field public static final enum REPEATABLE_READ:Lio/requery/TransactionIsolation;

.field public static final enum SERIALIZABLE:Lio/requery/TransactionIsolation;

.field private static final synthetic dCV:[Lio/requery/TransactionIsolation;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 27
    new-instance v0, Lio/requery/TransactionIsolation;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/TransactionIsolation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/TransactionIsolation;->NONE:Lio/requery/TransactionIsolation;

    .line 31
    new-instance v0, Lio/requery/TransactionIsolation;

    const-string v1, "READ_UNCOMMITTED"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/TransactionIsolation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/TransactionIsolation;->READ_UNCOMMITTED:Lio/requery/TransactionIsolation;

    .line 35
    new-instance v0, Lio/requery/TransactionIsolation;

    const-string v1, "READ_COMMITTED"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/TransactionIsolation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/TransactionIsolation;->READ_COMMITTED:Lio/requery/TransactionIsolation;

    .line 39
    new-instance v0, Lio/requery/TransactionIsolation;

    const-string v1, "REPEATABLE_READ"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lio/requery/TransactionIsolation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/TransactionIsolation;->REPEATABLE_READ:Lio/requery/TransactionIsolation;

    .line 43
    new-instance v0, Lio/requery/TransactionIsolation;

    const-string v1, "SERIALIZABLE"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lio/requery/TransactionIsolation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/TransactionIsolation;->SERIALIZABLE:Lio/requery/TransactionIsolation;

    const/4 v0, 0x5

    .line 23
    new-array v0, v0, [Lio/requery/TransactionIsolation;

    sget-object v1, Lio/requery/TransactionIsolation;->NONE:Lio/requery/TransactionIsolation;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/TransactionIsolation;->READ_UNCOMMITTED:Lio/requery/TransactionIsolation;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/TransactionIsolation;->READ_COMMITTED:Lio/requery/TransactionIsolation;

    aput-object v1, v0, v4

    sget-object v1, Lio/requery/TransactionIsolation;->REPEATABLE_READ:Lio/requery/TransactionIsolation;

    aput-object v1, v0, v5

    sget-object v1, Lio/requery/TransactionIsolation;->SERIALIZABLE:Lio/requery/TransactionIsolation;

    aput-object v1, v0, v6

    sput-object v0, Lio/requery/TransactionIsolation;->dCV:[Lio/requery/TransactionIsolation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/requery/TransactionIsolation;
    .locals 1

    .line 23
    const-class v0, Lio/requery/TransactionIsolation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/TransactionIsolation;

    return-object p0
.end method

.method public static values()[Lio/requery/TransactionIsolation;
    .locals 1

    .line 23
    sget-object v0, Lio/requery/TransactionIsolation;->dCV:[Lio/requery/TransactionIsolation;

    invoke-virtual {v0}, [Lio/requery/TransactionIsolation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/TransactionIsolation;

    return-object v0
.end method
