.class public Ldef/bqn;
.super Ldef/bqo;
.source "Count.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bqo<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field private dHb:[Lio/requery/meta/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lio/requery/meta/a<",
            "**>;"
        }
    .end annotation
.end field

.field private entityClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    const-string v0, "count"

    .line 33
    const-class v1, Ljava/lang/Integer;

    invoke-direct {p0, v0, v1}, Ldef/bqo;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 34
    iput-object p1, p0, Ldef/bqn;->entityClass:Ljava/lang/Class;

    return-void
.end method

.method private constructor <init>([Lio/requery/meta/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/requery/meta/a<",
            "**>;)V"
        }
    .end annotation

    const-string v0, "count"

    .line 28
    const-class v1, Ljava/lang/Integer;

    invoke-direct {p0, v0, v1}, Ldef/bqo;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 29
    iput-object p1, p0, Ldef/bqn;->dHb:[Lio/requery/meta/a;

    return-void
.end method

.method public static varargs a([Lio/requery/meta/a;)Ldef/bqn;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/requery/meta/a<",
            "**>;)",
            "Ldef/bqn;"
        }
    .end annotation

    .line 42
    new-instance v0, Ldef/bqn;

    invoke-direct {v0, p0}, Ldef/bqn;-><init>([Lio/requery/meta/a;)V

    return-object v0
.end method

.method public static aw(Ljava/lang/Class;)Ldef/bqn;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ldef/bqn;"
        }
    .end annotation

    .line 46
    new-instance v0, Ldef/bqn;

    invoke-direct {v0, p0}, Ldef/bqn;-><init>(Ljava/lang/Class;)V

    return-object v0
.end method

.method public static varargs b([Lio/requery/meta/n;)Ldef/bqn;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/requery/meta/n<",
            "**>;)",
            "Ldef/bqn;"
        }
    .end annotation

    .line 38
    new-instance v0, Ldef/bqn;

    invoke-direct {v0, p0}, Ldef/bqn;-><init>([Lio/requery/meta/a;)V

    return-object v0
.end method


# virtual methods
.method public aIf()[Ljava/lang/Object;
    .locals 3

    .line 55
    iget-object v0, p0, Ldef/bqn;->entityClass:Ljava/lang/Class;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 56
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    iget-object v2, p0, Ldef/bqn;->entityClass:Ljava/lang/Class;

    aput-object v2, v0, v1

    return-object v0

    .line 58
    :cond_0
    iget-object v0, p0, Ldef/bqn;->dHb:[Lio/requery/meta/a;

    return-object v0
.end method

.method public aJe()[Lio/requery/meta/a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lio/requery/meta/a<",
            "**>;"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Ldef/bqn;->dHb:[Lio/requery/meta/a;

    return-object v0
.end method
