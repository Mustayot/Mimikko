.class Lio/requery/sql/at$a;
.super Lio/requery/sql/au;
.source "PreparedStatementCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/requery/sql/at;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final dJH:Lio/requery/sql/at;

.field private final dJI:Ljava/sql/PreparedStatement;

.field private final sql:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/requery/sql/at;Ljava/lang/String;Ljava/sql/PreparedStatement;)V
    .locals 0

    .line 39
    invoke-direct {p0, p3}, Lio/requery/sql/au;-><init>(Ljava/sql/PreparedStatement;)V

    .line 40
    iput-object p1, p0, Lio/requery/sql/at$a;->dJH:Lio/requery/sql/at;

    .line 41
    iput-object p2, p0, Lio/requery/sql/at$a;->sql:Ljava/lang/String;

    .line 42
    iput-object p3, p0, Lio/requery/sql/at$a;->dJI:Ljava/sql/PreparedStatement;

    return-void
.end method


# virtual methods
.method aKJ()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lio/requery/sql/at$a;->dJI:Ljava/sql/PreparedStatement;

    invoke-interface {v0}, Ljava/sql/PreparedStatement;->close()V

    return-void
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lio/requery/sql/at$a;->dJH:Lio/requery/sql/at;

    iget-object v1, p0, Lio/requery/sql/at$a;->sql:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Lio/requery/sql/at;->a(Ljava/lang/String;Ljava/sql/PreparedStatement;)Ljava/sql/PreparedStatement;

    return-void
.end method
