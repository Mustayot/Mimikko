.class public Lcom/android/launcher3/j$f;
.super Lcom/android/launcher3/f$f;
.source "DefaultLayoutParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "f"
.end annotation


# instance fields
.field final synthetic uQ:Lcom/android/launcher3/j;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/j;Landroid/content/res/Resources;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcom/android/launcher3/j$f;->uQ:Lcom/android/launcher3/j;

    .line 184
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/f$f;-><init>(Lcom/android/launcher3/f;Landroid/content/res/Resources;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Landroid/content/res/XmlResourceParser;)J
    .locals 2

    .line 181
    invoke-super {p0, p1}, Lcom/android/launcher3/f$f;->a(Landroid/content/res/XmlResourceParser;)J

    move-result-wide v0

    return-wide v0
.end method

.method protected c(Landroid/content/res/XmlResourceParser;)Landroid/content/Intent;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "uri"

    .line 191
    invoke-static {p1, v1}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x0

    .line 192
    :try_start_1
    invoke-static {p1, v1}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1
    :try_end_1
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_1} :catch_1

    return-object v1

    :catch_0
    move-object p1, v0

    :catch_1
    const-string v1, "DefaultLayoutParser"

    .line 194
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Shortcut has malformed uri: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method
