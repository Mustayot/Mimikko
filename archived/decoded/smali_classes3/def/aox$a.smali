.class public Ldef/aox$a;
.super Ljava/lang/Object;
.source "FileDownloadRandomAccessFile.java"

# interfaces
.implements Ldef/apb$e;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public M(Ljava/io/File;)Ldef/aow;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    new-instance v0, Ldef/aox;

    invoke-direct {v0, p1}, Ldef/aox;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method public Vu()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
