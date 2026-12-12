.class final Ldef/in$a$5;
.super Ljava/lang/Object;
.source "DoublePredicate.java"

# interfaces
.implements Ldef/in;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/in$a;->a(Ldef/jw;Z)Ldef/in;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic ars:Ldef/jw;

.field final synthetic art:Z


# direct methods
.method constructor <init>(Ldef/jw;Z)V
    .locals 0

    .line 115
    iput-object p1, p0, Ldef/in$a$5;->ars:Ldef/jw;

    iput-boolean p2, p0, Ldef/in$a$5;->art:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(D)Z
    .locals 1

    .line 120
    :try_start_0
    iget-object v0, p0, Ldef/in$a$5;->ars:Ldef/jw;

    invoke-interface {v0, p1, p2}, Ldef/jw;->test(D)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 122
    :catch_0
    iget-boolean p1, p0, Ldef/in$a$5;->art:Z

    return p1
.end method
