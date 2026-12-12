.class final Ldef/jr$a$6;
.super Ljava/lang/Object;
.source "Predicate.java"

# interfaces
.implements Ldef/jr;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jr$a;->a(Ldef/kh;Z)Ldef/jr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/jr<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic arW:Ldef/kh;

.field final synthetic art:Z


# direct methods
.method constructor <init>(Ldef/kh;Z)V
    .locals 0

    .line 132
    iput-object p1, p0, Ldef/jr$a$6;->arW:Ldef/kh;

    iput-boolean p2, p0, Ldef/jr$a$6;->art:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 137
    :try_start_0
    iget-object v0, p0, Ldef/jr$a$6;->arW:Ldef/kh;

    invoke-interface {v0, p1}, Ldef/kh;->test(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 139
    :catch_0
    iget-boolean p1, p0, Ldef/jr$a$6;->art:Z

    return p1
.end method
