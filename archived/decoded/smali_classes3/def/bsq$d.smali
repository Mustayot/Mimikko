.class Ldef/bsq$d;
.super Ldef/bry;
.source "SQLServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "d"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 149
    invoke-direct {p0}, Ldef/bry;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/bsq$1;)V
    .locals 0

    .line 149
    invoke-direct {p0}, Ldef/bsq$d;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 0

    if-nez p3, :cond_0

    const/4 p3, 0x0

    goto :goto_0

    .line 153
    :cond_0
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    :goto_0
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-super {p0, p1, p2, p3}, Ldef/bry;->a(Lio/requery/sql/av;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method
