.class public Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a;
.super Ljava/lang/Object;
.source "MediaController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/compressor/compression/MediaController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private bSH:Ljava/lang/String;

.field private bSI:Ljava/io/File;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a;->bSH:Ljava/lang/String;

    .line 99
    iput-object p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a;->bSI:Ljava/io/File;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/io/File;Lcom/mimikko/mimikkoui/compressor/compression/MediaController$1;)V
    .locals 0

    .line 92
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a;-><init>(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method public static h(Ljava/lang/String;Ljava/io/File;)V
    .locals 2

    .line 103
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a$1;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a$1;-><init>(Ljava/lang/String;Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 115
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 120
    invoke-static {}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->aab()Lcom/mimikko/mimikkoui/compressor/compression/MediaController;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a;->bSH:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a;->bSI:Ljava/io/File;

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->g(Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;

    return-void
.end method
