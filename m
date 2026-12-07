Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663729;
	b=FKm7RY69khZkx+UYvGpMmB2dMBSyv7HxDDwYI1TulFoqxUc3+AwPt1ycJNCHO2U0zNGa
	 fWIVhkrTFwrwZQYaNERQ7lqYn8C4YYH+X8/cNddM0xSmoBB0wCt0sPyKuorkV2mL5OEB+
	 P0vRbhls5MiOr2q8M+c+PrmDYogKBETDjJkrmqY4D73Ao9Jq/+9E195aH96WPq5mXnzef
	 y03FQAOgL4jqBWyU5QE+UdFVmWvxGG2QCxpBwSKq3YgVPiPMNDooDaG2zVi9XW5LbPi2y
	 5AsHhc1tWNb3QgSWc6XuIBtxSfzW1zL1u0Bs69wdMoztG5vv/24eHASL/8juhgY9IKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663729;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OyW3Zk967e3YFr6uD/Sq4WGA0LHu/KSwF73mnAk7rjw=;
	b=Bnc/U+pZNvK4PJZo3GbXHRFXX9zMQLI0y5wykZfknSUR+Te+zY71Kzb5sZB4C5wpOCR+
	 YHW0VUvMH8QIc4LhF1UoQFrlqcU1nSyxbwPNdTveQpjj3DQTxZPNz+WD4Yx3jYHiMXnsg
	 IRIvoBc7mj84/rKGQOVicXuZohKrmH+fgFXVj3JAausw2L8ww/yYR/ORVkinjp/uBG1wb
	 sHPt+G/+L86LBKTNA2hmMP+UJEFutqLoC0ubzbQp66RhBLFqq8B1Xz7Z0+cUE8/WYeAvu
	 xogli767jXHyOX6P/K0otvnpvahVPROYSUlaDkwSOUXJqNRrt4/1ZAWXUh36vV8wZ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1I9wxml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B314606A31D;
	Mon,  7 Dec 2026 17:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1I9wxml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFE851F0093B;
	Mon,  7 Dec 2026 17:15:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663729;
	bh=OyW3Zk967e3YFr6uD/Sq4WGA0LHu/KSwF73mnAk7rjw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D1I9wxmlWRKmg8BxqBcaZbkXYqMjhHHGrBP5CmA/zrQJy6ttp4tjjwMaB4r73dOsT
	 t+iBA0VXUAvrgKWOSCKMAwmj2Hg2GDWPp5CjQVFz9hy2MTfBEgRPWm1XhWp1W8NqHF
	 w4JzzaIpTCL6u0FIgGz1nw27YsMUXIKfkWFTVuFUN2fe/NyZnrkX+AKH7p47w3DF4U
	 Be+k2x96pf1FckQSvp2oI/SeeRfaL7LvoUQRW9Vd/Q6Yp8CRv2Yv549CuFO2Uv2AZo
	 1hW7n7cB1TXMdDbKLGHyYW26rcUTXC5f9qjJqwEIGDDKVPjDT8grca0droMANowocr
	 Rsay7D3GiNxdg==
Message-ID: <sashiko-outbox-254568@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 1/3] xfrm: unclone the header before the
 offload path sets SKB_GSO_ESP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261206165742.2696132-2-julius@bairaktaris.de>
References: <20261206165742.2696132-1-julius@bairaktaris.de>
 <20261206165742.2696132-2-julius@bairaktaris.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:15:28 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] xfrm: premature skb_header_unclone() before xfrm_output_gso()
  fallback
--

commit bbc3815ae59ce422611dee6744bbcd78f1aad6d7
Author: Julius Bairaktaris <julius@bairaktaris.de>

xfrm: unclone the header before the offload path sets SKB_GSO_ESP

This commit calls skb_header_unclone() on GSO packets in the ESP offload
branch of xfrm_output() before SKB_GSO_ESP is ORed into
skb_shinfo(skb)->gso_type.

> diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
> index 60ffe9549c094..f4419ff8dda03 100644
> --- a/net/xfrm/xfrm_output.c
> +++ b/net/xfrm/xfrm_output.c
> @@ -796,6 +796,13 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
>  	if (xfrm_dev_offload_ok(skb, x)) {
>  		struct sec_path *sp;
> =20
> +		/* SKB_GSO_ESP goes into the shared info */
> +		if (skb_is_gso(skb)) {
> +			err =3D skb_header_unclone(skb, GFP_ATOMIC);
> +			if (err)
> +				goto error;
> +		}
> +
>  		sp =3D secpath_set(skb);
>  		if (!sp) {
>  			XFRM_INC_STATS(net, LINUX_MIB_XFRMOUTERROR);

[Severity: Low]
Does calling skb_header_unclone() here unnecessarily expand the head of
encapsulated GSO packets that fall back to xfrm_output_gso()?

Further down in xfrm_output(), encapsulated tunnel-mode GSO packets
return early without modifying gso_type:

net/xfrm/xfrm_output.c:xfrm_output() {
	...
	if (skb_is_gso(skb)) {
		if (skb->inner_protocol && x->props.mode =3D=3D XFRM_MODE_TUNNEL)
			return xfrm_output_gso(net, sk, skb);

		skb_shinfo(skb)->gso_type |=3D SKB_GSO_ESP;
		goto out;
	}
	...
}

When a header-cloned encapsulated GSO packet hits a tunnel-mode offload
SA, xfrm_output_gso() segments it and immediately frees the skb via
kfree_skb(), wasting the pskb_expand_head() allocation and adding an
extra -ENOMEM drop path.

Moving skb_header_unclone() into the existing skb_is_gso(skb) block
right after the xfrm_output_gso() return would avoid both the wasted
allocation and the duplicate skb_is_gso() check, as the error label's
kfree_skb() already cleans up sec_path and the xfrm_state reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206165742.2696=
132-1-julius@bairaktaris.de?part=3D1
