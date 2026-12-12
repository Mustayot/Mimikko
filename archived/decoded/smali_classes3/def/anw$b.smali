.class public Ldef/anw$b;
.super Ljava/lang/Object;
.source "FileDownloadUrlConnection.java"

# interfaces
.implements Ldef/apb$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/anw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final bxe:Ldef/anw$a;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 131
    invoke-direct {p0, v0}, Ldef/anw$b;-><init>(Ldef/anw$a;)V

    return-void
.end method

.method public constructor <init>(Ldef/anw$a;)V
    .locals 0

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    iput-object p1, p0, Ldef/anw$b;->bxe:Ldef/anw$a;

    return-void
.end method


# virtual methods
.method public dv(Ljava/lang/String;)Ldef/anv;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    new-instance v0, Ldef/anw;

    iget-object v1, p0, Ldef/anw$b;->bxe:Ldef/anw$a;

    invoke-direct {v0, p1, v1}, Ldef/anw;-><init>(Ljava/lang/String;Ldef/anw$a;)V

    return-object v0
.end method

.method e(Ljava/net/URL;)Ldef/anv;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    new-instance v0, Ldef/anw;

    iget-object v1, p0, Ldef/anw$b;->bxe:Ldef/anw$a;

    invoke-direct {v0, p1, v1}, Ldef/anw;-><init>(Ljava/net/URL;Ldef/anw$a;)V

    return-object v0
.end method
