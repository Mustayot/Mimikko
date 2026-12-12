.class public final synthetic Lcom/mimikko/servant/function/debug/-$$Lambda$a$AwkDrIaHyfh6gCv0G_8HKUQDZ6E;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Landroid/content/Context;

.field private final synthetic f$1:Ljava/io/File;

.field private final synthetic f$2:Ljava/lang/String;

.field private final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$a$AwkDrIaHyfh6gCv0G_8HKUQDZ6E;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$a$AwkDrIaHyfh6gCv0G_8HKUQDZ6E;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$a$AwkDrIaHyfh6gCv0G_8HKUQDZ6E;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$a$AwkDrIaHyfh6gCv0G_8HKUQDZ6E;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$a$AwkDrIaHyfh6gCv0G_8HKUQDZ6E;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$a$AwkDrIaHyfh6gCv0G_8HKUQDZ6E;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$a$AwkDrIaHyfh6gCv0G_8HKUQDZ6E;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/mimikko/servant/function/debug/-$$Lambda$a$AwkDrIaHyfh6gCv0G_8HKUQDZ6E;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/mimikko/servant/function/debug/a;->lambda$AwkDrIaHyfh6gCv0G_8HKUQDZ6E(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
