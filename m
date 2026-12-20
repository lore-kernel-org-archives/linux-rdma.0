Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765258;
	b=J3c0h+YbK2U/xmTxJG84fjuEKq2SvXyNOkZIHuixUgsXX5m5ZIHBq2witDvgrijL0kzg
	 W6VKxr+3qotW0yGXubtNWgAJ26ax49bun4kpdWUI7NguCmyzO3HC/A3CUgXH+YJ3S+B/1
	 CmzzUVzjcCxu3obVYp8KxyoNW2BNV4ryKBysVb29iKSXqf6hMdNSkRXyGaPXUSSMGYDMV
	 sF8HET6bGsKFQiTPYswjSvFsZbHYWtvK3pOQw0lqD1553uowpIhzgPXyo7+f+2djLrY7x
	 5eRZuzbs08sbXAgRSGm9GcKeOVixBbBpTNePgtXYPX1iPysogLCFl/0tuAABav2id9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7icwzdrXVSPoSdmG/w0A7oBWmkfd+fgBKK/7W1x1uhc=;
	b=HTI3O+re9CfkS/c/BzZngFs9uRWVB4w0IQ7+qLwAksGm8GNjmM3QA0KU0gM8ljETjBSW
	 P4ufYnDhQb+Z6K1hvIG2gXjCmW/DZJL4DPh8TIrKbSg6zWiGRm2fXBzFnVWGQW1k4tXMu
	 ZtB1/iKrPz4aVPG4u5pgGhvELEwcpjIGpBnWeGLlP/XTqHUYlC4h7usvOm6lWY9IR7x3o
	 6GZULOhjxayg2U8azeBrLYwUKpy9lSoQDxnIwF8vqMz2ws/i/JINnxDod3+DNql3t9tBY
	 bexhaXQQ8DPvC56vpPbbL0aLBWlVKILc1KI8dCW+m/sMk8Frivxkey0ULYoE02yIJ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REVPwmZk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF25606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 11:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REVPwmZk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 587DE1F000D9;
	Sun, 20 Dec 2026 11:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765258;
	bh=7icwzdrXVSPoSdmG/w0A7oBWmkfd+fgBKK/7W1x1uhc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=REVPwmZk9B4K5m8npDfwmL0zCqgktRPIE3RC+1MK/Es7ZUR8rPUWLTM7UUIakewuM
	 uKZpbcLv853wgnPooebcLFMb4RyGwmuDWXcpRshTwetPN8x75jyB1FtC+zVmlpdDoW
	 WMAIP/hrx6/JoROzdj11rVwo7FceI4cAkgD7+sUNSSkAvOG6aHYmoMoMtYTNm2FtB0
	 PAna1SHWed1+ce8YGMpo8q4ng+GXbGcWwFCnT16RzIPx4pGvBoRzZFHkNm/fqeYp5j
	 df5YiDmyH9/Z+gdJx/I7ZwAeP/WiA0ngU07Lk8NKhHIhSN+aa767DPA3sTEpPgeVLd
	 eOpoccA3A9vvA==
Message-ID: <sashiko-outbox-280295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 2/3] RDMA/siw: create device and CM sockets in
 the netdev netns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <043d9b3ca3ab1653776648d1eb78e760c3b95efd.1797764032.git.geliang@kernel.org>
References: <cover.1797764032.git.geliang@kernel.org>
 <043d9b3ca3ab1653776648d1eb78e760c3b95efd.1797764032.git.geliang@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 11:14:17 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Critical] RDMA/siw: cross-netns TCP listen escape and conflict in
  siw_create_listen()
- [High] RDMA/siw: siw_connect() creates socket in init_net in shared
  netns mode
- [High] RDMA/siw: sock_create_kern() sockets outlive cleanup_net()
  causing UAF
- [High] RDMA/siw: rdma_dev_net() breaks non-init netns sockets in
  shared mode
- [High] RDMA/siw: missing disassociate_ucontext hangs cleanup_net() on
  netns exit
- [High] RDMA/siw: sk_net_refcnt=3D0 strips TCP timers in tcp_close()
  leaking orphans
- [High] RDMA/siw: sock_create_kern() bypasses LSM and cgroup-v2 BPF
  socket hooks
- [Medium] RDMA/siw: unpinned dev_net(netdev) read in
  siw_device_create() risks netns UAF
--

commit a51b270b1352297ba879078bf4450177b2510c06
Author: Geliang Tang <geliang@kernel.org>

RDMA/siw: create device and CM sockets in the netdev netns

This commit allocates siw IB devices in the netdev's network namespace
using ib_alloc_device_with_net() and creates siw CM connect and listen
sockets in the device's network namespace via sock_create_kern().

