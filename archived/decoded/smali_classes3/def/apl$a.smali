.class final Ldef/apl$a;
.super Ljava/lang/Object;
.source "LogProcessor.java"

# interfaces
.implements Ldef/aqn;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/apl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field private bCw:Ldef/apv;

.field private synthetic bCx:Ldef/apl;


# direct methods
.method constructor <init>(Ldef/apl;Ldef/apv;)V
    .locals 0

    iput-object p1, p0, Ldef/apl$a;->bCx:Ldef/apl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ldef/apl$a;->bCw:Ldef/apv;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Ldef/apl$a;->bCw:Ldef/apv;

    iget-object v1, p0, Ldef/apl$a;->bCx:Ldef/apl;

    invoke-virtual {v1}, Ldef/apl;->b()I

    move-result v1

    invoke-static {v1}, Ldef/atc;->ja(I)Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ldef/apv;->h(Ljava/lang/String;Ljava/lang/Class;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
