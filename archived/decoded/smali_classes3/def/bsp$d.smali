.class Ldef/bsp$d;
.super Ljava/lang/Object;
.source "PostgresSQL.java"

# interfaces
.implements Lio/requery/sql/bt;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "d"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/bsp$1;)V
    .locals 0

    .line 185
    invoke-direct {p0}, Ldef/bsp$d;-><init>()V

    return-void
.end method


# virtual methods
.method public aKV()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aKW()Ljava/lang/String;
    .locals 1

    const-string v0, "xmin"

    return-object v0
.end method
