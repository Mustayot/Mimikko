.class public final enum Lio/requery/ReferentialAction;
.super Ljava/lang/Enum;
.source "ReferentialAction.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/ReferentialAction;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CASCADE:Lio/requery/ReferentialAction;

.field public static final enum NO_ACTION:Lio/requery/ReferentialAction;

.field public static final enum RESTRICT:Lio/requery/ReferentialAction;

.field public static final enum SET_DEFAULT:Lio/requery/ReferentialAction;

.field public static final enum SET_NULL:Lio/requery/ReferentialAction;

.field private static final synthetic dCU:[Lio/requery/ReferentialAction;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 23
    new-instance v0, Lio/requery/ReferentialAction;

    const-string v1, "CASCADE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/ReferentialAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/ReferentialAction;->CASCADE:Lio/requery/ReferentialAction;

    .line 24
    new-instance v0, Lio/requery/ReferentialAction;

    const-string v1, "NO_ACTION"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/ReferentialAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/ReferentialAction;->NO_ACTION:Lio/requery/ReferentialAction;

    .line 25
    new-instance v0, Lio/requery/ReferentialAction;

    const-string v1, "RESTRICT"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/ReferentialAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/ReferentialAction;->RESTRICT:Lio/requery/ReferentialAction;

    .line 26
    new-instance v0, Lio/requery/ReferentialAction;

    const-string v1, "SET_DEFAULT"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lio/requery/ReferentialAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/ReferentialAction;->SET_DEFAULT:Lio/requery/ReferentialAction;

    .line 27
    new-instance v0, Lio/requery/ReferentialAction;

    const-string v1, "SET_NULL"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lio/requery/ReferentialAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/ReferentialAction;->SET_NULL:Lio/requery/ReferentialAction;

    const/4 v0, 0x5

    .line 22
    new-array v0, v0, [Lio/requery/ReferentialAction;

    sget-object v1, Lio/requery/ReferentialAction;->CASCADE:Lio/requery/ReferentialAction;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/ReferentialAction;->NO_ACTION:Lio/requery/ReferentialAction;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/ReferentialAction;->RESTRICT:Lio/requery/ReferentialAction;

    aput-object v1, v0, v4

    sget-object v1, Lio/requery/ReferentialAction;->SET_DEFAULT:Lio/requery/ReferentialAction;

    aput-object v1, v0, v5

    sget-object v1, Lio/requery/ReferentialAction;->SET_NULL:Lio/requery/ReferentialAction;

    aput-object v1, v0, v6

    sput-object v0, Lio/requery/ReferentialAction;->dCU:[Lio/requery/ReferentialAction;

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

.method public static valueOf(Ljava/lang/String;)Lio/requery/ReferentialAction;
    .locals 1

    .line 22
    const-class v0, Lio/requery/ReferentialAction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/ReferentialAction;

    return-object p0
.end method

.method public static values()[Lio/requery/ReferentialAction;
    .locals 1

    .line 22
    sget-object v0, Lio/requery/ReferentialAction;->dCU:[Lio/requery/ReferentialAction;

    invoke-virtual {v0}, [Lio/requery/ReferentialAction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/ReferentialAction;

    return-object v0
.end method
