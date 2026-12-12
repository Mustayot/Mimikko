.class public final synthetic Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$Wdpn0jjB60uIy_TONCHQR3z6Axw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$Wdpn0jjB60uIy_TONCHQR3z6Axw;->f$0:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lcom/mimikko/servant/service/filesystem/-$$Lambda$FileManagerService$Wdpn0jjB60uIy_TONCHQR3z6Axw;->f$0:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    check-cast p1, Lcom/mimikko/servant/service/filesystem/task/a;

    invoke-static {v0, p1}, Lcom/mimikko/servant/service/filesystem/FileManagerService;->lambda$Wdpn0jjB60uIy_TONCHQR3z6Axw(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/service/filesystem/task/a;)Z

    move-result p1

    return p1
.end method
