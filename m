Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031777;
	b=0KB6f0jSB5ReiaSGM0Tjm55qkxVw56Su4J/0Ic0peWZT8JCp314P9BZU+fdoeZeyyG9I
	 KUpgGlFP7s2nc6PXinehWBB4IhfPzpDXZGJ8pf15yuSc3TjRTzNKnC4Lob1TzO0xy13qV
	 nvOy7hUR4rF2VbWFDKA8ofwjnCl8gc5JHdF4CkCpq99fS3A7FhkqdQywwbqIf7GMTp/SZ
	 pxW3YSbqIOJhn4GDAQh8Ht1OdI+oMi1D+5LqBQ8ls7WO3tZMKwWNFrs6sTJhk4MgOoYwk
	 v0j7ZFggAh752OXiZ0uk/5+e6lt7j5mIw5yJRQVXTDYgGlBtDPBTEYsjEoqUHs4BfhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031777;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qys9hli0ag4vTRnCZYUG+02fy/vgEAvBSZUmdXul/w0=;
	b=c05FFoels2TMY77JZN8Ul1Z+D8FlvwF/NQay4kufXE2iH7yiju6wVjZ3Y1jNt9fpA7BR
	 WjG7T9cAnSiQuQ8uK/g1gpBuhpNSlhmS4SLBI2261sRTxPllVRVK5STQjF2VOJOeaiQDR
	 qnOZMUkDDDWe8JexWLEnbpDxFvwcUPVagpq4zI8NEQjDOV2H1e3OP5DTePdWCqah0GLN4
	 ItUa2TmMNVG6pLK/3iCAz6GfvnsRNZx1gakrDFcXxmzScm6DzLiLX0m8rkTegAYq0RV2U
	 AyNi/QiH1jegqDvg1OcPdP4Upvr6wILbhlFIQbYnwjGi7e9uFT9g/6N3azwgIyBDDLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTG30ThB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2C7606A31C
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 09:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTG30ThB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA4651F000C1;
	Mon, 30 Nov 2026 09:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031776;
	bh=qys9hli0ag4vTRnCZYUG+02fy/vgEAvBSZUmdXul/w0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iTG30ThBb+Qekurga9HPAxE3GbHpM3eUCcb7F309h2J50MA3rKbQ981zRR2g6SjZg
	 n41znXOi9o7FmAAalehji3kc8idyzf1azvQxsdhDXADD/RlFbudXnYqw6pSlgNDsp2
	 biMhhjvBtshgrrsvVeSKNjp0Dd+c/ofAQNcXbt/ej52Wx0oS079pjRP892dho4LqVm
	 OyBVygBJ4aumUowrXVngLjrLvM/h+q6fm9HyIpPQQrEpkqcSzLTft/z91lgh9HctKS
	 B6mQ25Xf+2cIZTp8sl4KqKB/Tta0WFa58UGAXia/V1+TU1r/jYCeMJaw5jrMR/Og5p
	 S90kMK9Zj6dSw==
Message-ID: <sashiko-outbox-240799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4] net/rds: defer CM id destruction to a workqueue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aibing Chen" <chenaibing@cmss.chinamobile.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261129094231.1368-1-chenaibing@cmss.chinamobile.com>
References: <20261117082145.1737-1-chenaibing@cmss.chinamobile.com>
 <20261129094231.1368-1-chenaibing@cmss.chinamobile.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 09:42:49 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net/rds: rds_ib_probe_pending used before declaration in
  rds_ib_destroy_id_work()
- [Medium] net/rds: silent TCP fallback and lost -EAGAIN when
  rds_ib_laddr_check_cm() hits cap
- [Medium] net/rds: deferred cm_id destroy cap breaks
  rds_trans_get_preferred()
--

commit 5d5ae2e4ce33977f5f5c4a838c5ab4ec75ae672a
Author: Aibing Chen <chenaibing@cmss.chinamobile.com>

net/rds: defer CM id destruction to a workqueue

This commit defers rdma_destroy_id() in rds_ib_laddr_check_cm() to rds_wq
to avoid taking handler_mutex while holding rds_trans_sem, caps pending
probe destroys at 64, and flushes rds_wq in rds_ib_exit().

> diff --git a/net/rds/ib.c b/net/rds/ib.c
> index 4ea9838d090c3..b83220de964ca 100644
> --- a/net/rds/ib.c
> +++ b/net/rds/ib.c
> @@ -391,6 +391,31 @@ static void rds6_ib_ic_info(struct socket *sock, uns=
igned int len,
>  }
>  #endif
> =20
> +struct rds_ib_destroy_work {
> +	struct work_struct work;
> +	struct rdma_cm_id *cm_id;
> +};
> +
> +static void rds_ib_destroy_id_work(struct work_struct *work)
> +{
> +	struct rds_ib_destroy_work *w =3D
> +		container_of(work, struct rds_ib_destroy_work, work);
> +
> +	rdma_destroy_id(w->cm_id);
> +	kfree(w);
> +
> +	/* Matched by the decrement in this function. */
> +	atomic_dec(&rds_ib_probe_pending);
> +}
> +
> +/*
> + * Bound the number of probe cm_ids pending destruction on rds_wq: each
> + * holds a rdma_id_private, a cma_dev reference and an ephemeral
> + * RDMA_PS_TCP port until the worker runs.
> + */
> +#define RDS_IB_MAX_PROBE_PENDING	64
> +static atomic_t rds_ib_probe_pending =3D ATOMIC_INIT(0);

