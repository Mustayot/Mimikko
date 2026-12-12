.class public final synthetic Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$-3Dk9yuStSyhzm9yUqjD9mBLrH8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/ij;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/service/filesystem/FileManagerService;

.field private final synthetic f$1:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/service/filesystem/FileManagerService;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$-3Dk9yuStSyhzm9yUqjD9mBLrH8;->f$0:Lcom/mimikko/servant/service/filesystem/FileManagerService;

    iput-object p2, p0, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$-3Dk9yuStSyhzm9yUqjD9mBLrH8;->f$1:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$-3Dk9yuStSyhzm9yUqjD9mBLrH8;->f$0:Lcom/mimikko/servant/service/filesystem/FileManagerService;

    iget-object v1, p0, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$-3Dk9yuStSyhzm9yUqjD9mBLrH8;->f$1:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    check-cast p1, Lcom/mimikko/servant/service/filesystem/task/a;

    invoke-static {v0, v1, p1}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->lambda$-3Dk9yuStSyhzm9yUqjD9mBLrH8(Lcom/mimikko/servant/service/filesystem/FileManagerService;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)V

    return-void
.end method
