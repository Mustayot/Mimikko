.class public final synthetic Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$C_8qFDuKB4I1XcG5y1pfHGUINh0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/function/choose/b$a;

.field private final synthetic f$1:Landroid/content/Context;

.field private final synthetic f$2:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/function/choose/b$a;Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$C_8qFDuKB4I1XcG5y1pfHGUINh0;->f$0:Lcom/mimikko/servant/function/choose/b$a;

    iput-object p2, p0, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$C_8qFDuKB4I1XcG5y1pfHGUINh0;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$C_8qFDuKB4I1XcG5y1pfHGUINh0;->f$2:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$C_8qFDuKB4I1XcG5y1pfHGUINh0;->f$0:Lcom/mimikko/servant/function/choose/b$a;

    iget-object v1, p0, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$C_8qFDuKB4I1XcG5y1pfHGUINh0;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$C_8qFDuKB4I1XcG5y1pfHGUINh0;->f$2:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    check-cast p1, Lcom/mimikko/servant/beans/ServantFileAction;

    invoke-static {v0, v1, v2, p1}, Lcom/mimikko/servant/function/choose/b$a;->lambda$C_8qFDuKB4I1XcG5y1pfHGUINh0(Lcom/mimikko/servant/function/choose/b$a;Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V

    return-void
.end method
