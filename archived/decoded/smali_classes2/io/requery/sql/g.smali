.class Lio/requery/sql/g;
.super Ljava/lang/Object;
.source "BuildableEntityResultReader.java"

# interfaces
.implements Lio/requery/sql/ay;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:TS;S:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/sql/ay<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final dHI:Lio/requery/sql/u;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/sql/u<",
            "TE;TS;>;"
        }
    .end annotation
.end field

.field private dHb:[Lio/requery/meta/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lio/requery/meta/a<",
            "**>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lio/requery/sql/u;[Lio/requery/meta/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/u<",
            "TE;TS;>;[",
            "Lio/requery/meta/a<",
            "**>;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lio/requery/sql/g;->dHI:Lio/requery/sql/u;

    .line 33
    iput-object p2, p0, Lio/requery/sql/g;->dHb:[Lio/requery/meta/a;

    return-void
.end method


# virtual methods
.method public a(Ljava/sql/ResultSet;Ljava/util/Set;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/sql/ResultSet;",
            "Ljava/util/Set<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;)TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 38
    iget-object p2, p0, Lio/requery/sql/g;->dHI:Lio/requery/sql/u;

    iget-object v0, p0, Lio/requery/sql/g;->dHb:[Lio/requery/meta/a;

    invoke-virtual {p2, p1, v0}, Lio/requery/sql/u;->a(Ljava/sql/ResultSet;[Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
