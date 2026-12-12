.class public final enum Lio/requery/sql/TableCreationMode;
.super Ljava/lang/Enum;
.source "TableCreationMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/sql/TableCreationMode;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CREATE:Lio/requery/sql/TableCreationMode;

.field public static final enum CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

.field public static final enum DROP_CREATE:Lio/requery/sql/TableCreationMode;

.field private static final synthetic dKd:[Lio/requery/sql/TableCreationMode;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 27
    new-instance v0, Lio/requery/sql/TableCreationMode;

    const-string v1, "CREATE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/sql/TableCreationMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/sql/TableCreationMode;->CREATE:Lio/requery/sql/TableCreationMode;

    .line 32
    new-instance v0, Lio/requery/sql/TableCreationMode;

    const-string v1, "CREATE_NOT_EXISTS"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/sql/TableCreationMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    .line 37
    new-instance v0, Lio/requery/sql/TableCreationMode;

    const-string v1, "DROP_CREATE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/sql/TableCreationMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/sql/TableCreationMode;->DROP_CREATE:Lio/requery/sql/TableCreationMode;

    const/4 v0, 0x3

    .line 22
    new-array v0, v0, [Lio/requery/sql/TableCreationMode;

    sget-object v1, Lio/requery/sql/TableCreationMode;->CREATE:Lio/requery/sql/TableCreationMode;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/sql/TableCreationMode;->DROP_CREATE:Lio/requery/sql/TableCreationMode;

    aput-object v1, v0, v4

    sput-object v0, Lio/requery/sql/TableCreationMode;->dKd:[Lio/requery/sql/TableCreationMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 22
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/requery/sql/TableCreationMode;
    .locals 1

    .line 22
    const-class v0, Lio/requery/sql/TableCreationMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/sql/TableCreationMode;

    return-object p0
.end method

.method public static values()[Lio/requery/sql/TableCreationMode;
    .locals 1

    .line 22
    sget-object v0, Lio/requery/sql/TableCreationMode;->dKd:[Lio/requery/sql/TableCreationMode;

    invoke-virtual {v0}, [Lio/requery/sql/TableCreationMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/sql/TableCreationMode;

    return-object v0
.end method
