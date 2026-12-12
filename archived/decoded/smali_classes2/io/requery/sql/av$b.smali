.class public Lio/requery/sql/av$b;
.super Ljava/lang/Object;
.source "QueryBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/requery/sql/av;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final dHW:Z

.field private final dHX:Z

.field private final dHY:Ldef/bts;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final dHZ:Ldef/bts;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final dJN:Ljava/lang/String;

.field private final dJO:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;ZLdef/bts;Ldef/bts;ZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ZZ)V"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, " "

    .line 58
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "\""

    .line 61
    :cond_0
    iput-object p1, p0, Lio/requery/sql/av$b;->dJN:Ljava/lang/String;

    .line 62
    iput-object p3, p0, Lio/requery/sql/av$b;->dHY:Ldef/bts;

    .line 63
    iput-object p4, p0, Lio/requery/sql/av$b;->dHZ:Ldef/bts;

    .line 64
    iput-boolean p2, p0, Lio/requery/sql/av$b;->dJO:Z

    .line 65
    iput-boolean p5, p0, Lio/requery/sql/av$b;->dHW:Z

    .line 66
    iput-boolean p6, p0, Lio/requery/sql/av$b;->dHX:Z

    return-void
.end method

.method static synthetic a(Lio/requery/sql/av$b;)Z
    .locals 0

    .line 43
    iget-boolean p0, p0, Lio/requery/sql/av$b;->dJO:Z

    return p0
.end method

.method static synthetic b(Lio/requery/sql/av$b;)Ldef/bts;
    .locals 0

    .line 43
    iget-object p0, p0, Lio/requery/sql/av$b;->dHY:Ldef/bts;

    return-object p0
.end method

.method static synthetic c(Lio/requery/sql/av$b;)Z
    .locals 0

    .line 43
    iget-boolean p0, p0, Lio/requery/sql/av$b;->dHW:Z

    return p0
.end method

.method static synthetic d(Lio/requery/sql/av$b;)Ljava/lang/String;
    .locals 0

    .line 43
    iget-object p0, p0, Lio/requery/sql/av$b;->dJN:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic e(Lio/requery/sql/av$b;)Ldef/bts;
    .locals 0

    .line 43
    iget-object p0, p0, Lio/requery/sql/av$b;->dHZ:Ldef/bts;

    return-object p0
.end method

.method static synthetic f(Lio/requery/sql/av$b;)Z
    .locals 0

    .line 43
    iget-boolean p0, p0, Lio/requery/sql/av$b;->dHX:Z

    return p0
.end method
