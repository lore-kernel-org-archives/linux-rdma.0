Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782125;
	b=ujO2C3+Sm8UmyYkIjmf+3iCfli1lwyf2YsJoZeGPLdZrxZpagBqyFOUiAVUaNLqoEQZg
	 wmdoDwacokSyWpx1nEl2npUw0FE4dt8vZ75QOxXznriIUz1MBgjS9V8CnB4lJRrx2xFX4
	 UD5R18qDCLbYoz001EL0+38wXY8nyUnAgPMboZ1sPmk76em7NWeF7ShfxfC7bUVdB2JVu
	 7Q4uxVpv92xDNQH1e40MWyCwQg+0x0TyEvOGizGg2d3pqBCWeOxZCYqLgRtacGFZZc6rO
	 BqTaAnRr1wbe2hJawcbVo55ABKbiqVagBFreN4rM7mb8pgkJpiRTlSDE/kqVdCYIgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=zkGn73ZxJdBDNdYxKQAyJe9/FY023ueZz+DI3vPjCac=;
	b=ip8U5vavHRnF3xnXnmzjsscXo5LkhYVsqMRjk+0M2XZMm/ehK+Pi1Qt0Js7tfwvqqARl
	 4h7AsU30Wl91isFijMWaV1ZhGZ6WMa0UjB1U86f2hylqLGSbi54JOSpBLR+f+6awKZAMt
	 GLHJTlcM/x7tUNgDfatlnFSMVyOFJVMV9KtUWYGGNCjlmnSYtQFFzrqr1XfBJqHy1JaCZ
	 Pj+mozv/J67bddoFLGxu54Knlr0LIbIZL7dZ9qU9qZfaIBu+4ftIx+as9hF71oYUqvHmG
	 WUSxqfzrKUDuZMK/tn/gtJFJkualAY7RKvJcFNwlmbuUAxh/tU8C9sKIggdBkRMaWMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TWB38kYs;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7EA606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 02:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TWB38kYs
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844e383so93858685a.1
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 18:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796782124; x=1797386924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zkGn73ZxJdBDNdYxKQAyJe9/FY023ueZz+DI3vPjCac=;
        b=TWB38kYs+biRxQYHFoax0+cZf9pqidspDiYiqM/19IYgCUD13RtX8DlpVIBHk0+cN0
         41Dv0p27hAiM8C/9BFOqeWR8pZXuXdsmQEH8mgp4jwbUMf5GyemAm/uDEIbTgtO66x5h
         lHnZZHyv1EVZwjnxJ0oHoIY43VzawingIBBuZdVIgAC61KDf7E1UI1qO7+MrzJrmiDcI
         tcxBTgIhLXi1t8p+dX9QRsZTdzNI56PVpDjeCrL8UfziQKamVRWefiSok3AxGK7SIdUF
         ZGrqu46Yjz0DxwYq4RjuHpLmon1iXx/rRhFMLMeZi0dEUnvFeXYWx/3aUJ5BiF0iEzba
         GY9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782124; x=1797386924;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zkGn73ZxJdBDNdYxKQAyJe9/FY023ueZz+DI3vPjCac=;
        b=wGGrstrGjS+ksv9fQW7NYlpkDuxQEXsyQjfdb/YVqIMEj8s0y8NP3q+3a1ED1/r5p6
         m2VN+tUKBxBDeDRppkOnWLa415CDbvP1obYOMravuW1zpOqsUwCvkgimpR5HkDOWaQkC
         u0GoaOgIxpquGtKEqYk3skezBm7gZmc0YJ/P8BeEkN22H0lSZM6h5EAxCD9Sz3qtrP+6
         bcmmnqYgdSHRgZkRbH1JpSj6yO6JfuE3/0V3BB5Emmevqi5xxadM/8BcxRFD55qZsVnT
         bxg79nEbuqCpODwVsdkMU9DgJwIvgebO7UJfEdSMsugQOJNpRzOPojL/ogr1tzRsveKA
         jVkw==
X-Forwarded-Encrypted: i=1; AL+hErGUQ+2YUXVhXaJWGWe9bRlBZJT5prOxLV8cPNl9Tjef4Chf0L16+f7Rv6y/sX/70tzJZUkFZFkXUBEB@vger.kernel.org
X-Gm-Message-State: APuU4Z+dZlSB8oBhuBOM2IYpEK38Nh5J8Nwp1FcVvHf3YlekE7YEFLX4
	++SoznYR4bGG2B8CXXrHo+avzp4I6e/khoYPjRFKA3WdLE0O52RHnaU46LFSNfcYGtcm5FxNVsG
	1LVam85iEpQ==
X-Received: from qkod9.prod.google.com ([2002:a05:620a:1669:b0:946:7d9:9d53])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:d8e:b0:949:6476:91da
 with SMTP id af79cd13be357-94ac2f68cbdmr258593485a.31.1796782123902; Tue, 08
 Dec 2026 18:08:43 -0800 (PST)
