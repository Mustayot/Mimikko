.class public final enum Lio/requery/PropertyVisibility;
.super Ljava/lang/Enum;
.source "PropertyVisibility.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/PropertyVisibility;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum PACKAGE:Lio/requery/PropertyVisibility;

.field public static final enum PRIVATE:Lio/requery/PropertyVisibility;

.field public static final enum PUBLIC:Lio/requery/PropertyVisibility;

.field private static final synthetic dCT:[Lio/requery/PropertyVisibility;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 20
    new-instance v0, Lio/requery/PropertyVisibility;

    const-string v1, "PUBLIC"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/PropertyVisibility;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/PropertyVisibility;->PUBLIC:Lio/requery/PropertyVisibility;

    .line 21
    new-instance v0, Lio/requery/PropertyVisibility;

    const-string v1, "PACKAGE"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/PropertyVisibility;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/PropertyVisibility;->PACKAGE:Lio/requery/PropertyVisibility;

    .line 22
    new-instance v0, Lio/requery/PropertyVisibility;

    const-string v1, "PRIVATE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/PropertyVisibility;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/PropertyVisibility;->PRIVATE:Lio/requery/PropertyVisibility;

    const/4 v0, 0x3

    .line 19
    new-array v0, v0, [Lio/requery/PropertyVisibility;

    sget-object v1, Lio/requery/PropertyVisibility;->PUBLIC:Lio/requery/PropertyVisibility;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/PropertyVisibility;->PACKAGE:Lio/requery/PropertyVisibility;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/PropertyVisibility;->PRIVATE:Lio/requery/PropertyVisibility;

    aput-object v1, v0, v4

    sput-object v0, Lio/requery/PropertyVisibility;->dCT:[Lio/requery/PropertyVisibility;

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

.method public static valueOf(Ljava/lang/String;)Lio/requery/PropertyVisibility;
    .locals 1

    .line 19
    const-class v0, Lio/requery/PropertyVisibility;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/PropertyVisibility;

    return-object p0
.end method

.method public static values()[Lio/requery/PropertyVisibility;
    .locals 1

    .line 19
    sget-object v0, Lio/requery/PropertyVisibility;->dCT:[Lio/requery/PropertyVisibility;

    invoke-virtual {v0}, [Lio/requery/PropertyVisibility;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/PropertyVisibility;

    return-object v0
.end method
