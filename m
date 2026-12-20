Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725142;
	b=05d7jUNinIOVnGDOUaZCxFXmGISq5S5bbi6vOJeeAs38M/m8hUFvnXvChJLw/OZUOpf/
	 v+SXXHyb6AcmyXPulv6PzTVPEKVPbm5xrLMK+F115hHzJ0Uu09Eybxgpy03CNmj5AUdDw
	 RVoKEcMx+BmXIzrpCmKz5dP8w4JOytoLGCWuq3Hnv4Tj2VvTHKXvn37VrPqz+2xvKJpIs
	 yNkqo2t7bKiUzE3Y4B5Uf0qeI5Wf1+s/AUf8WtcWnaB4HP+FELRzvFh/mHSQ618aD8mf9
	 t4hihpcOgSWM1vX4H7yZDZ/oaSs5Xxf1MIH7NNFZuVTI4CwWj56oq5c+G9OTP5gM21Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725142;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J1g8iQggA42sRJmsrZm07DJjjFDDpUg6Sje63uIzH8k=;
	b=KkYvGl9MxuPQWydzP8FPkTBxx9P30QHV7GmddyB7BqbwZER7eHSsnNN04SoYH/yDmb89
	 rmyQxGOBEPJ/Kev57xrifB9ADnHz1QVn+xSVywa31WlVDsy4bIZ9ipDrF6+GKGSGOAM5O
	 gTQ+w9Neoequ/ExgoedfF148utcj7cxnQIq4mS2aisc4zx5tAZQlVZj5nYUeCiKCu9Xg3
	 2DRCuhwHKbMPubu8S0h8Jsf1/CRUMrkJya7IQFc7QZP33Xms6c58FeNYCsfxMUOt6f81Z
	 0ynRwSQ2phcLfNeoaqqBa7Z+nZRtKXhRMfk5p6j0cONHg0NbpCKLmg3k/nwNkSs3RzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j/SOX4w6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5070606A32F
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 00:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/SOX4w6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E6521F000D9;
	Sun, 20 Dec 2026 00:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797725142;
	bh=J1g8iQggA42sRJmsrZm07DJjjFDDpUg6Sje63uIzH8k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j/SOX4w66ML9LH/iixrJzaX8Q32w3vZrtfOSfZ3oQx/dnzoIW7b0tar7CwvJhWU3g
	 qNwmFUucdP+HyOmMqAtv8kTwu6fizYizepF+PnDSJx0aHuVRyZygG0f6aJLp0hi9/w
	 dT2F65TirTev4usV7X7Vf1qM2t1StWHeA+CG5KhoE2x/tIO9eXK+WWizMB8U1U4Xra
	 pLnpi2xC0+t1kRrqJwzWA1/vyw+TRsDdawTN4ejIpIi4ul9weR7+XN5zrQpaSedmtb
	 1W7kCnjEDQuG/zynChnEW4TBhmA/O5FjaNTGOYDN3wC9isnofYgc5MbOeCG0dkWJ35
	 UHbNG2wkmIr1A==
Message-ID: <sashiko-outbox-279948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] IB/rdmavt: Fix lock order inversion in
 rvt_ruc_loopback()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261219235046.3711200-1-sashal@kernel.org>
References: <20261219235046.3711200-1-sashal@kernel.org>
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
Date: Sun, 20 Dec 2026 00:05:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] IB/rdmavt: unnecessary r_lock on entry and rnr_nak in
  rvt_ruc_loopback()
--

commit 391b95aa25f77947c1b6210fb5659230ae5429fc
Author: Sasha Levin <sashal@kernel.org>

IB/rdmavt: Fix lock order inversion in rvt_ruc_loopback()

This commit changes rvt_ruc_loopback() to acquire sqp->r_lock before
sqp->s_lock whenever locking the sending QP, fixing an ABBA lock order
inversion against callers such as rvt_modify_qp() and rvt_reset_qp().

> diff --git a/drivers/infiniband/sw/rdmavt/qp.c b/drivers/infiniband/sw/rd=
mavt/qp.c
> index 3602b9ff2196a..ba2c496db7bf6 100644
> --- a/drivers/infiniband/sw/rdmavt/qp.c
> +++ b/drivers/infiniband/sw/rdmavt/qp.c
> @@ -2922,7 +2922,8 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
>  	qp =3D rvt_lookup_qpn(ib_to_rvt(sqp->ibqp.device), rvp,
>  			    sqp->remote_qpn);
> =20
> -	spin_lock_irqsave(&sqp->s_lock, flags);
> +	spin_lock_irqsave(&sqp->r_lock, flags);
> +	spin_lock(&sqp->s_lock);
> =20
>  	/* Return if we are already busy processing a work request. */
>  	if ((sqp->s_flags & (RVT_S_BUSY | RVT_S_ANY_WAIT)) ||

[Severity: Medium]
Does rvt_ruc_loopback() need to take sqp->r_lock unconditionally on entry?

A peer loopback sender holds the target's r_lock with interrupts disabled
across the entire rvt_copy_sge() transfer, which can be up to 2 GiB.

When two local-port QPs exchange traffic on different CPUs, taking
sqp->r_lock at entry forces the sender to spin with interrupts disabled
until the peer finishes copying, serializing bidirectional transfers into
half-duplex and stalling even early exits.

The rnr_nak path similarly takes sqp->r_lock only to share clr_busy, even
though rvt_add_rnr_timer() only requires sqp->s_lock.  The RVT_FLUSH_SEND
path also now holds sqp->r_lock across the entire flush loop instead of
per WQE.

Taking only sqp->s_lock on entry and on rnr_nak preserves the r_lock ->
s_lock order, with only the cold RVT_FLUSH_SEND branch (after RVT_S_BUSY
is set) dropping sqp->s_lock to reacquire sqp->r_lock then sqp->s_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219235046.3711=
200-1-sashal@kernel.org?part=3D1