[Severity: High]
Does rds_ib_destroy_id_work() reference rds_ib_probe_pending before it is
declared, breaking compilation when CONFIG_RDS_RDMA is enabled?  Also, the
comment above atomic_dec() says "Matched by the decrement in this
function" rather than the increment in rds_ib_laddr_check_cm().

> @@ -411,14 +436,42 @@ static int rds_ib_laddr_check_cm(struct net *net, c=
onst struct in6_addr *addr,
>  #endif
>  	struct sockaddr_in sin;
>  	struct sockaddr *sa;
> +	struct rds_ib_destroy_work *w;
>  	bool isv4;
> =20
> +	/*
> +	 * Bound the probe backlog: each queued destroy pins the cm_id, a
> +	 * cma_dev reference and an ephemeral RDMA_PS_TCP port until the
> +	 * worker runs.
> +	 */
> +	if (atomic_inc_return(&rds_ib_probe_pending) > RDS_IB_MAX_PROBE_PENDING=
) {
> +		atomic_dec(&rds_ib_probe_pending);
> +		return -EAGAIN;
> +	}

[Severity: Medium]
Can returning -EAGAIN here cause rds_trans_get_preferred() to silently
demote an IPoIB socket to rds_tcp_transport?

rds_trans_get_preferred() checks only whether trans->laddr_check() =3D=3D 0,
so any non-zero return from rds_ib_laddr_check() is treated as a transport
mismatch rather than a transient error:

net/rds/transport.c:rds_trans_get_preferred() {
    ...
	for (i =3D 0; i < RDS_TRANS_COUNT; i++) {
		trans =3D transports[i];

		if (trans && (trans->laddr_check(net, addr, scope_id) =3D=3D 0) &&
		    (!trans->t_owner || try_module_get(trans->t_owner))) {
			ret =3D trans;
			break;
		}
	}
    ...
}

Once 64 probe destroys are queued on the single-threaded rds_wq (from
concurrent binds or new connections calling rds_trans_get_preferred() in
__rds_conn_create()), rds_trans_get_preferred() falls through from
RDS_TRANS_IB to RDS_TRANS_TCP, where rds_tcp_laddr_check() accepts any
local IPv4 or IPv6 address and permanently binds IPoIB sockets to TCP
(or fails rds_bind() with -EADDRNOTAVAIL / -ENOPROTOOPT when rds_tcp is
not used, and leaves conn->c_loopback unset in __rds_conn_create()).

> +	isv4 =3D ipv6_addr_v4mapped(addr);
> +
> +	w =3D kzalloc_obj(*w, GFP_KERNEL);
> +	if (!w) {
> +		atomic_dec(&rds_ib_probe_pending);
> +		return -ENOMEM;
> +	}
> +
>  	/* Create a CMA ID restricted to IB devices and try to bind it. */
>  	cm_id =3D rdma_create_id(&init_net, rds_rdma_cm_event_handler,
>  			       NULL, RDMA_PS_TCP, IB_QPT_RC);
> -	if (IS_ERR(cm_id))
> +	if (IS_ERR(cm_id)) {
> +		kfree(w);
> +		atomic_dec(&rds_ib_probe_pending);
>  		return PTR_ERR(cm_id);
> +	}
> +
> +	/*
> +	 * The id is destroyed from rds_wq: rds_trans_get_preferred() calls this
> +	 * function with rds_trans_sem held for reading, and rdma_destroy_id()
> +	 * takes handler_mutex, which the CM callback path acquires before
> +	 * taking rds_trans_sem.
> +	 */
>  	ret =3D rdma_restrict_node_type(cm_id, RDMA_NODE_IB_CA);
>  	if (ret)
>  		goto out;
> @@ -484,7 +537,9 @@ static int rds_ib_laddr_check_cm(struct net *net, con=
st struct in6_addr *addr,
>  		 cm_id->device ? cm_id->device->node_type : -1);
> =20
>  out:
> -	rdma_destroy_id(cm_id);
> +	INIT_WORK(&w->work, rds_ib_destroy_id_work);
> +	w->cm_id =3D cm_id;
> +	queue_work(rds_wq, &w->work);

[Severity: Medium]
As reported by Allison Henderson on v4 [1], could rds_trans_get_preferred()
take the module reference under rds_trans_sem and drop rds_trans_sem before
calling trans->laddr_check(), instead of deferring rdma_destroy_id() to
rds_wq?

Destroying the probe cm_id synchronously with rds_trans_sem released avoids
taking handler_mutex under rds_trans_sem without needing workqueue deferral
or the 64-probe cap that breaks transport selection in
rds_trans_get_preferred().  In addition, because the probe cm_id is created
with a NULL context and never listens, its callbacks in
rds_rdma_cm_event_handler_cmn() never acquire rds_trans_sem, so the commit
message should describe the issue as a class-level lockdep report rather
than a runtime deadlock.

[1] https://lore.kernel.org/r/d83709308a038467b3a4849d814978b84328d2bc.came=
l@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129094231.1368=
-1-chenaibing@cmss.chinamobile.com?part=3D1
