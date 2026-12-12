.class public Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;
.super Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;
.source "FileManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/service/filesystem/FileManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "FileTaskReceiver"
.end annotation


# instance fields
.field private djq:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ldef/bld;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic djr:Lcom/mimikko/servant/service/filesystem/FileManagerService;


# direct methods
.method public constructor <init>(Lcom/mimikko/servant/service/filesystem/FileManagerService;)V
    .locals 0

    .line 245
    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;->djr:Lcom/mimikko/servant/service/filesystem/FileManagerService;

    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;-><init>()V

    .line 247
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;->djq:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 3

    .line 251
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object v0

    .line 252
    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->COMPLETE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-eq v0, v1, :cond_2

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ERROR:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-eq v0, v1, :cond_2

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->CANCEL:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-ne v0, v1, :cond_0

    goto :goto_1

    .line 259
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;->djq:Landroid/util/SparseArray;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    if-gez v0, :cond_1

    .line 260
    new-instance v0, Ldef/bld;

    invoke-direct {v0, p1, p2}, Ldef/bld;-><init>(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    .line 261
    iget-object v1, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;->djq:Landroid/util/SparseArray;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getId()I

    move-result v2

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_0

    .line 263
    :cond_1
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;->djq:Landroid/util/SparseArray;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bld;

    .line 265
    :goto_0
    invoke-virtual {v0, p1, p2}, Ldef/bld;->f(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    goto :goto_2

    .line 255
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;->djr:Lcom/mimikko/servant/service/filesystem/FileManagerService;

    invoke-virtual {p1, p2}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->e(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    .line 256
    invoke-virtual {p0, p2}, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;->f(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    :goto_2
    return-void
.end method

.method public f(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 2

    .line 271
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;->djq:Landroid/util/SparseArray;

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bld;

    if-eqz v0, :cond_0

    .line 273
    invoke-virtual {v0, p1}, Ldef/bld;->h(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    .line 274
    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/FileManagerService$FileTaskReceiver;->djq:Landroid/util/SparseArray;

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getId()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    :cond_0
    return-void
.end method
