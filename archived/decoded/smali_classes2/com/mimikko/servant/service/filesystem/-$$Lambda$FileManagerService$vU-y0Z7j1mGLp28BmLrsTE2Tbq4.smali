.class public final synthetic Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$vU-y0Z7j1mGLp28BmLrsTE2Tbq4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/service/filesystem/task/a;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/service/filesystem/task/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$vU-y0Z7j1mGLp28BmLrsTE2Tbq4;->f$0:Lcom/mimikko/servant/service/filesystem/task/a;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$vU-y0Z7j1mGLp28BmLrsTE2Tbq4;->f$0:Lcom/mimikko/servant/service/filesystem/task/a;

    check-cast p1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-static {v0, p1}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->lambda$vU-y0Z7j1mGLp28BmLrsTE2Tbq4(Lcom/mimikko/servant/service/filesystem/task/a;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Z

    move-result p1

    return p1
.end method
