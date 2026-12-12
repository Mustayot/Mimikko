.class final Ldef/atc$1;
.super Ljava/lang/Object;
.source "Log.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/atc;->a(Landroid/content/Context;Ldef/ast;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field private synthetic a:Landroid/content/Context;

.field private synthetic b:Ljava/lang/String;

.field private synthetic bCF:Ldef/ast;

.field private synthetic d:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ldef/ast;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Ldef/atc$1;->a:Landroid/content/Context;

    iput-object p2, p0, Ldef/atc$1;->b:Ljava/lang/String;

    iput-object p3, p0, Ldef/atc$1;->bCF:Ldef/ast;

    iput-object p4, p0, Ldef/atc$1;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    :try_start_0
    iget-object v0, p0, Ldef/atc$1;->a:Landroid/content/Context;

    const/4 v0, 0x1

    invoke-static {v0}, Ldef/atc;->jc(I)Ldef/apl;

    move-result-object v1

    iget-object v0, p0, Ldef/atc$1;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v2, p0, Ldef/atc$1;->bCF:Ldef/ast;

    iget-object v3, p0, Ldef/atc$1;->a:Landroid/content/Context;

    new-instance v4, Ljava/lang/Throwable;

    const-string v0, "gpsstatistics"

    invoke-direct {v4, v0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Ldef/atc$1;->d:Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v7}, Ldef/apl;->a(Ldef/ast;Landroid/content/Context;Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Ldef/atc$1;->bCF:Ldef/ast;

    iget-object v3, p0, Ldef/atc$1;->a:Landroid/content/Context;

    iget-object v4, p0, Ldef/atc$1;->b:Ljava/lang/String;

    iget-object v5, p0, Ldef/atc$1;->d:Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v7}, Ldef/apl;->a(Ldef/ast;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method
