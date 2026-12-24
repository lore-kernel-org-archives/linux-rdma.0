Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146498;
	b=CJCZ0rpfqF4ZX3o/qbGus1Bi282vzsVrhN9OKdVynqxbmDgF1MzePijTIpfDia10Y77K
	 bgfxTTdXeXc57SEboCHmqMmHf3ADvz5MbuSEnDP8AsL1kLzjK520PsdzayLyO9xeH1inr
	 jSg84gnLwzbK+aEXbz+ZLMs/Q18OG3cMwuV6FzpW7W+MrBo6YEEBzsFKK78CUUdycQwg8
	 DecvY3iWqt0jT3sJ07Scu675+72fX6x5zgyXSDGoK52A65bxatgR1lape1ccUnuse+8Jp
	 Xshgra0O5CJvyii5I2dg7X8c2VU4TTnigiMi1a3T1D46hJ1BXXezRcIgN5ZlxpKxbIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eXiX9iDYQVrnEL27V01QIvSrCCCA7gfHp/EmJCUl5rg=;
	b=ZwlooTPqysgn75oyl4LkZdPKJg0gfldhfD4FMS11AZVrcN+Dq+Fe62O6pr9JE7Ky2+A0
	 JpWecFo3KVwXRi1Hy+A2IbarFqR646TtiUZNOlZzzaGGydYL1ZA2DKOuSx4ctM76GGp75
	 Bo0ETpV5y8d60FhqV1w3ezgWiXYnG8ueu1IkyRQzGiK4GCJFMCFMiX0CcsWrHZnmzMVlp
	 BPGyurAM+y33TLYoJxV0LrGNA15pxYsn9QQABDRJt6doBFsUdk8TlMu/4fiI34fW/PfqQ
	 UiQyO6rEKHfrmiyp3GUeOrHaG7psn3It/frZO4gSibM9Lc+BoubewsfhaU5MaEUV07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q852dLbX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B78A606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 21:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q852dLbX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A708C1F000D9;
	Thu, 24 Dec 2026 21:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798146497;
	bh=eXiX9iDYQVrnEL27V01QIvSrCCCA7gfHp/EmJCUl5rg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q852dLbXfCla89x/DXw7VmloYUHWJgjQ3cQUd2IHaCOvpsHDf6a6nD5034faiigAz
	 CGe1trDPj6C2amCbA4wDdeCubf3A3KfDBYSzXA+TBB/wkMbiKNYZDE4qqqB7tROiwZ
	 1zc9sPd+PH0gMgprgnEDUsoTt0PoQp2Tx4OFQVVSQw3BgDNDQrBTLa41ackZqKULzr
	 wz9U4Dqkd6jtebaPsdfLzDPGjqbIuGkAyDoJK48RMoesBf9McE+BcdKVQl/RSgM31l
	 puoK01bAXRlXpPflFWNOcWwZprcxmRNPoUujSRu0woufR86GM2sIo+2U1Mr7Kog0DR
	 VaCrgteApHlZA==
Message-ID: <sashiko-outbox-287692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] IB/mad: Flush the CQ work before destroying the MAD QPs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261224205340.1878631-1-omermetekaya0@gmail.com>
References: <20261224205340.1878631-1-omermetekaya0@gmail.com>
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
Date: Thu, 24 Dec 2026 21:08:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] IB/mad: missing smp_mb() before flush_work() allows QP and wq
  UAF
- [Low] IB/mad: direct access to internal struct ib_cq work field
  bypasses CQ API
--

commit 09c9422cd1f84926924d2bd1ee5346d43b619385
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

IB/mad: Flush the CQ work before destroying the MAD QPs

This commit flushes port_priv->cq->work after removing port_priv from
ib_mad_port_list in ib_mad_port_open() and ib_mad_port_close(), before
destroying port_priv->wq and the MAD QPs.

> diff --git a/drivers/infiniband/core/mad.c b/drivers/infiniband/core/mad.c
> index 8124e0b5a87da..928fc32075513 100644
> --- a/drivers/infiniband/core/mad.c
> +++ b/drivers/infiniband/core/mad.c
> @@ -3306,6 +3306,7 @@ static int ib_mad_port_open(struct ib_device *devic=
e,
>  	list_del_init(&port_priv->port_list);
>  	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
> =20
> +	flush_work(&port_priv->cq->work);
>  	destroy_workqueue(port_priv->wq);
>  error8:
>  	destroy_mad_qp(&port_priv->qp_info[1]);

[Severity: Medium]
Can flush_work() return without waiting for a concurrent completion
handler here and in ib_mad_port_close(), leading to a use-after-free of
qp_info->qp or port_priv->wq?

spin_unlock_irqrestore() only provides release semantics, not a full
memory barrier.  When work->data is still WORK_OFFQ_POOL_NONE (common on
the error9 path), flush_work() -> start_flush_work() -> get_work_pool()
reads work->data with an unlocked atomic_long_read() and returns false.

CPU0                              CPU1
ib_mad_port_open() (error9)
  list_del_init(&port_list)
  spin_unlock_irqrestore(...)
                                  process_one_work()
                                    set_work_pool_and_clear_pending()
                                      set_work_data(work, ...)
                                      smp_mb()
  flush_work(&cq->work)
    get_work_pool() -> NULL
    (reordered before stores)
                                    ib_cq_poll_work()
                                      ib_mad_recv_done()
                                        list_empty_careful(&port_list)
                                          -> false
  destroy_workqueue(...)
  destroy_mad_qp(&qp_info[1])
                                        ...
                                          ib_post_recv(qp_info->qp, ...)
                                            <-- use-after-free

Because set_work_pool_and_clear_pending() pairs its work->data store
with smp_mb(), CPU0 needs an smp_mb() between list_del_init() and
flush_work() (or a CQ helper using disable_work_sync()) to prevent
Store-Load reordering from bypassing the flush.

> @@ -3343,6 +3344,7 @@ static int ib_mad_port_close(struct ib_device *devi=
ce, u32 port_num)
>  	list_del_init(&port_priv->port_list);
>  	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
> =20
> +	flush_work(&port_priv->cq->work);
>  	destroy_workqueue(port_priv->wq);
>  	destroy_mad_qp(&port_priv->qp_info[1]);
>  	destroy_mad_qp(&port_priv->qp_info[0]);

[Severity: Low]
Should this go through a CQ helper instead of accessing
port_priv->cq->work directly here and in ib_mad_port_open()?

struct ib_cq stores work in an anonymous union with struct irq_poll iop
whose active member depends on cq->poll_ctx, encapsulated by
drivers/infiniband/core/cq.c.

Calling flush_work(&port_priv->cq->work) directly assumes a workqueue
poll context and leaves cq->work enabled while destroy_mad_qp() runs.
A poll_ctx-aware helper in cq.c would preserve the CQ abstraction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224205340.1878=
631-1-omermetekaya0@gmail.com?part=3D1
