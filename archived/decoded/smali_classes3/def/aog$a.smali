.class public Ldef/aog$a;
.super Ljava/lang/Object;
.source "DownloadLaunchRunnable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private bwg:Ljava/lang/Boolean;

.field private bwh:Ljava/lang/Boolean;

.field private bxD:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

.field private bxZ:Lcom/liulishuo/filedownloader/model/FileDownloadModel;

.field private byA:Ljava/lang/Integer;

.field private byB:Ljava/lang/Integer;

.field private byd:Ldef/ano;

.field private byz:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1010
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Uh()Ldef/aog;
    .locals 11

    .line 1061
    iget-object v0, p0, Ldef/aog$a;->bxZ:Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aog$a;->byd:Ldef/ano;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aog$a;->byz:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aog$a;->byA:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aog$a;->bwg:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aog$a;->bwh:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aog$a;->byB:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 1068
    new-instance v0, Ldef/aog;

    iget-object v2, p0, Ldef/aog$a;->bxZ:Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    iget-object v3, p0, Ldef/aog$a;->bxD:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    iget-object v4, p0, Ldef/aog$a;->byd:Ldef/ano;

    iget-object v1, p0, Ldef/aog$a;->byz:Ljava/lang/Integer;

    .line 1069
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v1, p0, Ldef/aog$a;->byA:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget-object v1, p0, Ldef/aog$a;->bwg:Ljava/lang/Boolean;

    .line 1070
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    iget-object v1, p0, Ldef/aog$a;->bwh:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    iget-object v1, p0, Ldef/aog$a;->byB:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v9

    const/4 v10, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v10}, Ldef/aog;-><init>(Lcom/liulishuo/filedownloader/model/FileDownloadModel;Lcom/liulishuo/filedownloader/model/FileDownloadHeader;Ldef/ano;IIZZILdef/aog$1;)V

    return-object v0

    .line 1065
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public a(Ldef/ano;)Ldef/aog$a;
    .locals 0

    .line 1031
    iput-object p1, p0, Ldef/aog$a;->byd:Ldef/ano;

    return-object p0
.end method

.method public b(Lcom/liulishuo/filedownloader/model/FileDownloadHeader;)Ldef/aog$a;
    .locals 0

    .line 1026
    iput-object p1, p0, Ldef/aog$a;->bxD:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    return-object p0
.end method

.method public d(Ljava/lang/Boolean;)Ldef/aog$a;
    .locals 0

    .line 1046
    iput-object p1, p0, Ldef/aog$a;->bwg:Ljava/lang/Boolean;

    return-object p0
.end method

.method public e(Ljava/lang/Boolean;)Ldef/aog$a;
    .locals 0

    .line 1051
    iput-object p1, p0, Ldef/aog$a;->bwh:Ljava/lang/Boolean;

    return-object p0
.end method

.method public f(Lcom/liulishuo/filedownloader/model/FileDownloadModel;)Ldef/aog$a;
    .locals 0

    .line 1021
    iput-object p1, p0, Ldef/aog$a;->bxZ:Lcom/liulishuo/filedownloader/model/FileDownloadModel;

    return-object p0
.end method

.method public h(Ljava/lang/Integer;)Ldef/aog$a;
    .locals 0

    .line 1036
    iput-object p1, p0, Ldef/aog$a;->byz:Ljava/lang/Integer;

    return-object p0
.end method

.method public i(Ljava/lang/Integer;)Ldef/aog$a;
    .locals 0

    .line 1041
    iput-object p1, p0, Ldef/aog$a;->byA:Ljava/lang/Integer;

    return-object p0
.end method

.method public j(Ljava/lang/Integer;)Ldef/aog$a;
    .locals 0

    .line 1056
    iput-object p1, p0, Ldef/aog$a;->byB:Ljava/lang/Integer;

    return-object p0
.end method
