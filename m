Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534615;
	b=C3+St8pw63yO8VwqWGTzo3eJmTc3mru53LQRKCNfksWl+kJEG8cmOHLO9OooiqiQEF4L
	 8Abu+dWfLYvxhzKt0avJJOQm2vL7aIN418EEOBSRBlTGcbz4J1Z6AyHlNQc4HBf79dLZT
	 LkODwOIFB4sC812iJBeYAhpVAJtUjbW8C+4Ne1HnPJajdvpMVlZtBBs5LGQqq6E6hh23N
	 Tsna0FO7l0rWtGp6A6bW3JvMt06rdp/WnrTxMwqTj/Eyxm56JoBRC/xM9zLoVcGLjYQ7s
	 sqFSnBe1hbKj/flCse8DLo1hQTeWT92XPG+sR31pQd+eOIznqeyTH18a3yglW2eVLdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534615;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7lnARet8U4dnPcHcD5PmJePN3sCkDx3FgNTZuYG7Gpw=;
	b=WbIyu+ZQR4GVXOvv0FHgAjIGUla9hQ+nZ8jrlV4cZJ6D3hyyLh1RC3w6w/BfEkk6oMMD
	 1YQJ53HRC75t0e0NxhGeK8CqVES5lSh1hgVHvgznU38MnRHYviY0gXA+QGqc+Em5FFcUk
	 03LMItgubeDLpW2915Rac0L/UkzRaSm87gpgy2BSnTefIPFRV7PXYty8QtXqpq30txfUR
	 lQG4zUx/8XqcDQLRGxKOQrWC1QOeZSPJlGtEIP0gzGf/9XzMTkzet6Agk8Rds/lJ0wmwK
	 HwnsOriB4v3jf21wqtnZTCT41fC+vVrWEemjjLysrHpFN8PeqAxpA4bOY9Rnc6HobIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deZuiE3B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6898606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 19:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deZuiE3B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 439421F000D9;
	Thu, 17 Dec 2026 19:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534615;
	bh=7lnARet8U4dnPcHcD5PmJePN3sCkDx3FgNTZuYG7Gpw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=deZuiE3Br+TtXlI9ccos5pYExGAQrTGV53kNjJc5Q81xzmOxwVQjpVSIEnrn9uZ7H
	 lpH2LXnG71zll7GHsm2AV8oXnIeMetCedFpfLCfGz4E8DvNvuMPP2AkGvljVET2h5o
	 XqCJ9FOUO/lCmO3kgDBu0I+UYkpsNrdbEqZGd1ayjDk++e2HUU8nTiOils4YrlFWRr
	 LUghF34/kxKOjTh3JJMPsXkDm37Jr7ieoa39EKOsc6jfemJ9yjsufXqtF4wFqZp45Q
	 m5hdhlAWvqF1rGXbtG12m9k7WJP+zBevLShDAYLKTUCLsjgSFqbK8yUnAmJ0IaK739
	 kEwNyFwE6e2+A==
Message-ID: <sashiko-outbox-276002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v4 05/14] RDMA/core: add the reliable
 unconnected queue pair type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Davis" <eric.davis@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217-uet-ib-core-v4-5-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
 <20261217-uet-ib-core-v4-5-e4e3e9075b44@broadcom.com>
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
Date: Thu, 17 Dec 2026 19:10:14 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] RDMA/core: rdma_restrack_get_qp() mishandles SMI/GSI QPNs and
  clashes
- [Medium] RDMA/core: O(N) RU QP scan under xa_lock in
  rdma_restrack_get_qp()
- [Low] RDMA/core: rdma_restrack_ru_qp_id_min() collapses ID range on
  >=3D255 ports
- [Low] RDMA/core: unmarked qp->port write races with
  rdma_restrack_get_qp()
- [Low] RDMA/core: redundant double RU QP scan in fill_res_srq_qps()
--

commit 9dc021792bbba4c223938c97ccfd19c15ca3984f
Author: Eric Davis <eric.davis@broadcom.com>