> diff --git a/drivers/infiniband/sw/siw/siw_cm.c b/drivers/infiniband/sw/s=
iw/siw_cm.c
> index 0fe1d16f291cd..a15bca5b6a6d0 100644
> --- a/drivers/infiniband/sw/siw/siw_cm.c
> +++ b/drivers/infiniband/sw/siw/siw_cm.c
> @@ -1459,7 +1459,9 @@ int siw_connect(struct iw_cm_id *id, struct iw_cm_c=
onn_param *params)
>  	siw_dbg_qp(qp, "pd_len %d, laddr %pISp, raddr %pISp\n", pd_len, laddr,
>  		   raddr);
> =20
> -	rv =3D sock_create(v4 ? AF_INET : AF_INET6, SOCK_STREAM, IPPROTO_TCP, &=
s);
> +	rv =3D sock_create_kern(rdma_dev_net(&sdev->base_dev),
> +			      v4 ? AF_INET : AF_INET6, SOCK_STREAM, IPPROTO_TCP,
> +			      &s);
>  	if (rv < 0)
>  		goto error;
>  	siw_reclassify_socket(s);

[Severity: High]
Does using rdma_dev_net(&sdev->base_dev) here create outbound TCP sockets
in init_net when ib_devices_shared_netns is enabled?

In the default shared-netns mode, _ib_alloc_device() clamps
coredev.rdma_net to &init_net even when siw_device_create() passes a
non-init dev_net(netdev).  When a process in that non-init netns connects
over its siw device, kernel_bindconnect() now runs in init_net instead of
the netdev's netns.

This fails with -EADDRNOTAVAIL for local addresses that only exist in the
non-init netns.  If the local address matches an init_net address (such as
127.0.0.1 or a matching configured IP), a confined netns process can
initiate outbound TCP connections inside init_net with attacker-controlled
MPA private data.

[Severity: High]
Can creating these TCP sockets with sock_create_kern() leak orphaned TCP
sockets on close?

Both siw_connect() and siw_create_listen() now pass kern=3D1 without calling
sk_net_refcnt_upgrade(), leaving sk_net_refcnt =3D=3D 0 on active and accep=
ted
sockets.  When sock_release() calls tcp_close() on a connected socket,
__tcp_close() orphans the socket in TCP_FIN_WAIT1 or TCP_LAST_ACK, and
tcp_close() then strips its timers via inet_csk_clear_xmit_timers_sync():

net/ipv4/tcp.c:tcp_close() {
    ...
    if (!sk->sk_net_refcnt)
        inet_csk_clear_xmit_timers_sync(sk);
}

Without retransmit or keepalive timers, any un-ACKed close permanently
leaks the orphan socket and inflates tcp_orphan_count.  The synchronous
timer deletions also run on the single-threaded siw_cm_wq, serializing
unrelated CM work behind in-flight TCP timers.

[Severity: High]
Should userspace-initiated CM sockets in siw_connect() and
siw_create_listen() use __sock_create(..., 0) instead of
sock_create_kern()?

Because /dev/infiniband/rdma_cm is world-writable, unprivileged userspace
processes reach these paths via ucma_connect() and ucma_listen().
Switching from kern=3D0 to kern=3D1 skips SELinux and AppArmor socket_create
checks, labels the sockets (and accepted children) as kernel_t, and
bypasses cgroup-v2 BPF_CGROUP_RUN_PROG_INET_SOCK hooks.

> @@ -1838,7 +1840,8 @@ int siw_create_listen(struct iw_cm_id *id, int back=
log)
>  	if (addr_family !=3D AF_INET && addr_family !=3D AF_INET6)
>  		return -EAFNOSUPPORT;
> =20
> -	rv =3D sock_create(addr_family, SOCK_STREAM, IPPROTO_TCP, &s);
> +	rv =3D sock_create_kern(rdma_dev_net(&sdev->base_dev), addr_family,
> +			      SOCK_STREAM, IPPROTO_TCP, &s);
>  	if (rv < 0)
>  		return rv;
>  	siw_reclassify_socket(s);

[Severity: Critical]
Can an unprivileged user in an isolated netns bind a TCP listening socket
in init_net or another container's netns via siw_create_listen()?

Opening /dev/infiniband/rdma_cm (mode 0666) and calling rdma_listen() on a
wildcard address invokes cma_listen_on_all() -> cma_listen_on_dev() across
every RDMA device without filtering by netns.  Previously, sock_create()
confined the listening socket to current's netns; now sock_create_kern()
unconditionally creates, sets SO_REUSEADDR, and binds the socket inside
rdma_dev_net(&sdev->base_dev).

An isolated user can squat arbitrary TCP ports >=3D 1024 and intercept
incoming TCP connections in init_net (in shared mode) or another tenant's
netns (in exclusive mode).  Legitimate wildcard listeners in different
namespaces also collide with -EADDRINUSE, which can cause cma_add_one() to
fail and silently detach cma_client from newly created siw devices.

