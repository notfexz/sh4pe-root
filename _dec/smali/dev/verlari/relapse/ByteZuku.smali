.class final Ldev/verlari/relapse/ByteZuku;
.super Ljava/lang/Object;
.source "ByteZuku.java"


# static fields
.field static final ACTIVITY:Ljava/lang/String; = "/moe.shizuku.manager.MainActivity"

.field static final BYTEZUKU:Ljava/lang/String; = "com.byteus.bytezuku"

.field static final DIR:Ljava/lang/String; = "/data/local/tmp/.relapse.bz"

.field static final STARTER:Ljava/lang/String; = "/data/local/tmp/.relapse.bz/shizuku_starter"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    return-void
.end method

.method static apkPaths(Ldev/verlari/relapse/Adb;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldev/verlari/relapse/Adb;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 232
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 234
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pm path "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p0

    iget-object p0, p0, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    .line 235
    const-string p1, "\\r?\\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_1

    aget-object v1, p0, p2

    .line 236
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 237
    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 238
    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 239
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 240
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 235
    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 245
    :cond_1
    goto :goto_1

    .line 244
    :catchall_0
    move-exception p0

    .line 246
    :goto_1
    return-object v0
.end method

.method static auto(Landroid/content/Context;Ldev/verlari/relapse/Adb;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 106
    invoke-static {p0}, Ldev/verlari/relapse/ByteZuku;->autoOn(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 107
    return-object v1

    .line 109
    :cond_0
    invoke-static {p1, p2}, Ldev/verlari/relapse/ByteZuku;->installed(Ldev/verlari/relapse/Adb;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 110
    if-nez v0, :cond_1

    .line 111
    return-object v1

    .line 113
    :cond_1
    invoke-static {p0, p1, p2, v0}, Ldev/verlari/relapse/ByteZuku;->start(Landroid/content/Context;Ldev/verlari/relapse/Adb;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 114
    const-string p1, "pid "

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ldev/verlari/relapse/ByteZuku;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ldev/verlari/relapse/ByteZuku;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " down"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static autoOn(Landroid/content/Context;)Z
    .locals 2

    .line 97
    const-string v0, "relapse"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 98
    const-string v0, "bytezuku_auto"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    .line 97
    return p0
.end method

.method static extract(Landroid/content/Context;Ljava/util/List;)Ljava/io/File;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/io/File;"
        }
    .end annotation

    .line 254
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 255
    nop

    .line 257
    :try_start_0
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 258
    :try_start_1
    const-string v0, "lib/arm64-v8a/libshizuku.so"

    invoke-virtual {v2, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0

    .line 259
    if-nez v0, :cond_0

    .line 260
    const-string v0, "lib/arm64/libshizuku.so"

    invoke-virtual {v2, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 262
    :cond_0
    if-nez v0, :cond_1

    .line 278
    nop

    .line 280
    :try_start_2
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 282
    :goto_1
    goto :goto_0

    .line 281
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 265
    :cond_1
    :try_start_3
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "shizuku_starter"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 266
    invoke-virtual {v2, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 267
    :try_start_4
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 268
    const/high16 v4, 0x10000

    :try_start_5
    new-array v4, v4, [B

    .line 270
    :goto_2
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_2

    .line 271
    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    .line 273
    :cond_2
    :try_start_6
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-eqz v0, :cond_3

    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 274
    :cond_3
    nop

    .line 278
    nop

    .line 280
    :try_start_8
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 282
    goto :goto_3

    .line 281
    :catchall_1
    move-exception p0

    .line 274
    :goto_3
    return-object v1

    .line 266
    :catchall_2
    move-exception v1

    :try_start_9
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v3

    :try_start_a
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :catchall_4
    move-exception v1

    if-eqz v0, :cond_4

    :try_start_b
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v0

    :try_start_c
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_5
    throw v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 275
    :catchall_6
    move-exception v0

    move-object v1, v2

    goto :goto_6

    :catchall_7
    move-exception v0

    .line 278
    :goto_6
    if-eqz v1, :cond_5

    .line 280
    :try_start_d
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    .line 282
    :goto_7
    goto :goto_8

    .line 281
    :catchall_8
    move-exception v0

    goto :goto_7

    .line 285
    :cond_5
    :goto_8
    goto :goto_0

    .line 286
    :cond_6
    return-object v1
.end method

.method static firstLine(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 299
    const/16 v0, 0xd

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 300
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p0, v2

    .line 301
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 302
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 303
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v0, 0x78

    if-le p0, v0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v0, 0x75

    invoke-virtual {v3, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_0
    return-object v3

    .line 300
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 306
    :cond_2
    const-string p0, ""

    return-object p0
.end method

.method static firstWord(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 290
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 291
    :goto_0
    const/4 v0, 0x0

    move v1, v0

    .line 292
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-nez v2, :cond_1

    .line 293
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 295
    :cond_1
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static installed(Ldev/verlari/relapse/Adb;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 43
    const-string v0, "com.byteus.bytezuku"

    const/4 v1, 0x0

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    .line 47
    :cond_0
    :try_start_0
    const-string v2, "pm list packages com.byteus.bytezuku"

    invoke-virtual {p0, p1, v2}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p0

    iget-object p0, p0, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    .line 48
    const-string p1, "\\r?\\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_3

    aget-object v3, p0, v2

    .line 49
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 50
    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 51
    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 53
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_2

    .line 54
    return-object v0

    .line 48
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 58
    :cond_3
    goto :goto_1

    .line 57
    :catchall_0
    move-exception p0

    .line 59
    :goto_1
    return-object v1

    .line 44
    :cond_4
    :goto_2
    return-object v1
.end method

.method static killServer(Ldev/verlari/relapse/Adb;Ljava/lang/String;)V
    .locals 1

    .line 204
    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 208
    :cond_0
    :try_start_0
    const-string v0, "killall shizuku_server 2>/dev/null; killall bytezuku_server 2>/dev/null; true"

    invoke-virtual {p0, p1, v0}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 211
    goto :goto_0

    .line 210
    :catchall_0
    move-exception v0

    .line 213
    :goto_0
    :try_start_1
    const-string v0, "/data/local/tmp/su -c \'killall shizuku_server 2>/dev/null; killall bytezuku_server 2>/dev/null; true\'"

    invoke-virtual {p0, p1, v0}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 216
    goto :goto_1

    .line 215
    :catchall_1
    move-exception p0

    .line 217
    :goto_1
    return-void

    .line 205
    :cond_1
    :goto_2
    return-void
.end method

.method static label(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    const-string p0, "BYTEZUKU"

    return-object p0
.end method

.method static open(Ldev/verlari/relapse/Adb;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 220
    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "am start -n "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "/moe.shizuku.manager.MainActivity"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p0

    iget-object p0, p0, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 225
    :catchall_0
    move-exception p0

    .line 226
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 221
    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method static pid(Ldev/verlari/relapse/Adb;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 82
    const-string v0, ""

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 86
    :cond_0
    :try_start_0
    const-string v1, "pidof shizuku_server 2>/dev/null"

    invoke-virtual {p0, p1, v1}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object v1

    iget-object v1, v1, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 87
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 88
    const-string v1, "pidof bytezuku_server 2>/dev/null"

    invoke-virtual {p0, p1, v1}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p0

    iget-object p0, p0, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 90
    :cond_1
    invoke-static {v1}, Ldev/verlari/relapse/ByteZuku;->firstWord(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 91
    :catchall_0
    move-exception p0

    .line 92
    return-object v0

    .line 83
    :cond_2
    :goto_0
    return-object v0
.end method

.method static sleep(J)V
    .locals 0

    .line 311
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 314
    goto :goto_0

    .line 312
    :catch_0
    move-exception p0

    .line 313
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 315
    :goto_0
    return-void
.end method

.method static start(Landroid/content/Context;Ldev/verlari/relapse/Adb;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 119
    invoke-static {p1, p2}, Ldev/verlari/relapse/ByteZuku;->installed(Ldev/verlari/relapse/Adb;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 120
    if-nez v0, :cond_0

    .line 121
    const-string p0, "ByteZuku is not installed (com.byteus.bytezuku)"

    return-object p0

    .line 123
    :cond_0
    invoke-static {p0, p1, p2, v0}, Ldev/verlari/relapse/ByteZuku;->start(Landroid/content/Context;Ldev/verlari/relapse/Adb;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static start(Landroid/content/Context;Ldev/verlari/relapse/Adb;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 131
    if-eqz p1, :cond_9

    if-eqz p2, :cond_9

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 134
    :cond_0
    invoke-static {p1, p2}, Ldev/verlari/relapse/ByteZuku;->pid(Ldev/verlari/relapse/Adb;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 135
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, "pid "

    if-nez v1, :cond_1

    .line 136
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 139
    :cond_1
    invoke-static {p1, p2, p3}, Ldev/verlari/relapse/ByteZuku;->apkPaths(Ldev/verlari/relapse/Adb;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 140
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 141
    const-string p0, "cannot read ByteZuku\'s APK path"

    return-object p0

    .line 143
    :cond_2
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 145
    invoke-static {p0, v0}, Ldev/verlari/relapse/ByteZuku;->extract(Landroid/content/Context;Ljava/util/List;)Ljava/io/File;

    move-result-object p0

    .line 146
    if-eqz p0, :cond_4

    .line 148
    :try_start_0
    const-string p3, "mkdir -p /data/local/tmp/.relapse.bz && chmod 755 /data/local/tmp/.relapse.bz"

    invoke-virtual {p1, p2, p3}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    .line 149
    const-string p3, "/data/local/tmp/.relapse.bz/shizuku_starter.new"

    invoke-virtual {p1, p2, p0, p3}, Ldev/verlari/relapse/Adb;->push(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p0

    .line 150
    iget p0, p0, Ldev/verlari/relapse/Adb$Res;->code:I

    if-eqz p0, :cond_3

    .line 151
    const-string p0, "could not push the starter"

    return-object p0

    .line 156
    :cond_3
    const-string p0, "chmod 755 /data/local/tmp/.relapse.bz/shizuku_starter.new && mv -f /data/local/tmp/.relapse.bz/shizuku_starter.new /data/local/tmp/.relapse.bz/shizuku_starter && chmod 755 /data/local/tmp/.relapse.bz/shizuku_starter"

    invoke-virtual {p1, p2, p0}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 160
    nop

    .line 161
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "/data/local/tmp/.relapse.bz/shizuku_starter --apk="

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 158
    :catchall_0
    move-exception p0

    .line 159
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "could not push the starter: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 165
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "/storage/emulated/0/Android/data/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "/start.sh"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 166
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "test -f "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " && echo yes"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p3

    iget-object p3, p3, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    .line 167
    const-string v0, "yes"

    invoke-virtual {p3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_5

    .line 168
    const-string p0, "ByteZuku\'s APK has no arm64 starter"

    return-object p0

    .line 170
    :cond_5
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "sh "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, " --apk="

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 179
    :goto_0
    :try_start_1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, " 2>&1"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p0

    iget-object p0, p0, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 182
    nop

    .line 185
    nop

    :goto_1
    const/16 p3, 0xf

    if-ge v1, p3, :cond_7

    .line 186
    const-wide/16 v3, 0x190

    invoke-static {v3, v4}, Ldev/verlari/relapse/ByteZuku;->sleep(J)V

    .line 187
    invoke-static {p1, p2}, Ldev/verlari/relapse/ByteZuku;->pid(Ldev/verlari/relapse/Adb;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 188
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 189
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 185
    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 192
    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "server did not stay up"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_8

    const-string p0, ""

    goto :goto_2

    :cond_8
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " \u2014 "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p0}, Ldev/verlari/relapse/ByteZuku;->firstLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_2
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 180
    :catchall_1
    move-exception p0

    .line 181
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "starter failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 132
    :cond_9
    :goto_3
    const-string p0, "no adb shell"

    return-object p0
.end method

.method static stop(Ldev/verlari/relapse/Adb;Ljava/lang/String;)V
    .locals 0

    .line 196
    invoke-static {p0, p1}, Ldev/verlari/relapse/ByteZuku;->killServer(Ldev/verlari/relapse/Adb;Ljava/lang/String;)V

    .line 197
    return-void
.end method

.method static version(Ldev/verlari/relapse/Adb;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 67
    const-string v0, ""

    if-nez p2, :cond_0

    .line 68
    return-object v0

    .line 71
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dumpsys package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " 2>/dev/null | grep -m1 versionName"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ldev/verlari/relapse/Adb;->shell(Ljava/lang/String;Ljava/lang/String;)Ldev/verlari/relapse/Adb$Res;

    move-result-object p0

    iget-object p0, p0, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    .line 72
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 73
    const/16 p1, 0x3d

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    .line 74
    if-ltz p1, :cond_1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v0

    .line 75
    :catchall_0
    move-exception p0

    .line 76
    return-object v0
.end method
