Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268735;
	b=GodZ4jsrXM3lH9830ieniBmWIQak8ZCvbVFliUX+VG8bBc3hAjLGUw0+EKGFzh7iz2E0
	 DsgQrA8IIbG2j0DATpaLAundOpZ8NwHvRK+icBclV+Q4QHFSyDKDNSoSKDA5zupN9ei7s
	 s1isRi/ktIwKICPMEUevZeWqpbBamlKXdYzm3/trwQA5lytQJQmnKEdnua90xqPUYeoEU
	 bEtb8Efl9ztZHB3aE8tzz7vjFMvrpmjHztAUX/J3vDEZMtqP/9Vgf1Ud77DuZ/88/Nm/1
	 s0T2vf4iKe8xevsPxYitu2rcwx/SJ9DKFell53YbtMNdyHunNyAO+S1IfkBHt6N9ZoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=05hQ/k2WpSCRszzn4a/UABjz4BnJbRC443uxmg6lD1A=;
	b=kq9gZArnE4Dz+sx/uEMHKzbRXbYttAf2EYHOwbwPS8n1kUgb8N/FO6aaASNuMyiWntvT
	 wVAgF+rJKyuyAW9e70bSTLngR7rw0ZWi03zyuajv66GKonWyPKQsRvzbA9mC0YtNyccvn
	 SGwodYLj/Yo5EhL8m2Yz9AVdMqEMavOmW4bSjER5684teyJVJ2tt4pjSKsLBYDK2bw6+z
	 ZpQF4Uuep811R0Onaeuf55XfyFmp9b7EtrmlagUVka22t7V7RYbgQT5WMc2mjC9IIyWeC
	 Di/fwvO35fWtzJWW1KEwXr/QiCe+a/86UOff6F0GM4j5T5XXcu1PPztuvXzTB/WAr9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMPlCEA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99308606A334
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 17:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMPlCEA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3154E1F00936;
	Mon, 14 Dec 2026 17:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268735;
	bh=05hQ/k2WpSCRszzn4a/UABjz4BnJbRC443uxmg6lD1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dMPlCEA48es17TIJov32rGpTX2YDwG20vBEtjo82js4VYNROTVNK6HR5ShVyen6xW
	 aW7qZpwF2/zZK5Y929y2S08KQWAa+UN4SyQHL+6e+fJWFQmdQvqj9YTO+4FeE9++DS
	 hhEao9iYlfeQcIqSGBn2NasTFwuCAxOp0QrMkssdECyorU5l1ieiZuiBmN1bNBYfp4
	 C3Ycm4JksrTmFUir8s1sLdUNEu5mJ7qoB3pKh5Nx4wpZhZmBmTCCcjdcCpeRf6hTxu
	 gQDStaYOthhGPD/t9JYRGrCWnIzl9dh2lBrDsYjws7jz2DQ5v8r1gUlMUXHn497wqT
	 jkLEe8feTINaQ==
Message-ID: <sashiko-outbox-269136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/mad: Wait for the CQ work before destroying the
 MAD QPs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayi Zhang" <zhangjiayi1014@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214170657.977974-1-zhangjiayi1014@gmail.com>
References: <20261214170657.977974-1-zhangjiayi1014@gmail.com>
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
Date: Mon, 14 Dec 2026 17:18:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/mad: direct access to internal ib_cq work field in port
  teardown
--

commit 44d471489b291382a8e9dd4e83a657fcfe65ba83
Author: Jiayi Zhang <zhangjiayi1014@gmail.com>

RDMA/mad: Wait for the CQ work before destroying the MAD QPs

This commit cancels the CQ work in ib_mad_port_open() error teardown and
ib_mad_port_close() before destroying the MAD QPs, to prevent receive
completion handlers from reposting buffers on a destroyed QP.

> diff --git a/drivers/infiniband/core/mad.c b/drivers/infiniband/core/mad.c
> index 8124e0b5a87da..79478b23e6f25 100644
> --- a/drivers/infiniband/core/mad.c
> +++ b/drivers/infiniband/core/mad.c
> @@ -3306,6 +3306,8 @@ static int ib_mad_port_open(struct ib_device *devic=
e,
>  	list_del_init(&port_priv->port_list);
>  	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
> =20
> +	cancel_work_sync(&port_priv->cq->work);
> +
>  	destroy_workqueue(port_priv->wq);
>  error8:
>  	destroy_mad_qp(&port_priv->qp_info[1]);
> @@ -3343,6 +3345,8 @@ static int ib_mad_port_close(struct ib_device *devi=
ce, u32 port_num)
>  	list_del_init(&port_priv->port_list);
>  	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
> =20
> +	cancel_work_sync(&port_priv->cq->work);
> +
>  	destroy_workqueue(port_priv->wq);
>  	destroy_mad_qp(&port_priv->qp_info[1]);
>  	destroy_mad_qp(&port_priv->qp_info[0]);

[Severity: Low]
Should MAD port teardown avoid calling cancel_work_sync() directly on
port_priv->cq->work?

In struct ib_cq, work shares an anonymous union with struct irq_poll iop,
discriminated by cq->poll_ctx and managed internally by
drivers/infiniband/core/cq.c (as in ib_free_cq()).

While ib_mad_port_open() currently uses IB_POLL_UNBOUND_WORKQUEUE, accessing
cq->work directly would act on the aliased iop member or an uninitialized
work_struct if the poll context ever changed.  A helper in cq.c dispatching
on cq->poll_ctx would keep this union encapsulated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214170657.9779=
74-1-zhangjiayi1014@gmail.com?part=3D1
