.class public Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;
.super Ldef/bpk;
.source "CustomSchemaUpdater.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CustomSchemaUpdater"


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

    .line 40
    invoke-direct {p0, p1, p2, p3}, Ldef/bpk;-><init>(Lio/requery/sql/m;Ldef/bts;Lio/requery/sql/TableCreationMode;)V

    .line 41
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->configuration:Lio/requery/sql/m;

    .line 42
    iput-object p2, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->queryFunction:Ldef/bts;

    if-nez p3, :cond_0

    .line 43
    sget-object p3, Lio/requery/sql/TableCreationMode;->CREATE_NOT_EXISTS:Lio/requery/sql/TableCreationMode;

    :cond_0
    iput-object p3, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->mode:Lio/requery/sql/TableCreationMode;

    return-void
.end method

.method private upgrade(Ljava/sql/Connection;Lio/requery/sql/bc;)V
    .locals 21

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    const-string v3, "CustomSchemaUpdater"

    .line 64
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "upgrade mode="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    iget-object v3, v1, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->mode:Lio/requery/sql/TableCreationMode;

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v3, v4}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/TableCreationMode;Z)V

    .line 66
    iget-object v3, v1, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->configuration:Lio/requery/sql/m;

    invoke-interface {v3}, Lio/requery/sql/m;->aJP()Ldef/bts;

    move-result-object v3

    .line 67
    iget-object v5, v1, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->configuration:Lio/requery/sql/m;

    invoke-interface {v5}, Lio/requery/sql/m;->aJO()Ldef/bts;

    move-result-object v5

    .line 69
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 70
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 71
    iget-object v8, v1, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->configuration:Lio/requery/sql/m;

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

    .line 72
    invoke-interface {v9}, Lio/requery/meta/r;->aHd()Z

    move-result v10

    if-eqz v10, :cond_0

    goto :goto_0

    .line 75
    :cond_0
    invoke-interface {v9}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v10

    if-eqz v5, :cond_1

    .line 77
    invoke-interface {v5, v10}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    :cond_1
    const-string v11, "CustomSchemaUpdater"

    .line 79
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "upgrade tableName="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    iget-object v11, v1, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->queryFunction:Ldef/bts;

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

    .line 81
    new-instance v12, Ljava/util/LinkedHashMap;

    invoke-direct {v12}, Ljava/util/LinkedHashMap;-><init>()V

    .line 82
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 83
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 84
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

    .line 85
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
    move-object/from16 v17, v5

    const-string v5, "CustomSchemaUpdater"

    move-object/from16 v18, v8

    .line 88
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v15

    const-string v15, "upgrade attribute getName="

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v3, :cond_3

    .line 90
    invoke-interface {v4}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v12, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 92
    :cond_3
    invoke-interface {v4}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v12, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3
    move-object/from16 v5, v17

    move-object/from16 v8, v18

    move-object/from16 v15, v19

    goto :goto_2

    :cond_4
    move-object/from16 v17, v5

    move-object/from16 v18, v8

    .line 95
    invoke-interface {v11}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-lez v4, :cond_6

    const-string v4, "name"

    .line 96
    invoke-interface {v11, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 97
    :goto_4
    invoke-interface {v11}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 98
    invoke-interface {v11, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v8, "CustomSchemaUpdater"

    .line 99
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v3

    const-string v3, "upgrade cursor name="

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    invoke-interface {v12, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 101
    invoke-interface {v12, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    invoke-interface {v14, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 104
    :cond_5
    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5
    move-object/from16 v3, v20

    goto :goto_4

    :cond_6
    move-object/from16 v20, v3

    .line 108
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 110
    invoke-interface {v12}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 111
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    .line 112
    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;

    invoke-interface {v9}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v3, v1, v14, v4}, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;-><init>(Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;Ljava/util/List;Ljava/util/Set;)V

    invoke-interface {v7, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    move-object/from16 v5, v17

    move-object/from16 v8, v18

    move-object/from16 v3, v20

    const/4 v4, 0x0

    goto/16 :goto_0

    .line 116
    :cond_8
    new-instance v3, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$1;

    invoke-direct {v3, v1}, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$1;-><init>(Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;)V

    invoke-static {v6, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const-string v3, "CustomSchemaUpdater"

    .line 128
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "upgrade changeMap="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_9
    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 130
    :try_start_0
    invoke-interface/range {p1 .. p1}, Ljava/sql/Connection;->createStatement()Ljava/sql/Statement;

    move-result-object v5
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v8, 0x0

    .line 131
    :try_start_1
    invoke-interface {v7, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;

    .line 132
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "create table tmp as select "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater$TableChange;->oldAttrString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " from "

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " where 1 = 1;"

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "CustomSchemaUpdater"

    .line 133
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "upgrade sql="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    invoke-interface {v5, v9}, Ljava/sql/Statement;->execute(Ljava/lang/String;)Z

    .line 135
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "drop table "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ";"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "CustomSchemaUpdater"

    .line 136
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "upgrade sql="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    invoke-interface {v5, v9}, Ljava/sql/Statement;->execute(Ljava/lang/String;)Z

    .line 138
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "alter table tmp rename to "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ";"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v9, "CustomSchemaUpdater"

    .line 139
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "upgrade sql="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    invoke-interface {v5, v4}, Ljava/sql/Statement;->execute(Ljava/lang/String;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_9

    .line 141
    :try_start_2
    invoke-interface {v5}, Ljava/sql/Statement;->close()V
    :try_end_2
    .catch Ljava/sql/SQLException; {:try_start_2 .. :try_end_2} :catch_2

    goto/16 :goto_6

    :catchall_0
    move-exception v0

    move-object v2, v0

    goto :goto_7

    :catch_0
    move-exception v0

    move-object v8, v0

    .line 130
    :try_start_3
    throw v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_7
    if-eqz v5, :cond_b

    if-eqz v8, :cond_a

    .line 141
    :try_start_4
    invoke-interface {v5}, Ljava/sql/Statement;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_8

    :catch_1
    move-exception v0

    move-object v3, v0

    :try_start_5
    invoke-virtual {v8, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_8

    :cond_a
    invoke-interface {v5}, Ljava/sql/Statement;->close()V

    :cond_b
    :goto_8
    throw v2
    :try_end_5
    .catch Ljava/sql/SQLException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception v0

    .line 142
    new-instance v2, Lio/requery/w;

    invoke-direct {v2, v0}, Lio/requery/w;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_c
    const-string v3, "CustomSchemaUpdater"

    .line 145
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "upgrade missingAttributes="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_d
    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/meta/a;

    const/4 v5, 0x0

    .line 147
    invoke-virtual {v2, v0, v4, v5}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/meta/a;Z)V

    .line 148
    invoke-interface {v4}, Lio/requery/meta/a;->aGV()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {v4}, Lio/requery/meta/a;->aGR()Z

    move-result v6

    if-nez v6, :cond_d

    .line 149
    iget-object v6, v1, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->mode:Lio/requery/sql/TableCreationMode;

    invoke-virtual {v2, v0, v4, v6}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/meta/a;Lio/requery/sql/TableCreationMode;)V

    goto :goto_9

    .line 152
    :cond_e
    iget-object v3, v1, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->mode:Lio/requery/sql/TableCreationMode;

    invoke-virtual {v2, v0, v3}, Lio/requery/sql/bc;->a(Ljava/sql/Connection;Lio/requery/sql/TableCreationMode;)V

    return-void
.end method


# virtual methods
.method public update()V
    .locals 4

    const-string v0, "CustomSchemaUpdater"

    .line 48
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "update mode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->mode:Lio/requery/sql/TableCreationMode;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    new-instance v0, Lio/requery/sql/bc;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->configuration:Lio/requery/sql/m;

    invoke-direct {v0, v1}, Lio/requery/sql/bc;-><init>(Lio/requery/sql/m;)V

    .line 50
    iget-object v1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->mode:Lio/requery/sql/TableCreationMode;

    sget-object v2, Lio/requery/sql/TableCreationMode;->DROP_CREATE:Lio/requery/sql/TableCreationMode;

    if-ne v1, v2, :cond_0

    .line 51
    iget-object v1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->mode:Lio/requery/sql/TableCreationMode;

    invoke-virtual {v0, v1}, Lio/requery/sql/bc;->a(Lio/requery/sql/TableCreationMode;)V

    goto :goto_0

    .line 53
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lio/requery/sql/bc;->getConnection()Ljava/sql/Connection;

    move-result-object v1
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 54
    :try_start_1
    invoke-interface {v1, v3}, Ljava/sql/Connection;->setAutoCommit(Z)V

    .line 55
    invoke-direct {p0, v1, v0}, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomSchemaUpdater;->upgrade(Ljava/sql/Connection;Lio/requery/sql/bc;)V

    .line 56
    invoke-interface {v1}, Ljava/sql/Connection;->commit()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_1

    .line 57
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

    .line 53
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_1
    if-eqz v1, :cond_3

    if-eqz v2, :cond_2

    .line 57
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

    .line 58
    new-instance v1, Lio/requery/sql/bk;

    invoke-direct {v1, v0}, Lio/requery/sql/bk;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
