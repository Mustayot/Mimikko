.class public interface abstract Ldef/cid;
.super Ljava/lang/Object;
.source "Database.java"


# virtual methods
.method public abstract aYi()Ljava/lang/Object;
.end method

.method public abstract beginTransaction()V
.end method

.method public abstract close()V
.end method

.method public abstract endTransaction()V
.end method

.method public abstract execSQL(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/database/SQLException;
        }
    .end annotation
.end method

.method public abstract execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/database/SQLException;
        }
    .end annotation
.end method

.method public abstract inTransaction()Z
.end method

.method public abstract isDbLockedByCurrentThread()Z
.end method

.method public abstract py(Ljava/lang/String;)Ldef/cif;
.end method

.method public abstract rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
.end method

.method public abstract setTransactionSuccessful()V
.end method
