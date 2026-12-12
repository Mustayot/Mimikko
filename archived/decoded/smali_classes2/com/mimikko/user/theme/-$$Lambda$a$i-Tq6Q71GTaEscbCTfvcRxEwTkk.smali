.class public final synthetic Lcom/mimikko/user/theme/-$$Lambda$a$i-Tq6Q71GTaEscbCTfvcRxEwTkk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ljava/lang/String;

.field private final synthetic f$1:Ljava/io/File;

.field private final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/io/File;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/theme/-$$Lambda$a$i-Tq6Q71GTaEscbCTfvcRxEwTkk;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/mimikko/user/theme/-$$Lambda$a$i-Tq6Q71GTaEscbCTfvcRxEwTkk;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/mimikko/user/theme/-$$Lambda$a$i-Tq6Q71GTaEscbCTfvcRxEwTkk;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lcom/mimikko/user/theme/-$$Lambda$a$i-Tq6Q71GTaEscbCTfvcRxEwTkk;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/mimikko/user/theme/-$$Lambda$a$i-Tq6Q71GTaEscbCTfvcRxEwTkk;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/mimikko/user/theme/-$$Lambda$a$i-Tq6Q71GTaEscbCTfvcRxEwTkk;->f$2:Landroid/content/Context;

    check-cast p1, Lcom/mimikko/common/bean/d;

    invoke-static {v0, v1, v2, p1}, Lcom/mimikko/user/theme/a;->lambda$i-Tq6Q71GTaEscbCTfvcRxEwTkk(Ljava/lang/String;Ljava/io/File;Landroid/content/Context;Lcom/mimikko/common/bean/d;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method
