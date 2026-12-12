.class Ldef/bpn$4;
.super Ljava/lang/Object;
.source "SqliteMetaData.java"

# interfaces
.implements Ldef/bts;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bpn;->getTables(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Ljava/sql/ResultSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bts<",
        "Landroid/database/Cursor;",
        "Ljava/sql/ResultSet;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dDQ:Ldef/bpn;


# direct methods
.method constructor <init>(Ldef/bpn;)V
    .locals 0

    .line 472
    iput-object p1, p0, Ldef/bpn$4;->dDQ:Ldef/bpn;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 472
    check-cast p1, Landroid/database/Cursor;

    invoke-virtual {p0, p1}, Ldef/bpn$4;->i(Landroid/database/Cursor;)Ljava/sql/ResultSet;

    move-result-object p1

    return-object p1
.end method

.method public i(Landroid/database/Cursor;)Ljava/sql/ResultSet;
    .locals 3

    .line 475
    new-instance v0, Ldef/bpg;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, p1, v2}, Ldef/bpg;-><init>(Ljava/sql/Statement;Landroid/database/Cursor;Z)V

    return-object v0
.end method
