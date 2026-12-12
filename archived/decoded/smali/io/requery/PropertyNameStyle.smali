.class public final enum Lio/requery/PropertyNameStyle;
.super Ljava/lang/Enum;
.source "PropertyNameStyle.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/PropertyNameStyle;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BEAN:Lio/requery/PropertyNameStyle;

.field public static final enum FLUENT:Lio/requery/PropertyNameStyle;

.field public static final enum FLUENT_BEAN:Lio/requery/PropertyNameStyle;

.field public static final enum NONE:Lio/requery/PropertyNameStyle;

.field private static final synthetic dCS:[Lio/requery/PropertyNameStyle;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 20
    new-instance v0, Lio/requery/PropertyNameStyle;

    const-string v1, "BEAN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/PropertyNameStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/PropertyNameStyle;->BEAN:Lio/requery/PropertyNameStyle;

    .line 21
    new-instance v0, Lio/requery/PropertyNameStyle;

    const-string v1, "NONE"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/PropertyNameStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/PropertyNameStyle;->NONE:Lio/requery/PropertyNameStyle;

    .line 22
    new-instance v0, Lio/requery/PropertyNameStyle;

    const-string v1, "FLUENT"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/PropertyNameStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/PropertyNameStyle;->FLUENT:Lio/requery/PropertyNameStyle;

    .line 23
    new-instance v0, Lio/requery/PropertyNameStyle;

    const-string v1, "FLUENT_BEAN"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lio/requery/PropertyNameStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/PropertyNameStyle;->FLUENT_BEAN:Lio/requery/PropertyNameStyle;

    const/4 v0, 0x4

    .line 19
    new-array v0, v0, [Lio/requery/PropertyNameStyle;

    sget-object v1, Lio/requery/PropertyNameStyle;->BEAN:Lio/requery/PropertyNameStyle;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/PropertyNameStyle;->NONE:Lio/requery/PropertyNameStyle;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/PropertyNameStyle;->FLUENT:Lio/requery/PropertyNameStyle;

    aput-object v1, v0, v4

    sget-object v1, Lio/requery/PropertyNameStyle;->FLUENT_BEAN:Lio/requery/PropertyNameStyle;

    aput-object v1, v0, v5

    sput-object v0, Lio/requery/PropertyNameStyle;->dCS:[Lio/requery/PropertyNameStyle;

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

.method public static valueOf(Ljava/lang/String;)Lio/requery/PropertyNameStyle;
    .locals 1

    .line 19
    const-class v0, Lio/requery/PropertyNameStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/PropertyNameStyle;

    return-object p0
.end method

.method public static values()[Lio/requery/PropertyNameStyle;
    .locals 1

    .line 19
    sget-object v0, Lio/requery/PropertyNameStyle;->dCS:[Lio/requery/PropertyNameStyle;

    invoke-virtual {v0}, [Lio/requery/PropertyNameStyle;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/PropertyNameStyle;

    return-object v0
.end method