[Severity: High]
Can kern=3D1 sockets created here and in siw_connect() outlive cleanup_net()
and trigger a use-after-free on netns teardown?

Because sock_create_kern() leaves sk_net_refcnt =3D=3D 0 (inherited by
accepted child sockets in sk_clone()), these sockets only take a passive
net reference and do not block cleanup_net().  However, siw does not close
accepted child sockets in SIW_EPSTATE_AWAIT_MPAREQ (which have no cm_id)
in siw_drop_listeners(), nor does it flush pending closes on siw_cm_wq
before rdma_dev_exit_net() returns:

CPU0 (cleanup_net)                kworker (siw_cm_wq)
rdma_dev_exit_net()
  disable_device()
    siw_drop_listeners()
      /* leaves AWAIT_MPAREQ child
         socket open for 5s */
tcp_sk_exit() / ipv4_mib_exit_net()
  /* frees pernet TCP/IPv4 state */
                                  siw_cm_work_handler()
                                    sock_release(s)  <-- use-after-free

Deferred closes queued via SIW_CM_WORK_CLOSE_LLP or
SIW_CM_WORK_PEER_CLOSE hit the same window, and lingering sockets also
leak passive netns references.

> diff --git a/drivers/infiniband/sw/siw/siw_main.c b/drivers/infiniband/sw=
/siw/siw_main.c
> index c08796e4262ae..90442e4adb12c 100644
> --- a/drivers/infiniband/sw/siw/siw_main.c
> +++ b/drivers/infiniband/sw/siw/siw_main.c
> @@ -284,7 +284,7 @@ static struct siw_device *siw_device_create(struct ne=
t_device *netdev)
>  	struct ib_device *base_dev;
>  	int rv;
> =20
> -	sdev =3D ib_alloc_device(siw_device, base_dev);
> +	sdev =3D ib_alloc_device_with_net(siw_device, base_dev, dev_net(netdev)=
);
>  	if (!sdev)
>  		return NULL;
> =20

[Severity: High]
Does passing dev_net(netdev) to ib_alloc_device_with_net() diverge from
rdma_dev_net() in the default shared-netns mode?

When ib_devices_shared_netns is true, _ib_alloc_device() overrides the
passed net with &init_net, so rdma_dev_net(&sdev->base_dev) is &init_net
even when netdev lives in a non-init netns.  In wildcard
siw_create_listen(), siw then assigns s->sk->sk_bound_dev_if =3D
ndev->ifindex from the non-init netdev onto an init_net socket.

For IPv6, __inet6_bind() looks up that ifindex in init_net and fails with
-ENODEV if absent, which can fail cma_add_one() and detach cma_client from
the new siw device.  If an unrelated init_net interface shares that
numeric ifindex, the listener binds to the wrong interface instead.

[Severity: High]
Does placing a siw device in a non-init netns without implementing
siw_device_ops.disassociate_ucontext hang cleanup_net() on netns exit?

RDMA core requires .disassociate_ucontext for devices in non-init
namespaces (enforced in ib_device_set_netns_put()), but
ib_alloc_device_with_net() bypasses that check in exclusive netns mode.
If userspace keeps a /dev/infiniband/uverbsN fd open past netns exit,
cleanup_net() -> rdma_dev_exit_net() -> disable_device() calls
ib_uverbs_remove_one(), which blocks indefinitely in
wait_for_completion(&uverbs_dev->comp) while holding pernet_ops_rwsem.

[Severity: Medium]
Is dev_net(netdev) safe to read and pass unpinned to
ib_alloc_device_with_net() without holding rtnl_lock() or netdev_lock()?

nldev_newlink() calls siw_newlink() -> siw_device_create() holding only a
net_device reference and link_ops_rwsem, so dev_net(netdev) races with
__dev_change_net_namespace().  Because _ib_alloc_device() requires @net to
stay valid until ib_register_device() finishes, moving netdev to another
namespace and destroying it can free struct net before registration:

CPU0 (nldev_newlink in ns1)       CPU1
dev_get_by_name(ns1, ...)
                                  __dev_change_net_namespace(ndev, ns2)
siw_device_create(ndev)
  dev_net(ndev) /* ns2, unpinned */
  ib_alloc_device_with_net(..., ns2)
                                  /* ndev leaves ns2; cleanup_net(ns2)
                                     misses unregistered sdev, frees ns2 */
ib_register_device()
  device_add()                    <-- use-after-free of ns2

Pinning the netns under rtnl_lock() or netdev_lock() until
ib_register_device() completes would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797764032.gi=
t.geliang@kernel.org?part=3D2
