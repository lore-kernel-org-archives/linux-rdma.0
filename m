Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770169;
	b=zfwEI9xLIqyWJnsbG9LW8SW4V8a1uDJeu0lh+eT298F2I/UbLwnWY0nAT6tvQGItWGHI
	 VN30w2u6R4lsFECevFz8PpfNP20lslX+cnVlxP037YXebl5XUeLv+JqCnX5UJiDA79Nrs
	 SnDTcNHU/i2zeuXMEgLY523pRRfPdbUu2nVFGPvKDB8SRqvuy9jwTuPVPXgEwxZHEJ4Jx
	 f1SGmXfkpRUkmGMO9wkwqGAwN+N8+xgeTbcdgphT2M4WEyA73uGngbbvs2XtR4s7sT0c0
	 VPZqGh4WVg+s+1xmosHOlsFWpXsPyVbA4aPJPOqN3Ami9/nkGXzWJDBaERc38bWAKUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p69AjmmY1ZmlZ740SQ3KpNHR6vJi3Dfrx2ErvPaEnuo=;
	b=jKFkO+X0AqT0BpFMe/+RO5rLfs/c9mN6W7W+kqDiQ2Bc4o7+ZhIRUc/+YdDXczqwySAc
	 2/k/PItltK/FAamvuVTaGR7IA93XwgkvZDYzR3B8QL1970sSsCgGzCUnJGt/8wkKZjzpR
	 QQUtpviE4tYRzbsheH8GdNq61jcoLxCKkW6x3x8YtPAWxD7zxiAb33540NIJS5ffNAn/Y
	 nPaySjKdxqi3tKeQJk1kDwoYkcnGejBfda6pwkUYYOQl1K3TRu6ERHvpl2TbmiULZ3cIU
	 nm76gIZjuvsro54hwto3g0EZTeUhUSKHYgieXZ+o6i+AaLlgdG2IDwI3NkTrPgZyT1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiWkjOeg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DDF606A689;
	Tue,  8 Dec 2026 22:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiWkjOeg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45DA01F0092B;
	Tue,  8 Dec 2026 22:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770169;
	bh=p69AjmmY1ZmlZ740SQ3KpNHR6vJi3Dfrx2ErvPaEnuo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DiWkjOegVFVn23pItgMdauCxUAT3eWwGayymtc61Jw/LLnNbjzYuSDYZazDydwudD
	 ePuxxk2R4xC5iz5XB6vnyr6icCem92RmvzWJyYpZldt0L85pDYCac3wZ/juFVSDcIb
	 sdHM1sZyulcR/GJagaNj8y6Hn+xbgzopvR1IYW922AFBOaCdF7sgcERhAFM+8iyaeB
	 ldP9TdXsMS/g0iNxB/7YXtgnFU0rOzcEOReHKG+i9zGODEgdZpunVxI7a0fZXRQn6h
	 HhvzjMwhz8/UEVwMX5zQoctyopkrnqIapngzXDYgT5UiVsgxnNGIKWF8rudgEuXMwu
	 TV8yf25Av0S4g==
Message-ID: <sashiko-outbox-257644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 13/13] Documentation: networking: psp:
 document socket-less associations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261207224731.1740952-14-toddfreed@meta.com>
References: <20261207224731.1740952-1-toddfreed@meta.com>
 <20261207224731.1740952-14-toddfreed@meta.com>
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
Date: Tue, 08 Dec 2026 22:49:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: psp: docs omit METADATA_PSP dst retention rule for Tx
  drivers
--

commit 145b804d056cc1a4d26a118a7a18bcac10b8c4a9
Author: Todd Freed <toddfreed@meta.com>

Documentation: networking: psp: document socket-less associations

This commit updates Documentation/networking/psp.rst to document
socket-less PSP associations, their netlink commands, the psp tc action,
flower matches, and PSP statistics.

> diff --git a/Documentation/networking/psp.rst b/Documentation/networking/=
psp.rst
> index ceb1e232317fc..f7f8ddd62eac3 100644
> --- a/Documentation/networking/psp.rst
> +++ b/Documentation/networking/psp.rst

[ ... ]

> @@ -199,8 +341,11 @@ device key twice), to avoid potentially using a SPI+=
key which previous
>  OS instance already had access to.
> =20
>  Drivers must use ``psp_skb_get_assoc_rcu()`` to check if PSP Tx offload
> -was requested for given skb. On Rx drivers should allocate and populate
> -the ``SKB_EXT_PSP`` skb extension, and set the skb->decrypted bit to 1.
> +was requested for given skb. The association comes from the skb's socket
> +or, for socket-less associations, from a ``METADATA_PSP`` dst which the
> +core keeps on the skb for the driver to use. On Rx drivers should
> +allocate and populate the ``SKB_EXT_PSP`` skb extension, and set the
> +``skb->decrypted`` bit to 1.
> =20
>  Deferred Tx key deletion
>  ~~~~~~~~~~~~~~~~~~~~~~~~

[Severity: Low]
Should the Deferred Tx key deletion requirements below also require drivers
to retain the skb and its METADATA_PSP dst until Tx descriptor completion?

That section only requires a PSP skb to remain socket-owned and not be
orphaned until its Tx descriptors complete. For socket-less associations,
the skb instead pins struct psp_assoc via the METADATA_PSP dst kept by
__dev_queue_xmit(), and PSP_ASSOC_DEFER_TX_KEY_DEL is never set for them.

If a driver calls skb_dst_drop() or frees a socket-less PSP skb before Tx
completion, metadata_dst_free() -> psp_assoc_put() can drop the last
reference and invoke psp_dev_tx_key_del() directly without waiting for the
BQL grace period while key references remain in the Tx ring.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207224731.1740=
952-1-toddfreed@meta.com?part=3D13
