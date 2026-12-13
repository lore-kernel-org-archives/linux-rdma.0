Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179120;
	b=CiTzNwIq08Exd4Lpt9xUXr29BMBRbenTwZKVWYdZTm4i7yBMaC9hAwbSbhM0V9Mbijsx
	 yBQEox7lMavXiAKQp03PS0fQWyewoSsf/aXx2HLftjeZNJApUO0u+Xsk4smzCgNHUgraQ
	 Wxi1XzgHsZa9v3b1Uv7gP3EXbIWnD/BrRa17uaZAlUeGrhUAuhGarP2T3JXfWtykS4HWU
	 1NoUEKzhG5X3XqEucmade3S0ZJCJG19qeLC0D5Ho1EdxNIzqsEGkHBbbX1YBzllvV6fxx
	 XCMKjOsfbI7mkXeB1zC9iY16QFEMhMKSjS59nNvoKfLGbjYk2i5PtBYgtZHeNjBw8RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179120;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C3IFJIQbt+/WMlUW1S6vhlPfFiQwKWOg3PqYF3iU4+4=;
	b=Ve7JZjvrHsSsHDhfCMFFrP4aId0DNI0zUK52QT7vyIUkWhr4WUjVY8i6MQ6Vw/wg/xSM
	 tuVSbVsQyDL6T1P0NczpVFDODwDMFSB2AD4JlZcjupW/y2i8zWO7xrhB3papFCxVkiTRW
	 RzLplEysLIrCOb9p46e/ePp8FuMg+nsmEL3S1qCKGOFNLkuEjX7Wgnf42I9N3sbaJ5oK/
	 2Z/y56wjPtd9H3i0kWER4459j1tFEdCaWxCIV8rvn9fQhk9k+JfCUYo8iD8IRdw4HXxKn
	 gs/LeIph+DMTED6QU9DWeDlnSXmvHkWHFZHQnIGNaxF3u8I0BwkEihD8IxD6iCI/W2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFEVcQ2x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989AD606A31D;
	Sun, 13 Dec 2026 16:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EFEVcQ2x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E6021F00936;
	Sun, 13 Dec 2026 16:25:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179120;
	bh=C3IFJIQbt+/WMlUW1S6vhlPfFiQwKWOg3PqYF3iU4+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EFEVcQ2xJNw1gPoVWMIn1vOoTgjvCS1Bmeft5sl+PUVc1SKjyqudOsd8iIqfQTzhm
	 VEMkz1qmkfNhcaEgNLSbqR06g+pGxn1kA5Ml+Je1oBrn8sToNnIEZ2Io0QaYRUcZqX
	 52A/ZDfcRR7sM+YDFDLlkACZZYP8ShWJe9dNunakzubS8JvuFo6eQ9HlrJBrMbWQ6o
	 8j7agtZSt/YEuF69yVO5Jp8k7Dn/OiBdV1Q7h5SF4T7SYBw5Er8YCuMjlnch48HeIE
	 pcjFITFeHvNQDYkFFC1OfxjUynaf7LQ53dwOn0elbxFFRBds/5wje4CsUDE2lEOe5p
	 tD20/wAeaxb4g==
Message-ID: <sashiko-outbox-266954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v7 1/3] xfrm: make the head private before the
 output path writes to it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261212162501.3576906-2-julius@bairaktaris.de>
References: <20261212162501.3576906-1-julius@bairaktaris.de>
 <20261212162501.3576906-2-julius@bairaktaris.de>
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
Date: Sun, 13 Dec 2026 16:25:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xfrm: double pskb_expand_head() on header-cloned GSO packets
  in xfrm_output()
- [Low] xfrm: missing Fixes trailers for standalone skb header
  corruption fix
--

commit ec8f5feb8559df1dfa562e99158bbab4cea472a3
Author: Julius Bairaktaris <julius@bairaktaris.de>

> xfrm: make the head private before the output path writes to it
>
> xfrm_output_one() writes into the head of the packet it transforms: the
> BEET mode output writes the new IP header over the start of the old one,
> the transport mode output moves the IP header towards the head to make
> room for ESP, and ESP writes its header behind it. xfrm_output() also
> ORs SKB_GSO_ESP into the shared info of a GSO packet for crypto offload.
> xfrm_skb_check_space() expands the head only when headroom or tailroom
> is short, so a packet that arrives header-cloned is rewritten under its
> clone.
>
> An xfrm interface hands the packet it transmits to dst_output(), and a
> packet socket on the interface has taken a clone of it in
> dev_queue_xmit_nit() just before. A packet forwarded into the interface
> keeps the headroom it arrived with, and when it is not CHECKSUM_PARTIAL
> nothing unclones it on the way. With a BEET mode SA, a packet socket
> without a ring then reads IPv4 and IPv6 headers that start with the
> outer destination address and the ESP header.
>
> Let xfrm_skb_check_space() expand a header-cloned head as well. It runs
> before every mode output, type output and offload encapsulation, for
> every mode, family and transform of a bundle. Unclone the GSO packet of
> the crypto offload path before its gso_type is changed, after the
> xfrm_output_gso() return, which segments the packet and frees it.
>
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

[Severity: Low]
This fixes shared-buffer corruption on header-cloned skbs in the xfrm
output path.  Should this include:

  Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
  Fixes: d77e38e612a0 ("xfrm: Add an IPsec hardware offloading API")

> diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
> index 60ffe9549c094..318a4873bbe65 100644
> --- a/net/xfrm/xfrm_output.c
> +++ b/net/xfrm/xfrm_output.c

[ ... ]

> @@ -814,6 +815,10 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
>  			if (skb->inner_protocol && x->props.mode =3D=3D XFRM_MODE_TUNNEL)
>  				return xfrm_output_gso(net, sk, skb);
> =20
> +			/* The GSO type is in the shared info */
> +			err =3D skb_header_unclone(skb, GFP_ATOMIC);
> +			if (err)
> +				goto error;
>  			skb_shinfo(skb)->gso_type |=3D SKB_GSO_ESP;
>  			goto out;
>  		}

[Severity: Medium]
Can this cause a double pskb_expand_head() on header-cloned GSO packets
that need extra headroom or tailroom?

skb_header_unclone() calls pskb_expand_head(skb, 0, 0, GFP_ATOMIC)
without reserving space.  After goto out, xfrm_output2() ->
xfrm_output_resume() -> xfrm_output_one() -> xfrm_skb_check_space() calls
pskb_expand_head() again when nhead > 0 or ntail > 0, freeing that head.

Because xfrm_dev_offload_ok() returns true for software ESP GSO as well
as hardware crypto offload, this doubles GFP_ATOMIC head allocations and
linear copies on cloned GSO packets such as forwarded GRO traffic over an
xfrm interface with a packet socket attached.

Since nothing reads skb_shinfo(skb)->gso_type before
xfrm_skb_check_space(), setting SKB_GSO_ESP after xfrm_skb_check_space()
in xfrm_output_one() would handle both uncloning and space expansion in a
single pskb_expand_head() call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212162501.3576=
906-1-julius@bairaktaris.de?part=3D1
