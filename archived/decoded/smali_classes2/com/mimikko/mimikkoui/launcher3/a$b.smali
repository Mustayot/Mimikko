.class public Lcom/mimikko/mimikkoui/launcher3/a$b;
.super Ljava/lang/Object;
.source "MimikkoLayoutParser.java"

# interfaces
.implements Lcom/android/launcher3/f$g;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "b"
.end annotation


# instance fields
.field final synthetic cks:Lcom/mimikko/mimikkoui/launcher3/a;

.field private final ckt:Lcom/android/launcher3/f$c;


# direct methods
.method protected constructor <init>(Lcom/mimikko/mimikkoui/launcher3/a;)V
    .locals 1

    .line 62
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/a$b;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance p1, Lcom/android/launcher3/f$c;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/a$b;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-direct {p1, v0}, Lcom/android/launcher3/f$c;-><init>(Lcom/android/launcher3/f;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/a$b;->ckt:Lcom/android/launcher3/f$c;

    return-void
.end method


# virtual methods
.method public a(Landroid/content/res/XmlResourceParser;)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    new-instance v0, Landroid/content/ContentValues;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/a$b;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/a;->a(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/ContentValues;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/ContentValues;-><init>(Landroid/content/ContentValues;)V

    .line 71
    :goto_0
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 76
    :cond_0
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "folder"

    .line 77
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 78
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/a$b;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/a;->b(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/ContentValues;

    move-result-object v1

    const-string v2, "container"

    const/16 v3, -0x64

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 79
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/a$b;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/a;->d(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/ContentValues;

    move-result-object v1

    const-string v2, "cellX"

    const-string v3, "x"

    .line 80
    invoke-static {p1, v3}, Lcom/mimikko/mimikkoui/launcher3/a;->b(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/a$b;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-static {v4}, Lcom/mimikko/mimikkoui/launcher3/a;->c(Lcom/mimikko/mimikkoui/launcher3/a;)I

    move-result v4

    invoke-static {v3, v4}, Lcom/mimikko/mimikkoui/launcher3/a;->y(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 79
    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/a$b;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/a;->f(Lcom/mimikko/mimikkoui/launcher3/a;)Landroid/content/ContentValues;

    move-result-object v1

    const-string v2, "cellY"

    const-string v3, "y"

    .line 82
    invoke-static {p1, v3}, Lcom/mimikko/mimikkoui/launcher3/a;->c(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/a$b;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-static {v4}, Lcom/mimikko/mimikkoui/launcher3/a;->e(Lcom/mimikko/mimikkoui/launcher3/a;)I

    move-result v4

    invoke-static {v3, v4}, Lcom/mimikko/mimikkoui/launcher3/a;->z(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 81
    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/a$b;->ckt:Lcom/android/launcher3/f$c;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/f$c;->a(Landroid/content/res/XmlResourceParser;)J

    goto :goto_1

    :cond_1
    const-string v2, "MimikkoLayoutParser"

    .line 86
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Fallback groups can contain only favorites, found "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    :goto_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/a$b;->cks:Lcom/mimikko/mimikkoui/launcher3/a;

    invoke-static {v1, v0}, Lcom/mimikko/mimikkoui/launcher3/a;->a(Lcom/mimikko/mimikkoui/launcher3/a;Landroid/content/ContentValues;)Landroid/content/ContentValues;

    goto :goto_0

    :cond_2
    const-wide/16 v0, 0x1

    return-wide v0
.end method
