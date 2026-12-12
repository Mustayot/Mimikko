.class public final Lcom/liulishuo/filedownloader/message/c$a;
.super Ljava/lang/Object;
.source "MessageSnapshotFlow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/liulishuo/filedownloader/message/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field private static final bzK:Lcom/liulishuo/filedownloader/message/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    new-instance v0, Lcom/liulishuo/filedownloader/message/c;

    invoke-direct {v0}, Lcom/liulishuo/filedownloader/message/c;-><init>()V

    sput-object v0, Lcom/liulishuo/filedownloader/message/c$a;->bzK:Lcom/liulishuo/filedownloader/message/c;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic UG()Lcom/liulishuo/filedownloader/message/c;
    .locals 1

    .line 29
    sget-object v0, Lcom/liulishuo/filedownloader/message/c$a;->bzK:Lcom/liulishuo/filedownloader/message/c;

    return-object v0
.end method
