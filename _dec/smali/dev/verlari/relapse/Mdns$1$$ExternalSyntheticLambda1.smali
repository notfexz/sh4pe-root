.class public final synthetic Ldev/verlari/relapse/Mdns$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/verlari/relapse/Mdns;


# direct methods
.method public synthetic constructor <init>(Ldev/verlari/relapse/Mdns;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/Mdns$1$$ExternalSyntheticLambda1;->f$0:Ldev/verlari/relapse/Mdns;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Ldev/verlari/relapse/Mdns$1$$ExternalSyntheticLambda1;->f$0:Ldev/verlari/relapse/Mdns;

    invoke-static {v0}, Ldev/verlari/relapse/Mdns$1;->lambda$onResolveFailed$0(Ldev/verlari/relapse/Mdns;)V

    return-void
.end method