Date: Tue, 08 Dec 2026 21:08:43 -0500
In-Reply-To: <179630022795.3146.4180735893350917415@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202121422.3422569-1-tariqt@nvidia.com> <179630022795.3146.4180735893350917415@kernel.org>
Message-ID: <willemb.13e7e16e1d0c3@google.com>
Subject: Re: [PATCH net] net/mlx5e: Fix the missing WQE count of large
 striding RQs
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	willemb@google.com, dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org, 
	linux-rdma@vger.kernel.org, mbloch@nvidia.com, saeedm@mellanox.com, 
	saeedm@nvidia.com, tariqt@mellanox.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] The commit message says "The ICOSQ is already sized for the
>   UMR WQEs of the whole RQ, so posting them in one refill fits." That=E2=
=80=A6
>=20
> --
>=20
> net/mlx5e: Fix the missing WQE count of large striding RQs
>=20
> This commit widens the missing WQE count and loop counter in
> mlx5e_post_rx_mpwqes(), and the umr_in_progress, umr_last_bulk and
> umr_completed fields of struct mlx5e_rq, from u8 to u16. Before this, the
> u8 truncation limited each striding RQ to 255 posted WQEs even when the
> ring was configured larger.
>=20
> > diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/=
net/ethernet/mellanox/mlx5/core/en_rx.c
> > index 1586cb2404c01..63ac293bfceb4 100644
> > --- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> > +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
>=20
> [ ... ]
>=20
> > @@ -933,11 +933,11 @@ static void mlx5e_reclaim_mpwqe_pages(struct mlx5=
e_rq *rq, int head,
> >  INDIRECT_CALLABLE_SCOPE bool mlx5e_post_rx_mpwqes(struct mlx5e_rq *rq)
> >  {
> >  	struct mlx5_wq_ll *wq =3D &rq->mpwqe.wq;
> > -	u8  umr_completed =3D rq->mpwqe.umr_completed;
> > +	u16 umr_completed =3D rq->mpwqe.umr_completed;
> >  	struct mlx5e_icosq *sq =3D rq->icosq;
> >  	bool reclaimed =3D false;
> >  	int alloc_err =3D 0;
> > -	u8  missing, i;
> > +	u16 missing, i;
>=20
> [Severity: Medium]
> The commit message says:
>=20
>   The ICOSQ is already sized for the UMR WQEs of the whole RQ, so posting
>   them in one refill fits.
>=20
> Now that missing and i are u16, mlx5e_post_rx_mpwqes() can post up to
> RQ size - 1 UMRs in a single refill. Before, the u8 capped that at 255.
> Is the ICOSQ sizing really enough to cover this?
>=20
> In mlx5e_build_icosq_log_wq_sz() in en/params.c, the comment asks for
> (PAGE_SIZE - (max WQE size - MLX5_SEND_WQE_BB)) useful bytes per page.
> The code does this instead:
>=20
> 	useful_space =3D PAGE_SIZE - mlx5e_get_max_sq_wqebbs(mdev) + MLX5_SEND_W=
QE_BB;
>=20
> mlx5e_get_max_sq_wqebbs() returns a count of WQEBBs (up to 16), not
> bytes. With 4K pages that makes useful_space 4144, which is larger than
> PAGE_SIZE.
>=20
> So the estimate reserves no room for the page-edge NOPs that
> mlx5e_icosq_get_next_pi() inserts. For 10-WQEBB UMRs that is 4 NOPs per
> 64-WQEBB page, about 6.7% overhead. This calculation dates back to commit
> 0b9c86c78586c2. The 255 in-flight cap has been hiding it until now.
>=20
> Neither mlx5e_alloc_rx_mpwqe() nor mlx5e_xsk_alloc_rx_mpwqe() checks for
> room in the ICOSQ. Both just advance sq->pc and write sq->db.wqe_info[pi]=
.
>=20
> c->rq and c->xskrq share c->icosq, and both can be refilled from empty in
> the same NAPI poll. Two paths lead there:
>=20
>   mlx5e_xsk_disable_locked()
>     mlx5e_activate_rq(&c->rq);   /* while the XSK RQ is still active */
>=20
>   mlx5e_rx_reporter_err_icosq_cqe_recover()
>     re-activates both RQs
>=20
> I could not find a valid configuration that actually overflows.
> Power-of-two rounding and mlx5e_mpwrq_validate_xsk() seem to keep the
> footprint within the ICOSQ. The margins are thin, though. For example,
> with non-ECPF, 4K pages, umr_wqebbs =3D 10 and an XSK RQ twice the size o=
f
> the regular RQ, the worst case is about 4081 of 4096 WQEBBs.
>=20
> What if some device capability combination does go over? Then pc - cc
> would exceed the ICOSQ size, and in-flight UMR WQEs and wqe_info[]
> entries would be overwritten. mlx5e_poll_ico_cq() could also credit
> umr_completed to the wrong RQ, and this could underflow the u16:
>=20
> 	rq->mpwqe.umr_in_progress -=3D umr_completed;
>=20
> Would it make sense to fix the useful_space calculation, so that the max
> WQE size is in bytes, before full-ring refills rely on it? Or should the
> commit message be reworded so it does not depend on that sizing?
>=20
> >  	u16 head;
> > =20
> >  	if (unlikely(!test_bit(MLX5E_RQ_STATE_ENABLED, &rq->state)))
>=20
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261202121422.3422569-1-tariqt%40nvidia.com

PTAL at this Sashiko finding
