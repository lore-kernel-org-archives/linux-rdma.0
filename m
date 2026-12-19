Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675780;
	b=tfZNdZ4cALvdRSQYYk+jBwP77qrRs1DhpaKurYCqxmpPjIhmFv6s3pjpIdV+5JHU3GMv
	 WE1h6IU28AYQP0tIGtVEuAjLpApq+DWukYnPTgm7Mab371GEOU08meXfOjWGjXqGMv0+J
	 w3K6CvF1xyvlOsgRZA7gHYW4mGxJ9PJJa34cQhlrlxFT8u/DRdyZ1AF/iT55MZLUn/zjC
	 lvwiBbB9n/rUOv2ayX5ACdBvnywx28wsqD6AQd0B9WIkV9lQhJQunaUqakbhZMjsKcj0y
	 towY9C5oyIvlCLpqy1MRoFxh6Diecw9Uj2oviQZt8khH5DqisCo2iQEye6IR3plSAWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c7zxFO7VGdwtrUc1q3S3CEe/M/16Kqsfw45TQIpj8yQ=;
	b=uVfwHpUP8aEkwsPX5AHswHALu/dmAwXzDRMgoA5C/KY3vv0qTiXX9UqMaDtXCc04kBBW
	 SoUgPTOsm//8GeqI8VGWp/O3nZV1iGVg8h+JIBA/4FMzKf0xZ1ykwyFSJx3UrxmRnturt
	 bqnQ9xR/u55PY0guOiXEvJPdq+LjYcsC8wf6pmNQEMq1Q9eJdADoIudaPHGvudjYtWhpn
	 i7+YhrQ4rtAgA9IW5k6blBOfdYPkFmIgs77AFOKthh3R2+2KNvlfmbPuU2rxNZrC4vWQk
	 7VfaMVnyRP1MxbTZ9Wxo6bxDvdBpMaLBk9x3VixmBvNhVFS2AbKMNlFBae8XijhBZzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hd8RNoUc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B8B606A32F;
	Sat, 19 Dec 2026 10:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hd8RNoUc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A94301F000D9;
	Sat, 19 Dec 2026 10:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797675779;
	bh=c7zxFO7VGdwtrUc1q3S3CEe/M/16Kqsfw45TQIpj8yQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hd8RNoUcRK9lvLbtYBIhIf0eoaA2Rys65f2cg3M9Lsv2WUE20XcPONLrDpYRpx5CT
	 sbnFbFs0atnRsEQ3jbNkN4KE4M3tUW8Txw6QlhR2sCOBT5K6Q9A59AD6mbg6/P3wQ6
	 hUi6WsHx5MQIROVAo2XkEXICcDC/mg0ZJUNOPa9GMGGTh1/D0Wh2iSr5z2YklU8rbk
	 mOez2A40EZcA4U7zv8wb7UkFIBFesB4wsJi2LyfvaqJgP2xM+rrfV2XQHtzJno9IMO
	 LoMbVAJmvOBOXhWeV5S9h4rFS9GxAJs5YoDrxT+Go1fvJn8j25fKeLitdvuPUDl9ZR
	 jiFf8DbledNZQ==
Message-ID: <sashiko-outbox-279328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 1/3] xfrm: make the head private before the
 output path writes to it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261218102241.3268842-2-julius@bairaktaris.de>
References: <20261218102241.3268842-1-julius@bairaktaris.de>
 <20261218102241.3268842-2-julius@bairaktaris.de>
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
Date: Sat, 19 Dec 2026 10:22:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xfrm: double pskb_expand_head() on nonlinear GSO skbs with
  needed_tailroom
- [Low] xfrm: missing Fixes trailers for standalone skb header
  corruption fix
--

commit 3efa262696e1277717ececfb537c168bdc0cf40e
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
> every mode, family and transform of a bundle. Expand the head of the GSO
> packet of the crypto offload path with xfrm_skb_check_space() before its
> gso_type is changed, after the xfrm_output_gso() return, which segments
> the packet and frees it; xfrm_output_one() then finds the room made and
> does not expand the head a second time.
>
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

[Severity: Low]
This fixes header corruption on header-cloned skbs in the xfrm output
path.  Should it include Fixes tags?

  Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
  Fixes: d77e38e612a0 ("xfrm: Add an IPsec hardware offloading API")

> diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
> index 60ffe9549c094..fc3825b5500a4 100644
> --- a/net/xfrm/xfrm_output.c
> +++ b/net/xfrm/xfrm_output.c
> @@ -34,12 +34,13 @@ static int xfrm_skb_check_space(struct sk_buff *skb)
>  		- skb_headroom(skb);
>  	int ntail =3D dst->dev->needed_tailroom - skb_tailroom(skb);
> =20
> -	if (nhead <=3D 0) {
> -		if (ntail <=3D 0)
> -			return 0;
> +	if (nhead < 0)
>  		nhead =3D 0;
> -	} else if (ntail < 0)
> +	if (ntail < 0)
>  		ntail =3D 0;
> +	/* The mode and type outputs write into the head: make it our own. */
> +	if (!nhead && !ntail && !skb_header_cloned(skb))
> +		return 0;
> =20
>  	return pskb_expand_head(skb, nhead, ntail, GFP_ATOMIC);
>  }
> @@ -814,6 +815,14 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
>  			if (skb->inner_protocol && x->props.mode =3D=3D XFRM_MODE_TUNNEL)
>  				return xfrm_output_gso(net, sk, skb);
> =20
> +			/*
> +			 * The GSO type is in the shared info. Make the room
> +			 * of the first transform as well, so that
> +			 * xfrm_output_one() need not expand the head again.
> +			 */
> +			err =3D xfrm_skb_check_space(skb);
> +			if (err)
> +				goto error;
>  			skb_shinfo(skb)->gso_type |=3D SKB_GSO_ESP;
>  			goto out;
>  		}

[Severity: Medium]
Does this still call pskb_expand_head() twice for nonlinear GSO skbs when
dst->dev->needed_tailroom is non-zero?

skb_tailroom() always returns 0 for nonlinear skbs even after
pskb_expand_head() allocates extra space past skb->tail.  When
xfrm_output() proceeds through xfrm_output2() -> xfrm_output_resume() ->
xfrm_output_one(), the immediate second call to xfrm_skb_check_space()
computes the same non-zero ntail and expands the head again.

Because xfrm_dev_offload_ok() also accepts software ESP GSO over any
egress device, every nonlinear GSO ESP packet sent through a device with
needed_tailroom > 0 (such as WireGuard or a device inheriting it) incurs
two back-to-back GFP_ATOMIC head reallocations and copies.  Skipping the
ntail expansion for nonlinear skbs in xfrm_skb_check_space() or avoiding
the duplicate call between xfrm_output() and xfrm_output_one() would keep
this to a single expansion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218102241.3268=
842-1-julius@bairaktaris.de?part=3D1
