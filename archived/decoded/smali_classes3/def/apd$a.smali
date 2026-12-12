.class public Ldef/apd$a;
.super Ljava/lang/Object;
.source "FileDownloadProperties.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/apd;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final bBH:Ldef/apd;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 149
    new-instance v0, Ldef/apd;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/apd;-><init>(Ldef/apd$1;)V

    sput-object v0, Ldef/apd$a;->bBH:Ldef/apd;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic Vx()Ldef/apd;
    .locals 1

    .line 148
    sget-object v0, Ldef/apd$a;->bBH:Ldef/apd;

    return-object v0
.end method
