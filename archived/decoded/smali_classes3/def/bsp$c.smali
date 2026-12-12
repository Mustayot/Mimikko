.class Ldef/bsp$c;
.super Ljava/lang/Object;
.source "PostgresSQL.java"

# interfaces
.implements Lio/requery/sql/aa;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/bsp$1;)V
    .locals 0

    .line 167
    invoke-direct {p0}, Ldef/bsp$c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Lio/requery/meta/a;)V
    .locals 0

    const-string p2, "serial"

    .line 181
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    return-void
.end method

.method public aJx()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public aJy()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
