.class public Ldef/bku;
.super Ldef/bpk;
.source "CustomSchemaUpdater.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bku$a;
    }
.end annotation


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

    .line 39
    invoke-direct {p0, p1, p2, p3}, Ldef/bpk;-><init>(Lio/requery/sql/m;Ldef/bts;Lio/requery/sql/TableCreationMode;)V

    .line 40
    iput-object p1, p0, Ldef/bku;->configuration:Lio/requery/sql/m;

    .line 41
    iput-object p2, p0, Ldef/bku;->queryFunction:Ldef/bts;

    if-nez p3, :cond_0

    .line 42
    sget-object p3, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    :cond_0
    iput-object p3, p0, Ldef/bku;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method

.method private upgrade(Ljava/sql/Connection;Lio/requery/sql/bc;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    .line 62
    iget-object v3, v1, Ldef/bku;->mode:Lio/requery/sql/TableCreationMode;

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v3, v4}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/TableCreationMode;Z)V

    .line 63
    iget-object v3, v1, Ldef/bku;->configuration:Lio/requery/sql/m;

    invoke-interface {v3}, Lio/requery/sql/m;->aJP()Ldef/bts;

    move-result-object v3

    .line 64
    iget-object v5, v1, Ldef/bku;->configuration:Lio/requery/sql/m;

    invoke-interface {v5}, Lio/requery/sql/m;->aJO()Ldef/bts;

    move-result-object v5

    .line 66
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 67
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 68
    iget-object v8, v1, Ldef/bku;->configuration:Lio/requery/sql/m;

    invoke-interface {v8}, Lio/requery/sql/m;->aJK()Lio/requery/meta/f;

    move-result-object v8

    invoke-interface {v8}, Lio/requery/meta/f;->aHm()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lio/requery/meta/r;

    .line 69
    invoke-interface {v9}, Lio/requery/meta/r;->aHd()Z

    move-result v10

    if-eqz v10, :cond_0

    goto :goto_0

    .line 72
    :cond_0
    invoke-interface {v9}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v10

    if-eqz v5, :cond_1

    .line 74
    invoke-interface {v5, v10}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 76
    :cond_1
    iget-object v11, v1, Ldef/bku;->queryFunction:Ldef/bts;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "PRAGMA table_info("

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ")"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v11, v12}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/database/Cursor;

    .line 77
    new-instance v12, Ljava/util/LinkedHashMap;

    invoke-direct {v12}, Ljava/util/LinkedHashMap;-><init>()V

    .line 78
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 79
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 80
    invoke-interface {v9}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_1
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_4

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v4, v16

    check-cast v4, Lio/requery/meta/a;

    .line 81
    invoke-interface {v4}, Lio/requery/meta/a;->aGO()Z

    move-result v16

    if-eqz v16, :cond_2

    invoke-interface {v4}, Lio/requery/meta/a;->aGP()Z

    move-result v16

    if-nez v16, :cond_2

    :goto_2
    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    if-nez v3, :cond_3

    move-object/from16 v17, v5

    .line 85
    invoke-interface {v4}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v12, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_3
    move-object/from16 v17, v5

    .line 87
    invoke-interface {v4}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v12, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3
    move-object/from16 v5, v17

    goto :goto_2

    :cond_4
    move-object/from16 v17, v5

    .line 90
    invoke-interface {v11}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-lez v4, :cond_6

    const-string v4, "name"

    .line 91
    invoke-interface {v11, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 92
    :goto_4
    invoke-interface {v11}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 93
    invoke-interface {v11, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 94
    invoke-interface {v12, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_5

    .line 95
    invoke-interface {v12, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    invoke-interface {v14, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 98
    :cond_5
    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 102
    :cond_6
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 104
    invoke-interface {v12}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v6, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 105
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    .line 106
    new-instance v4, Ldef/bku$a;

    invoke-interface {v9}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v5

    invoke-direct {v4, v1, v14, v5}, Ldef/bku$a;-><init>(Ldef/bku;Ljava/util/List;Ljava/util/Set;)V

    invoke-interface {v7, v10, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    move-object/from16 v5, v17

    const/4 v4, 0x0

    goto/16 :goto_0

    .line 110
    :cond_8
    new-instance v3, Ldef/bku$1;

    invoke-direct {v3, v1}, Ldef/bku$1;-><init>(Ldef/bku;)V

    invoke-static {v6, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 122
    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_9
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 123
    :try_start_0
    invoke-interface/range {p1 .. p1}, Ljava/sql/Connection;->createStatement()Ljava/sql/Statement;

    move-result-object v5
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v8, 0x0

    .line 124
    :try_start_1
    invoke-interface {v7, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldef/bku$a;

    .line 125
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "create table tmp as select "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ldef/bku$a;->oldAttrString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " from "

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " where 1 = 1;"

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 126
    invoke-interface {v5, v9}, Ljava/sql/Statement;->execute(Ljava/lang/String;)Z

    .line 127
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "drop table "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ";"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 128
    invoke-interface {v5, v9}, Ljava/sql/Statement;->execute(Ljava/lang/String;)Z

    .line 129
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "alter table tmp rename to "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ";"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 130
    invoke-interface {v5, v4}, Ljava/sql/Statement;->execute(Ljava/lang/String;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_9

    .line 131
    :try_start_2
    invoke-interface {v5}, Ljava/sql/Statement;->close()V
    :try_end_2
    .catch Ljava/sql/SQLException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object v2, v0

    goto :goto_6

    :catch_0
    move-exception v0

    move-object v8, v0

    .line 123
    :try_start_3
    throw v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_6
    if-eqz v5, :cond_b

    if-eqz v8, :cond_a

    .line 131
    :try_start_4
    invoke-interface {v5}, Ljava/sql/Statement;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_7

    :catch_1
    move-exception v0

    move-object v3, v0

    :try_start_5
    invoke-virtual {v8, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_7

    :cond_a
    invoke-interface {v5}, Ljava/sql/Statement;->close()V

    :cond_b
    :goto_7
    throw v2
    :try_end_5
    .catch Ljava/sql/SQLException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception v0

    .line 132
    new-instance v2, Lio/requery/w;

    invoke-direct {v2, v0}, Lio/requery/w;-><init>(Ljava/lang/Throwable;)V

    throw v2

    .line 135
    :cond_c
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_d
    :goto_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/meta/a;

    const/4 v5, 0x0

    .line 136
    invoke-virtual {v2, v0, v4, v5}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/meta/a;Z)V

    .line 137
    invoke-interface {v4}, Lio/requery/meta/a;->aGV()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {v4}, Lio/requery/meta/a;->aGR()Z

    move-result v6

    if-nez v6, :cond_d

    .line 138
    iget-object v6, v1, Ldef/bku;->mode:Lio/requery/sql/TableCreationMode;

    invoke-virtual {v2, v0, v4, v6}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/meta/a;Lio/requery/sql/TableCreationMode;)V

    goto :goto_8

    .line 141
    :cond_e
    iget-object v3, v1, Ldef/bku;->mode:Lio/requery/sql/TableCreationMode;

    invoke-virtual {v2, v0, v3}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/TableCreationMode;)V

    return-void
.end method


# virtual methods
.method public update()V
    .locals 4

    .line 47
    new-instance v0, Lio/requery/sql/bc;

    iget-object v1, p0, Ldef/bku;->configuration:Lio/requery/sql/m;

    invoke-direct {v0, v1}, Lio/requery/sql/bc;-><init>(Lio/requery/sql/m;)V

    .line 48
    iget-object v1, p0, Ldef/bku;->mode:Lio/requery/sql/TableCreationMode;

    sget-object v2, Lio/requery/sql/TableCreationMode;->DROP_CREATE:Lio/requery/sql/TableCreationMode;

    if-ne v1, v2, :cond_0

    .line 49
    iget-object v1, p0, Ldef/bku;->mode:Lio/requery/sql/TableCreationMode;

    invoke-virtual {v0, v1}, Lio/requery/sql/bc;->a(Lio/requery/sql/TableCreationMode;)V

    goto :goto_0

    .line 51
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lio/requery/sql/bc;->getConnection()Ljava/sql/Connection;

    move-result-object v1
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 52
    :try_start_1
    invoke-interface {v1, v3}, Ljava/sql/Connection;->setAutoCommit(Z)V

    .line 53
    invoke-direct {p0, v1, v0}, Ldef/bku;->upgrade(Ljava/sql/Connection;Lio/requery/sql/bc;)V

    .line 54
    invoke-interface {v1}, Ljava/sql/Connection;->commit()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_1

    .line 55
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

    .line 51
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_1
    if-eqz v1, :cond_3

    if-eqz v2, :cond_2

    .line 55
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

    .line 56
    new-instance v1, Lio/requery/sql/bk;

    invoke-direct {v1, v0}, Lio/requery/sql/bk;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
