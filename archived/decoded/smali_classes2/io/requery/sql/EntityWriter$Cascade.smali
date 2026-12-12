.class final enum Lio/requery/sql/EntityWriter$Cascade;
.super Ljava/lang/Enum;
.source "EntityWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/requery/sql/EntityWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Cascade"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/sql/EntityWriter$Cascade;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AUTO:Lio/requery/sql/EntityWriter$Cascade;

.field public static final enum INSERT:Lio/requery/sql/EntityWriter$Cascade;

.field public static final enum UPDATE:Lio/requery/sql/EntityWriter$Cascade;

.field public static final enum UPSERT:Lio/requery/sql/EntityWriter$Cascade;

.field private static final synthetic dJg:[Lio/requery/sql/EntityWriter$Cascade;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 71
    new-instance v0, Lio/requery/sql/EntityWriter$Cascade;

    const-string v1, "AUTO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/sql/EntityWriter$Cascade;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/sql/EntityWriter$Cascade;->AUTO:Lio/requery/sql/EntityWriter$Cascade;

    new-instance v0, Lio/requery/sql/EntityWriter$Cascade;

    const-string v1, "INSERT"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/sql/EntityWriter$Cascade;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/sql/EntityWriter$Cascade;->INSERT:Lio/requery/sql/EntityWriter$Cascade;

    new-instance v0, Lio/requery/sql/EntityWriter$Cascade;

    const-string v1, "UPDATE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/sql/EntityWriter$Cascade;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/sql/EntityWriter$Cascade;->UPDATE:Lio/requery/sql/EntityWriter$Cascade;

    new-instance v0, Lio/requery/sql/EntityWriter$Cascade;

    const-string v1, "UPSERT"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lio/requery/sql/EntityWriter$Cascade;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/sql/EntityWriter$Cascade;->UPSERT:Lio/requery/sql/EntityWriter$Cascade;

    const/4 v0, 0x4

    new-array v0, v0, [Lio/requery/sql/EntityWriter$Cascade;

    sget-object v1, Lio/requery/sql/EntityWriter$Cascade;->AUTO:Lio/requery/sql/EntityWriter$Cascade;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/sql/EntityWriter$Cascade;->INSERT:Lio/requery/sql/EntityWriter$Cascade;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/sql/EntityWriter$Cascade;->UPDATE:Lio/requery/sql/EntityWriter$Cascade;

    aput-object v1, v0, v4

    sget-object v1, Lio/requery/sql/EntityWriter$Cascade;->UPSERT:Lio/requery/sql/EntityWriter$Cascade;

    aput-object v1, v0, v5

    sput-object v0, Lio/requery/sql/EntityWriter$Cascade;->dJg:[Lio/requery/sql/EntityWriter$Cascade;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 71
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/requery/sql/EntityWriter$Cascade;
    .locals 1

    .line 71
    const-class v0, Lio/requery/sql/EntityWriter$Cascade;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/sql/EntityWriter$Cascade;

    return-object p0
.end method

.method public static values()[Lio/requery/sql/EntityWriter$Cascade;
    .locals 1

    .line 71
    sget-object v0, Lio/requery/sql/EntityWriter$Cascade;->dJg:[Lio/requery/sql/EntityWriter$Cascade;

    invoke-virtual {v0}, [Lio/requery/sql/EntityWriter$Cascade;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/sql/EntityWriter$Cascade;

    return-object v0
.end method
