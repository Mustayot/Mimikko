.class Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource$1;
.super Ljava/lang/Object;
.source "CustomDatabaseSource.java"

# interfaces
.implements Ldef/bts;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;->onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bts<",
        "Ljava/lang/String;",
        "Landroid/database/Cursor;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;

.field final synthetic val$db:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource$1;->this$0:Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource$1;->val$db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 2

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource$1;->val$db:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 66
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/db/CustomDatabaseSource$1;->apply(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method
