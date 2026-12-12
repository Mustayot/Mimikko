.class public Ldef/ckm$a;
.super Ljava/lang/Object;
.source "MDC.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ckm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final key:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-object p1, p0, Ldef/ckm$a;->key:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ldef/ckm$1;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Ldef/ckm$a;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 81
    iget-object v0, p0, Ldef/ckm$a;->key:Ljava/lang/String;

    invoke-static {v0}, Ldef/ckm;->remove(Ljava/lang/String;)V

    return-void
.end method
