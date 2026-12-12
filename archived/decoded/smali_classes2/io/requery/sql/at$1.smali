.class Lio/requery/sql/at$1;
.super Ljava/util/LinkedHashMap;
.source "PreparedStatementCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/at;-><init>(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/String;",
        "Ljava/sql/PreparedStatement;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/requery/sql/at;

.field final synthetic val$count:I


# direct methods
.method constructor <init>(Lio/requery/sql/at;IFZI)V
    .locals 0

    .line 59
    iput-object p1, p0, Lio/requery/sql/at$1;->this$0:Lio/requery/sql/at;

    iput p5, p0, Lio/requery/sql/at$1;->val$count:I

    invoke-direct {p0, p2, p3, p4}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-void
.end method


# virtual methods
.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .locals 3

    .line 62
    iget-object v0, p0, Lio/requery/sql/at$1;->this$0:Lio/requery/sql/at;

    invoke-static {v0}, Lio/requery/sql/at;->a(Lio/requery/sql/at;)Ljava/util/LinkedHashMap;

    move-result-object v0

    monitor-enter v0

    .line 63
    :try_start_0
    iget-object v1, p0, Lio/requery/sql/at$1;->this$0:Lio/requery/sql/at;

    invoke-static {v1}, Lio/requery/sql/at;->a(Lio/requery/sql/at;)Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    iget v2, p0, Lio/requery/sql/at$1;->val$count:I

    if-le v1, v2, :cond_0

    .line 64
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/sql/PreparedStatement;

    .line 65
    iget-object v1, p0, Lio/requery/sql/at$1;->this$0:Lio/requery/sql/at;

    invoke-static {v1, p1}, Lio/requery/sql/at;->a(Lio/requery/sql/at;Ljava/sql/PreparedStatement;)V

    const/4 p1, 0x1

    .line 66
    monitor-exit v0

    return p1

    .line 68
    :cond_0
    monitor-exit v0

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
