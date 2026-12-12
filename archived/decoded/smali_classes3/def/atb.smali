.class public Ldef/atb;
.super Ljava/lang/Object;
.source "BasicLogHandler.java"


# static fields
.field protected static bGM:Ldef/atb;


# instance fields
.field protected bCO:Ljava/lang/Thread$UncaughtExceptionHandler;

.field protected c:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldef/atb;->c:Z

    return-void
.end method

.method public static b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    sget-object v0, Ldef/atb;->bGM:Ldef/atb;

    if-eqz v0, :cond_0

    sget-object v0, Ldef/atb;->bGM:Ldef/atb;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1, p1, p2}, Ldef/atb;->a(Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected a(Landroid/content/Context;Ldef/ast;Z)V
    .locals 0

    return-void
.end method

.method protected a(Ljava/lang/Throwable;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method protected b(Ldef/ast;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method
