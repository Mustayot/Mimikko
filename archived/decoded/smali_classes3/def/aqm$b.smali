.class public final Ldef/aqm$b;
.super Ljava/lang/Object;
.source "DiskLruCache.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aqm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field private final bDd:[Ljava/io/InputStream;


# direct methods
.method private constructor <init>(Ldef/aqm;Ljava/lang/String;J[Ljava/io/InputStream;[J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p5, p0, Ldef/aqm$b;->bDd:[Ljava/io/InputStream;

    return-void
.end method

.method synthetic constructor <init>(Ldef/aqm;Ljava/lang/String;J[Ljava/io/InputStream;[JB)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Ldef/aqm$b;-><init>(Ldef/aqm;Ljava/lang/String;J[Ljava/io/InputStream;[J)V

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 4

    iget-object v0, p0, Ldef/aqm$b;->bDd:[Ljava/io/InputStream;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-static {v3}, Ldef/aqp;->a(Ljava/io/Closeable;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final iX(I)Ljava/io/InputStream;
    .locals 1

    iget-object p1, p0, Ldef/aqm$b;->bDd:[Ljava/io/InputStream;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    return-object p1
.end method
