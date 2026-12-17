Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507745;
	b=LeQx59TfaJ4lqdc7vivI3YCZjbrX8uKa1Yuo9tC44EPj1MOn3X05WxJh3BpLovQIrsUQ
	 mCuQWLD9rS1Cf+t53YrWRjnzo/vefyR9eDh0E32vfTzKl0vNIGCtViTK08BI89bqUuVR5
	 N5MeMOwWcV9otgv2IIuuErOvVeLuzXWNZXVOdVjStViT8mq0LduEhs+hHDWCq3LIjIscd
	 M+dirGMLM1Mi+aLJgdO6rL38ndC5YTRZhCcvS8yiXBZoE0fXnBkqC0js7f552BjG9Mvlu
	 XS09dFV0V6OxQKHHxZK9Q2YamWr7HUAIEWVAzBNWy5wSIw19sndvYmlc+REg6v949qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507745;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iWcyxoIrhUNc3tZzb+PMqFBVn0UxBS3x3u9ljYOzvqk=;
	b=IkHAhEq/hhEpi5b3uR7onNezdjDmF6HicQWfwAOkPptxL7l4QCdiVv8mX99obu195r49
	 dHrpXIiInqGziSbzi9b53WDwgReDu5YSDp3OXvQEP4zD2mfR2gdrUXPfvlqZcoAaRksR2
	 MCExxwDq8DnPDT3nUhdP4M9o0Tq91hVFRxH0uO7aEBQOTsO0c12gdWrHqUARaMO+5NEry
	 ZW/Pgq8smIR+gBwtx3GbdCI7R9HT723FIiXJMDjo98gY4aI/S19R8lgXOerNY5sx7ih8D
	 HSRfQ4Hzl/au+mbhiR1MrZRz+Ucechxqm0IKl6Jf4YA4LNFwj6UXJq3kNObrCfZeRFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWXQ1Bqz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC91F606A31D;
	Thu, 17 Dec 2026 11:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWXQ1Bqz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A832D1F00936;
	Thu, 17 Dec 2026 11:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507744;
	bh=iWcyxoIrhUNc3tZzb+PMqFBVn0UxBS3x3u9ljYOzvqk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QWXQ1Bqz6MvhAqTq7UDF0uhvPXN14cpVNIoEZEcHmrsFtoZGAZ52LUVJkUyMjEShB
	 CJrOgyJea2lYRMjkmplQks65fKeu69legeVIjz9Q3/M/5akzIGAN9izsU7VROk7A1S
	 HUSM8QICKJP9m7EVGlCDFrVB9I88ygf2Au+tZ+ioMNWcRD52TKrM2kXnALgZteEVLB
	 Y5iPBsPUVnwB5f0/cEBs324PRXI9ykOhjPQ8HCEhZ8kXm0onAoQQRHYLu9FFzbhzMh
	 AAut8EHBNe8x+DcoT2JCiPrtGMBTAwkdQKgGJBn61KgjfTjORMk2qgBJzqra7VyHUl
	 l56TmpDvokGoQ==
Message-ID: <sashiko-outbox-275141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: Keep rx_page_size when reopening
 channels
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, bpf@vger.kernel.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261216114211.1482684-1-bjorn@kernel.org>
References: <20261216114211.1482684-1-bjorn@kernel.org>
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
Date: Thu, 17 Dec 2026 11:42:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5e: mlx5e_open_channels() passes high-order qcfg to
  non-SHAMPO RQs
--

commit f40b5f0de04465196b5ab86dc1e9a02d4650abec
Author: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

net/mlx5e: Keep rx_page_size when reopening channels

This patch queries netdev_queue_config() for RX queues with an unreadable
memory provider in mlx5e_open_channels() and passes it to
mlx5e_open_channel() so the requested rx_page_size is preserved across
channel reopens.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/=
net/ethernet/mellanox/mlx5/core/en_main.c
> index 30f1eaba06a11..8b762d7043c13 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> @@ -2981,12 +2981,19 @@ int mlx5e_open_channels(struct mlx5e_priv *priv,
>  		goto err_out;
> =20
>  	for (i =3D 0; i < chs->num; i++) {
> +		struct netdev_queue_config qcfg, *q =3D NULL;
>  		struct xsk_buff_pool *xsk_pool =3D NULL;
> =20
>  		if (chs->params.xdp_prog)
>  			xsk_pool =3D mlx5e_xsk_get_pool(&chs->params, chs->params.xsk, i);
> =20
> -		err =3D mlx5e_open_channel(priv, i, &chs->params, NULL,
> +		/* A memory provider may ask for larger pages */
> +		if (netif_rxq_has_unreadable_mp(priv->netdev, i)) {
> +			netdev_queue_config(priv->netdev, i, &qcfg);
> +			q =3D &qcfg;
> +		}
> +
> +		err =3D mlx5e_open_channel(priv, i, &chs->params, q,
>  					 xsk_pool, &chs->c[i]);

[Severity: Medium]
Should this also check that chs->params.packet_merge.type is
MLX5E_PACKET_MERGE_SHAMPO before passing qcfg to mlx5e_open_channel()?

If HW-GRO is disabled while a high-order memory provider is bound (such as
via ethtool -K rx off), mlx5e_open_rq() leaves MLX5E_RQ_STATE_SHAMPO clear.
mlx5e_alloc_rq() then omits PP_FLAG_ALLOW_UNREADABLE_NETMEM, yet still sets
rq->mpwqe.page_shift, the drop page order, and pp_params.order from qcfg.

Without PP_FLAG_ALLOW_UNREADABLE_NETMEM, page_pool_init() leaves pool->mp_o=
ps
NULL and installs a regular high-order page pool on the non-SHAMPO RQ.

That breaks df5135fced85 ("net/mlx5e: SHAMPO, Allow high order pages in
zerocopy mode") and forces high-order GFP_ATOMIC allocations on RX refill,
risking allocation failures and packet drops under memory fragmentation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216114211.1482=
684-1-bjorn@kernel.org?part=3D1
