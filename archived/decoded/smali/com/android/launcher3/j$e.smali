.class public Lcom/android/launcher3/j$e;
.super Ljava/lang/Object;
.source "DefaultLayoutParser.java"

# interfaces
.implements Lcom/android/launcher3/f$g;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field final synthetic uQ:Lcom/android/launcher3/j;

.field private final uR:Lcom/android/launcher3/j$a;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/j;)V
    .locals 1

    .line 203
    iput-object p1, p0, Lcom/android/launcher3/j$e;->uQ:Lcom/android/launcher3/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 205
    new-instance p1, Lcom/android/launcher3/j$a;

    iget-object v0, p0, Lcom/android/launcher3/j$e;->uQ:Lcom/android/launcher3/j;

    invoke-direct {p1, v0}, Lcom/android/launcher3/j$a;-><init>(Lcom/android/launcher3/j;)V

    iput-object p1, p0, Lcom/android/launcher3/j$e;->uR:Lcom/android/launcher3/j$a;

    return-void
.end method


# virtual methods
.method public a(Landroid/content/res/XmlResourceParser;)J
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 210
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v0

    const-wide/16 v1, -0x1

    move-wide v3, v1

    .line 213
    :cond_0
    :goto_0
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_2

    .line 214
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v6

    if-le v6, v0, :cond_1

    goto :goto_1

    :cond_1
    return-wide v3

    :cond_2
    :goto_1
    const/4 v6, 0x2

    if-ne v5, v6, :cond_0

    cmp-long v5, v3, v1

    if-lez v5, :cond_3

    goto :goto_0

    .line 218
    :cond_3
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "favorite"

    .line 219
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 220
    iget-object v3, p0, Lcom/android/launcher3/j$e;->uR:Lcom/android/launcher3/j$a;

    invoke-virtual {v3, p1}, Lcom/android/launcher3/j$a;->a(Landroid/content/res/XmlResourceParser;)J

    move-result-wide v3

    goto :goto_0

    :cond_4
    const-string v6, "DefaultLayoutParser"

    .line 222
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Fallback groups can contain only favorites, found "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