RDMA/core: add the reliable unconnected queue pair type

This commit adds IB_QPT_RU, its userspace counterpart, and the UET QPN
field layout, tracking RU QPs in a dedicated restrack ID range and
updating QP lookups, SRQ dumps, and uverbs post_send/post_recv
accordingly.

> diff --git a/drivers/infiniband/core/nldev.c b/drivers/infiniband/core/nl=
dev.c
> index 91b7be84b15f2..1d8387cf0e231 100644
> --- a/drivers/infiniband/core/nldev.c
> +++ b/drivers/infiniband/core/nldev.c

[ ... ]

> @@ -866,7 +907,9 @@ static int fill_res_srq_qps(struct sk_buff *msg, stru=
ct ib_srq *srq)
>  			continue;
> =20
>  		qp =3D container_of(res, struct ib_qp, res);
> -		if (!qp->srq || (qp->srq->res.id !=3D srq->res.id)) {
> +		/* RU QP numbers aren't in ID order and may repeat */
> +		if (!qp->srq || qp->srq->res.id !=3D srq->res.id ||
> +		    qp->qp_type =3D=3D IB_QPT_RU) {
>  			rdma_restrack_put(res);
>  			continue;
>  		}
> @@ -892,6 +935,9 @@ static int fill_res_srq_qps(struct sk_buff *msg, stru=
ct ib_srq *srq)
>  	if (fill_res_range_qp_entry(msg, min_range, prev))
>  		goto err;
> =20
> +	if (fill_res_srq_ru_qps(msg, srq))
> +		goto err;
> +
>  	nla_nest_end(msg, table_attr);
>  	return 0;

[Severity: Low]
Can the first loop in fill_res_srq_qps() be bounded to stop before the RU
QP ID range?

Because it still uses xa_for_each(&rt->xa, id, res), it walks every RU QP
under xa_lock(&rt->xa) with rdma_restrack_get()/rdma_restrack_put() only to
skip them, and fill_res_srq_ru_qps() then scans that exact range a second
time.  Bounding the first loop with xa_for_each_range() up to
rdma_restrack_ru_qp_id_min(srq->device) - 1 avoids the redundant pass.

[ ... ]

> diff --git a/drivers/infiniband/core/restrack.c b/drivers/infiniband/core=
/restrack.c
> index a8b838fdc7b5c..37e231b85f03b 100644
> --- a/drivers/infiniband/core/restrack.c
> +++ b/drivers/infiniband/core/restrack.c
> @@ -131,6 +131,23 @@ static void rdma_restrack_attach_task(struct rdma_re=
strack_entry *res,
>  	res->user =3D true;
>  }
> =20
> +/**
> + * rdma_restrack_ru_qp_id_min() - first ID of a reliable unconnected QP
> + * @dev: IB device
> + *
> + * Every other QP is tracked under its 24-bit number, an SMI or GSI one
> + * with its port in the bits above, so the IDs above the last port's are
> + * free.
> + *
> + * Return: the first of them
> + */
> +u32 rdma_restrack_ru_qp_id_min(struct ib_device *dev)
> +{
> +	u32 port =3D rdma_end_port(dev);
> +
> +	return port < U8_MAX ? (port + 1) << 24 : U32_MAX;
> +}

[Severity: Low]
Does returning U32_MAX here collapse the RU QP restrack ID range to a
single slot on devices with 255 or more ports?

alloc_port_data() permits phys_port_cnt up to U32_MAX - 1, and when
rdma_end_port(dev) >=3D U8_MAX, rdma_restrack_add() passes
XA_LIMIT(U32_MAX, U32_MAX) to xa_alloc_cyclic().  The second and all
subsequent RU QPs then fail with -EBUSY and are silently left untracked
(res->valid stays false), making them invisible to nldev and counter
binding.

[ ... ]

> +struct rdma_restrack_entry *rdma_restrack_get_qp(struct ib_device *dev,
> +						 u32 qp_num, u32 port)
> +{
> +	struct rdma_restrack_root *rt =3D &dev->res[RDMA_RESTRACK_QP];
> +	struct rdma_restrack_entry *res, *e, *ru =3D NULL;
> +	unsigned long id;
> +	struct ib_qp *qp;
> +	bool clash;
> +	u32 qport;
> +
> +	xa_lock(&rt->xa);
> +	res =3D xa_load(&rt->xa, qp_num);
> +	qp =3D res ? container_of(res, struct ib_qp, res) : NULL;
> +	/* an RU QP's ID isn't its number */
> +	if (qp && qp->qp_type =3D=3D IB_QPT_RU)
> +		res =3D NULL;
> +
> +	/* The QP tracked under the number conflicts only if it has the
> +	 * number, as SMI and GSI are tracked under number and port, and only
> +	 * on the same port or on none yet.
> +	 */
> +	qport =3D res ? READ_ONCE(qp->port) : 0;
> +	clash =3D res && qp->qp_num =3D=3D qp_num &&
> +		(!port || !qport || qport =3D=3D port);

[Severity: Medium]
Can this return an unrelated SMI/GSI QP or miss a clash with one?

SMI and GSI QPs are stored in rt->xa at (qp->port << 24) | qp->qp_num,
so looking up a 32-bit qp_num equal to (port << 24) | 0 or 1 loads that
entry here.  Because res is only cleared when qp->qp_type =3D=3D IB_QPT_RU
and not when qp->qp_num !=3D qp_num, if no matching RU QP is found in the
range scan, rdma_restrack_get_qp() returns the SMI/GSI QP instead of
-ENOENT to nldev and counter bind/unbind callers.

Conversely, when a port >=3D 1 has both an SMI/GSI QP and an RU QP with
qp_num 0 or 1, xa_load(&rt->xa, qp_num) returns NULL because the SMI/GSI
QP is indexed with qp->port << 24, so clash stays false and the RU QP is
returned instead of -ENOTUNIQ.

> +	xa_for_each_range(&rt->xa, id, e, rdma_restrack_ru_qp_id_min(dev),
> +			  RESTRACK_RU_QP_ID_MAX) {
> +		qp =3D container_of(e, struct ib_qp, res);
> +		qport =3D READ_ONCE(qp->port);

[Severity: Low]
Does READ_ONCE(qp->port) here (and on res above) have a data race with
_ib_modify_qp()?

_ib_modify_qp() in drivers/infiniband/core/verbs.c updates qp->port with
a plain store (qp->port =3D attr->port_num) without holding rt->xa.xa_lock.
Leaving the concurrent writer unmarked triggers KCSAN data race reports;
using WRITE_ONCE(qp->port, attr->port_num) in _ib_modify_qp() would pair
with these reads.

> +		if (qp->qp_type !=3D IB_QPT_RU || qp->qp_num !=3D qp_num ||
> +		    (port && qport && qport !=3D port))
> +			continue;
> +		if (ru || clash) {
> +			ru =3D ERR_PTR(-ENOTUNIQ);
> +			break;
> +		}
> +		ru =3D e;
> +	}
> +	if (ru)
> +		res =3D ru;
> +
> +	if (!res || (!IS_ERR(res) && !rdma_restrack_get(res)))
> +		res =3D ERR_PTR(-ENOENT);
> +	xa_unlock(&rt->xa);

[Severity: Medium]
Can scanning the entire RU QP range under xa_lock(&rt->xa) stall QP
creation and destruction when many RU QPs exist?

Because detecting -ENOTUNIQ prevents breaking early on a single match,
every lookup in rdma_counter_get_qp() and unprivileged
RDMA_NLDEV_CMD_RES_QP_GET doit now walks all RU QPs via
xa_for_each_range() while holding the device-global QP restrack spinlock.
Since xa_for_each_range() calls xa_find_after() and re-descends from the
XArray root on each entry, single-QP lookups degrade from O(log N) to
O(N_ru * log(max_id)) and batch counter bind/unbind becomes quadratic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-uet-ib-cor=
e-v4-0-e4e3e9075b44@broadcom.com?part=3D5
