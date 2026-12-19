.class public final synthetic Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda102;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/verlari/relapse/MainActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ldev/verlari/relapse/MainActivity;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda102;->f$0:Ldev/verlari/relapse/MainActivity;

    iput-boolean p2, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda102;->f$1:Z

    iput-object p3, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda102;->f$2:Ljava/lang/String;

    iput-object p4, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda102;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda102;->f$0:Ldev/verlari/relapse/MainActivity;

    iget-boolean v1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda102;->f$1:Z

    iget-object v2, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda102;->f$2:Ljava/lang/String;

    iget-object v3, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda102;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Ldev/verlari/relapse/MainActivity;->lambda$pullPrompt$214$dev-verlari-relapse-MainActivity(ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
