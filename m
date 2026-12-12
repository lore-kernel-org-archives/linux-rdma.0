Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038735;
	b=cC0ioEG5wAgAdU41Ksv6Ibjs8U90zX6soxUW9u7BzIzrHJyT5Pts7OrWwJyG0+HzVxBU
	 NqxvtPwG1aJxje8B/MD4X7GEpdF5D4JvFQKu/McsgHbkuM7W3UprBVc0cHNCMJ5SzQZHb
	 RNMB0KCvRRNbLwo3gS5PF/56TgfE4DgfvpU8DR/Tye5YmMFJLd9+rYdiVcqFInM3k6saA
	 j1h3zudKCD+kccMDuT/Qf6OtQCgo4GQcywzXmeduhJwjETT6orHHV3crA2FFqaz94Bpj1
	 meg2ajwZ4Rg/XFCFEoz/gRfJctkl5FywM+3OzzfhUvtqHOlW/+HADIstFErSPF8ONRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q9s52kE8nN3zvdOsbwP5H4UKubTJwSBvRd4JxTLV3AU=;
	b=Q0q6Nxv3yGJLC6A+sSsGBvupJvWmmdwgjDFLjvxFFwwwhw6e5cYdnVW3T+fbTK5SsOR2
	 Znyn1DGAsGLdJUuV7b8rvp/xsY2O1eujgdldVgEv2trhIQRpCrt5LBNiltsnSd1RvDR54
	 t7QTIZtlys5d6IJptMukgnRNkb47yW18Wu3RSejL6YZh8Vaiil9mBaY/WP/5YuGU/uen+
	 XbGGq9sQRidU7wleMWZDp70npOWSihBmhOwlYd7k3g4fKSrjujaMouwv8BVJetbhIJxNG
	 TEO1NVEu6HC11/IOgdIOsfCmZGYY9XyGAQY3razdEFcMepyRyUnIFMu5rLyJSIoCDTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2ijeA7a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294D3606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 01:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2ijeA7a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B65B1F00936;
	Sat, 12 Dec 2026 01:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797038734;
	bh=Q9s52kE8nN3zvdOsbwP5H4UKubTJwSBvRd4JxTLV3AU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y2ijeA7aUyweAdmlOJoOxK1yyzbm9TvjSFv0IvlCtpgwx7QCZzRP24Ucv0Ki3L3N3
	 El3P3W/35N93lam/ASrEfHRcIrfkzGfcODpKJk2XMfjCpg04xXmfE0qOeqKQptfz3Y
	 Sztdai6AzDVpRvGHPRVQ8eVl1WS8KUoQl9b1LCn96iJvjbHwX8mVrjTyQG1BLm+FZq
	 L01u8F0e+Z1W7ti86OiTT7iDdwMCLTX6EwBJ7uncA1oNeoB5Ql9SlZNPco/ndxyHxl
	 OxLl/Iqpip0IVF9csDoFmoVdGhs4NzNt8cJcZEEXbeD4ZsIB9FDKw5QekB3HLARoUX
	 6A4QQ8UyErEhA==
Message-ID: <sashiko-outbox-264862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net: mana: use software GSO for skbs that the
 hardware can't segment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hamza Mahfooz" <hamza@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261212010807.1539551-1-hamza@kernel.org>
References: <20261212010807.1539551-1-hamza@kernel.org>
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
Date: Sat, 12 Dec 2026 01:25:34 +0000

> __mana_start_xmit() hands every GSO skb to the hardware, but there are
> two kinds of GSO skb that it can't offload correctly:
>=20
> - An skb with a gso_size larger than the hardware's maximum payload
>   size. The hardware treats a WQE with an MSS of 0, or greater than
>   its 9K jumbo frame limit, as malformed and stops the SQ. The MSS
>   field is also only 14 bits wide, so a gso_size of 16384 is sent as
>   an MSS of 0.
>=20
> - An skb that isn't IPv4 or IPv6 (according to skb->protocol), i.e. one
>   with an in-band VLAN tag or with an 802.1ad tag, which
>   validate_xmit_vlan() pushes into the packet because the driver only
>   offloads 802.1Q tag insertion. The xmit path treats anything that
>   isn't IPv4 as IPv6, so for an IPv4 packet it zeroes the IP ID and
>   computes the pseudo-header checksum from the wrong bytes, and in
> [ ... ]
> Closes: https://lore.kernel.org/r/179633972649.3146.6197822221634880833@k=
ernel.org/
> Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network=
 Adapter (MANA)")
> Fixes: b803d1fded40 ("net: mana: Add support for vlan tagging")
> Reviewed-by: Haiyang Zhang <haiyangz@microsoft.com>
> Signed-off-by: Hamza Mahfooz <hamza@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212010807.1539=
551-1-hamza@kernel.org?part=3D1
