.class public Ldef/bpk;
.super Ljava/lang/Object;
.source "SchemaUpdater.java"


# instance fields
.field private final configuration:Lio/requery/sql/m;

.field private final mode:Lio/requery/sql/TableCreationMode;

.field private final queryFunction:Ldef/bts;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Landroid/database/Cursor;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lio/requery/sql/m;Ldef/bts;Lio/requery/sql/TableCreationMode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/m;",
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Landroid/database/Cursor;",
            ">;",
            "Lio/requery/sql/TableCreationMode;",
            ")V"
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Ldef/bpk;->configuration:Lio/requery/sql/m;

    .line 50
    iput-object p2, p0, Ldef/bpk;->queryFunction:Ldef/bts;

    if-nez p3, :cond_0

    .line 51
    sget-object p3, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    :cond_0
    iput-object p3, p0, Ldef/bpk;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method

.method private upgrade(Ljava/sql/Connection;Lio/requery/sql/bc;)V
    .locals 10

    .line 70
    iget-object v0, p0, Ldef/bpk;->mode:Lio/requery/sql/TableCreationMode;

    const/4 v1, 0x0

    invoke-virtual {p2, p1, v0, v1}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/TableCreationMode;Z)V

    .line 71
    iget-object v0, p0, Ldef/bpk;->configuration:Lio/requery/sql/m;

    invoke-interface {v0}, Lio/requery/sql/m;->aJP()Ldef/bts;

    move-result-object v0

    .line 72
    iget-object v2, p0, Ldef/bpk;->configuration:Lio/requery/sql/m;

    invoke-interface {v2}, Lio/requery/sql/m;->aJO()Ldef/bts;

    move-result-object v2

    .line 74
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 75
    iget-object v4, p0, Ldef/bpk;->configuration:Lio/requery/sql/m;

    invoke-interface {v4}, Lio/requery/sql/m;->aJK()Lio/requery/meta/f;

    move-result-object v4

    invoke-interface {v4}, Lio/requery/meta/f;->aHm()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/meta/r;

    .line 76
    invoke-interface {v5}, Lio/requery/meta/r;->aHd()Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_0

    .line 79
    :cond_0
    invoke-interface {v5}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v6

    if-eqz v2, :cond_1

    .line 81
    invoke-interface {v2, v6}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 83
    :cond_1
    iget-object v7, p0, Ldef/bpk;->queryFunction:Ldef/bts;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "PRAGMA table_info("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v7, v6}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/database/Cursor;

    .line 84
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 85
    invoke-interface {v5}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lio/requery/meta/a;

    .line 86
    invoke-interface {v8}, Lio/requery/meta/a;->aGO()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v8}, Lio/requery/meta/a;->aGP()Z

    move-result v9

    if-nez v9, :cond_2

    goto :goto_1

    :cond_2
    if-nez v0, :cond_3

    .line 90
    invoke-interface {v8}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 92
    :cond_3
    invoke-interface {v8}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v7, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 95
    :cond_4
    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v5

    if-lez v5, :cond_5

    const-string v5, "name"

    .line 96
    invoke-interface {v6, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 97
    :goto_2
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    if-eqz v8, :cond_5

    .line 98
    invoke-interface {v6, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 99
    invoke-interface {v7, v8}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 102
    :cond_5
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 104
    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_0

    .line 107
    :cond_6
    new-instance v0, Ldef/bpk$1;

    invoke-direct {v0, p0}, Ldef/bpk$1;-><init>(Ldef/bpk;)V

    invoke-static {v3, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 119
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/a;

    .line 120
    invoke-virtual {p2, p1, v2, v1}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/meta/a;Z)V

    .line 121
    invoke-interface {v2}, Lio/requery/meta/a;->aGV()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Lio/requery/meta/a;->aGR()Z

    move-result v3

    if-nez v3, :cond_7

    .line 122
    iget-object v3, p0, Ldef/bpk;->mode:Lio/requery/sql/TableCreationMode;

    invoke-virtual {p2, p1, v2, v3}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/meta/a;Lio/requery/sql/TableCreationMode;)V

    goto :goto_3

    .line 125
    :cond_8
    iget-object v0, p0, Ldef/bpk;->mode:Lio/requery/sql/TableCreationMode;

    invoke-virtual {p2, p1, v0}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/TableCreationMode;)V

    return-void
.end method


# virtual methods
.method public update()V
    .locals 4

    .line 55
    new-instance v0, Lio/requery/sql/bc;

    iget-object v1, p0, Ldef/bpk;->configuration:Lio/requery/sql/m;

    invoke-direct {v0, v1}, Lio/requery/sql/bc;-><init>(Lio/requery/sql/m;)V

    .line 56
    iget-object v1, p0, Ldef/bpk;->mode:Lio/requery/sql/TableCreationMode;

    sget-object v2, Lio/requery/sql/TableCreationMode;->DROP_CREATE:Lio/requery/sql/TableCreationMode;

    if-ne v1, v2, :cond_0

    .line 57
    iget-object v1, p0, Ldef/bpk;->mode:Lio/requery/sql/TableCreationMode;

    invoke-virtual {v0, v1}, Lio/requery/sql/bc;->a(Lio/requery/sql/TableCreationMode;)V

    goto :goto_0

    .line 59
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lio/requery/sql/bc;->getConnection()Ljava/sql/Connection;

    move-result-object v1
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 60
    :try_start_1
    invoke-interface {v1, v3}, Ljava/sql/Connection;->setAutoCommit(Z)V

    .line 61
    invoke-direct {p0, v1, v0}, Ldef/bpk;->upgrade(Ljava/sql/Connection;Lio/requery/sql/bc;)V

    .line 62
    invoke-interface {v1}, Ljava/sql/Connection;->commit()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_1

    .line 63
    :try_start_2
    invoke-interface {v1}, Ljava/sql/Connection;->close()V
    :try_end_2
    .catch Ljava/sql/SQLException; {:try_start_2 .. :try_end_2} :catch_2

    :cond_1
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object v2, v0

    .line 59
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_1
    if-eqz v1, :cond_3

    if-eqz v2, :cond_2

    .line 63
    :try_start_4
    invoke-interface {v1}, Ljava/sql/Connection;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_1
    move-exception v1

    :try_start_5
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_2
    invoke-interface {v1}, Ljava/sql/Connection;->close()V

    :cond_3
    :goto_2
    throw v0
    :try_end_5
    .catch Ljava/sql/SQLException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception v0

    .line 64
    new-instance v1, Lio/requery/sql/bk;

    invoke-direct {v1, v0}, Lio/requery/sql/bk;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
