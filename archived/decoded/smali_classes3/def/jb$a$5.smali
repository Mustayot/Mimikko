.class final Ldef/jb$a$5;
.super Ljava/lang/Object;
.source "IntPredicate.java"

# interfaces
.implements Ldef/jb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jb$a;->a(Ldef/kb;Z)Ldef/jb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arH:Ldef/kb;

.field final synthetic art:Z


# direct methods
.method constructor <init>(Ldef/kb;Z)V
    .locals 0

    .line 112
    iput-object p1, p0, Ldef/jb$a$5;->arH:Ldef/kb;

    iput-boolean p2, p0, Ldef/jb$a$5;->art:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(I)Z
    .locals 1

    .line 117
    :try_start_0
    iget-object v0, p0, Ldef/jb$a$5;->arH:Ldef/kb;

    invoke-interface {v0, p1}, Ldef/kb;->test(I)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 119
    :catch_0
    iget-boolean p1, p0, Ldef/jb$a$5;->art:Z

    return p1
.end method
