.class final Ldef/jj$a$5;
.super Ljava/lang/Object;
.source "LongPredicate.java"

# interfaces
.implements Ldef/jj;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jj$a;->a(Ldef/kf;Z)Ldef/jj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arR:Ldef/kf;

.field final synthetic art:Z


# direct methods
.method constructor <init>(Ldef/kf;Z)V
    .locals 0

    .line 115
    iput-object p1, p0, Ldef/jj$a$5;->arR:Ldef/kf;

    iput-boolean p2, p0, Ldef/jj$a$5;->art:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(J)Z
    .locals 1

    .line 120
    :try_start_0
    iget-object v0, p0, Ldef/jj$a$5;->arR:Ldef/kf;

    invoke-interface {v0, p1, p2}, Ldef/kf;->test(J)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 122
    :catch_0
    iget-boolean p1, p0, Ldef/jj$a$5;->art:Z

    return p1
.end method
