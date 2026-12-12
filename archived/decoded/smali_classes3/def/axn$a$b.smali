.class Ldef/axn$a$b;
.super Landroid/os/AsyncTask;
.source "MimikkoBackupManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/axn$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ldef/axm;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic ceQ:Ldef/axn$a;


# direct methods
.method constructor <init>(Ldef/axn$a;)V
    .locals 0

    .line 179
    iput-object p1, p0, Ldef/axn$a$b;->ceQ:Ldef/axn$a;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected a(Ldef/axm;)V
    .locals 1

    .line 188
    iget-object v0, p0, Ldef/axn$a$b;->ceQ:Ldef/axn$a;

    iput-object p1, v0, Ldef/axn$a;->ceB:Ldef/axm;

    .line 189
    iget-object p1, p0, Ldef/axn$a$b;->ceQ:Ldef/axn$a;

    iget-object p1, p1, Ldef/axn$a;->ceP:Ldef/axn$a$a;

    if-eqz p1, :cond_0

    .line 190
    iget-object p1, p0, Ldef/axn$a$b;->ceQ:Ldef/axn$a;

    iget-object p1, p1, Ldef/axn$a;->ceP:Ldef/axn$a$a;

    invoke-interface {p1}, Ldef/axn$a$a;->adT()V

    :cond_0
    return-void
.end method

.method protected varargs d([Ljava/lang/Void;)Ldef/axm;
    .locals 0

    .line 183
    iget-object p1, p0, Ldef/axn$a$b;->ceQ:Ldef/axn$a;

    iget-object p1, p1, Ldef/axn$a;->ceO:Ldef/axn;

    iget-object p1, p1, Ldef/axn;->ceN:Ldef/axl;

    invoke-virtual {p1}, Ldef/axl;->ago()Ldef/axm;

    move-result-object p1

    return-object p1
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 179
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ldef/axn$a$b;->d([Ljava/lang/Void;)Ldef/axm;

    move-result-object p1

    return-object p1
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 179
    check-cast p1, Ldef/axm;

    invoke-virtual {p0, p1}, Ldef/axn$a$b;->a(Ldef/axm;)V

    return-void
.end method
