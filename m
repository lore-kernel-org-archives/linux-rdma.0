Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764104;
	b=yehrNFiW3rOPUXNrn7hlyIE0WZ4/zLibcY+ZpSEHJ2wW2Qgv2wVsF2tJ4LZXpiBadAhs
	 iCUhFTKH+1PhAuaXOFl99A8fMoCghUYMkEY18HqDp0Io3B82sAcycr66n1921AYMYzLTU
	 OSvKhnKLaWeAs+D6X71up5/nq2zU4IPsMlsaHaWKWH2HQTkfKHK5SnLa39ungSCsfYqC5
	 fjRyiKLSbr+aXoWvAW8pz+krYpIpGDLcp5OwkXMW/bTuGn3eCb8BivsZZYaG/dWWynk4k
	 uQbLusRkoglvfsV/yTsFlal/+JkisyorR8EAoUDLO/yk/9EaaJ/QSmyFUBvfT20/PFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764104;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9XObblrwpikwu9+NkB7IxfWmETusqEnwAHX7AI81Nq4=;
	b=JEQUqLrJM18FjmCg77iKoTRvaLFrTVQAq6lC1vTtXdtZPJTuW09I9oOUsVQ0YhLlP8ym
	 kwN2St+yCR+7jaIwQETwcmfc3AwgodfLXGQ8xCanJ1TQDCnM2Rtmq2BhJyyRubpmLxn6w
	 EpsdLcEi4SY5U8DLT0FuQiOtRq4CyUdgBnS16dVS9tsD+jPbfXId3LWAw91wzRWE7H5NE
	 x45XH008EQrJnFa0OW3woLkdUiFcvm+C87iiWS0WApGTjX++vLGL/p0/u6yQgpd3aNiUw
	 mG+V0Ws191Fdil5/YPB+Rz412nqj+FghpYt/5hL/gF5V+i8Zi1XP4/m9z6sujB1pbrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2I8Ip7P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F768606A31F
	for <linux-rdma@vger.kernel.org>; Fri,  1 Jan 2027 00:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2I8Ip7P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B49771F000C4;
	Fri,  1 Jan 2027 00:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764103;
	bh=9XObblrwpikwu9+NkB7IxfWmETusqEnwAHX7AI81Nq4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P2I8Ip7PJmFude5MQ85Fq6MhAe9HwnPoxRmmaM7PHjPqN3aBxAMAdMCjsEpgZS+zB
	 e/zpeGbiNpX2yooePiFh7GjpgUT3GqgdlgCHoC0lXdNSCOhkiFxHUWW84325LOO8zu
	 ksuMBE/VORDYlSDu2wKI2hmTJCi+DijcF14hu9npkGkBBX5ShiDrD4lY7otjQkYb8j
	 C/L5gANOgLx899yyoA5QGjpP0dzF+m17d5Yhm6+CJKgnZm/t+ZwyAm9A0TJYBD9EVY
	 2SZxuCzEflr2nfwvsB2pCw13tu1iF/bQXfpx1MnBVATVBktAY0WxHzAbr83ELg/9Xo
	 KVZ1/JdFwmgAw==
Message-ID: <sashiko-outbox-294398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/irdma: pin legacy queue memory writable
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20270101-irdma-cq-ring-writable-v1-1-5d5863600419@gmail.com>
References: <20270101-irdma-cq-ring-writable-v1-1-5d5863600419@gmail.com>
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
Date: Fri, 01 Jan 2027 00:41:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/irdma: irdma_reg_user_mr() preserves user ordering flags on
  queue rings
--

commit 15be9f6375d4e72b3f03b3fee6adc1bd31bce08b
Author: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

RDMA/irdma: pin legacy queue memory writable

This commit forces IB_ACCESS_LOCAL_WRITE in irdma_reg_user_mr() before
calling ib_umem_get_va() for non-IRDMA_MEMREG_TYPE_MEM registrations so
that legacy QP, SRQ, and CQ ring buffers are pinned writable.

> diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/=
irdma/verbs.c
> index 8e19f4fffc59d..3d540113cb56c 100644
> --- a/drivers/infiniband/hw/irdma/verbs.c
> +++ b/drivers/infiniband/hw/irdma/verbs.c
> @@ -4070,6 +4070,14 @@ static struct ib_mr *irdma_reg_user_mr(struct ib_p=
d *pd, u64 start, u64 len,
>  	if (len > iwdev->rf->sc_dev.hw_attrs.max_mr_size)
>  		return ERR_PTR(-EINVAL);
> =20
> +	/*
> +	 * Queue memory gets no stag, so the user's MR access flags don't
> +	 * apply to it. The device writes CQEs into the CQ ring; pin all
> +	 * queue memory writable, as the UMEM attribute paths do.
> +	 */
> +	if (req.reg_type !=3D IRDMA_MEMREG_TYPE_MEM)
> +		access |=3D IB_ACCESS_LOCAL_WRITE;
> +
>  	region =3D ib_umem_get_va(pd->device, start, len, access);

[Severity: Low]
Should this assign access =3D IB_ACCESS_LOCAL_WRITE instead of using |=3D?

With |=3D, user-supplied IB_ACCESS_RELAXED_ORDERING or IB_ACCESS_UNORDERED
flags pass through to __ib_umem_get_va(), which sets
DMA_ATTR_WEAK_ORDERING on the queue ring mapping.  Hardware rings such as
CQs rely on strict DMA ordering between payloads and polarity bits.

Assigning IB_ACCESS_LOCAL_WRITE directly also matches the comment and the
UMEM attribute paths, which pass IB_ACCESS_LOCAL_WRITE alone.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-irdma-cq-r=
ing-writable-v1-1-5d5863600419@gmail.com?part=3D1
