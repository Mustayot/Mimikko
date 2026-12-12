.class public Lio/requery/sql/bi;
.super Lio/requery/w;
.source "StatementExecutionException.java"


# static fields
.field private static dKc:Z


# instance fields
.field private final sql:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "java.vendor"

    .line 34
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Android"

    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lio/requery/sql/bi;->dKc:Z

    return-void
.end method

.method constructor <init>(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 2

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Exception executing statement: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lio/requery/w;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 59
    iput-object p2, p0, Lio/requery/sql/bi;->sql:Ljava/lang/String;

    return-void
.end method

.method private a(Ljava/lang/AutoCloseable;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 69
    :try_start_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 71
    sget-boolean v0, Lio/requery/sql/bi;->dKc:Z

    if-eqz v0, :cond_0

    .line 72
    invoke-virtual {p0, p1}, Lio/requery/sql/bi;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method static closing(Ljava/sql/Statement;Ljava/lang/Throwable;Ljava/lang/String;)Lio/requery/sql/bi;
    .locals 2

    .line 39
    new-instance v0, Lio/requery/sql/bi;

    invoke-direct {v0, p1, p2}, Lio/requery/sql/bi;-><init>(Ljava/lang/Throwable;Ljava/lang/String;)V

    if-eqz p0, :cond_1

    const/4 p1, 0x0

    .line 43
    :try_start_0
    invoke-interface {p0}, Ljava/sql/Statement;->getConnection()Ljava/sql/Connection;

    move-result-object p2
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    move-object p1, p2

    goto :goto_0

    :catch_0
    move-exception p2

    .line 45
    sget-boolean v1, Lio/requery/sql/bi;->dKc:Z

    if-eqz v1, :cond_0

    .line 46
    invoke-virtual {v0, p2}, Lio/requery/sql/bi;->addSuppressed(Ljava/lang/Throwable;)V

    .line 49
    :cond_0
    :goto_0
    invoke-direct {v0, p0}, Lio/requery/sql/bi;->a(Ljava/lang/AutoCloseable;)V

    .line 50
    invoke-direct {v0, p1}, Lio/requery/sql/bi;->a(Ljava/lang/AutoCloseable;)V

    :cond_1
    return-object v0
.end method


# virtual methods
.method public getSql()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lio/requery/sql/bi;->sql:Ljava/lang/String;

    return-object v0
.end method
