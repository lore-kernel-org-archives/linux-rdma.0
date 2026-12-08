Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762322;
	b=FgYrg1PGJ8WXMq1Oq++fNUd8ZI5QC5O5JcHCNxc5mWqXLjht7b2P9bg9VAy7DmyFEMbR
	 06dCboziDEZj+0Ox+VYVfZV8s3NJXgqHuxB9EItg/H/d37UsFtTQ1dMqgTXTrFxHTBXDD
	 9hyc7TJn60rrwL/G8G3HvgxuYcRrXKiBcP4LVqksincAQf4ku3UnJpehHYa4tHZiNz81v
	 aJWTuQIMHNXsKfRtBSSYgN/GSmq3TFfEApLhevumQFM8vn/hrVIt0OGuvAQDwboVn7e/s
	 tJHF5f58xZBLURRyYQe/j8sdOAJ4SU1wrNQEj9mexDQyDIG546yGbFsMry+WacVuKgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762322;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sQF2rng6ptmr9FE5aGZW0fVWDxDmJhPh64r1rKW4ecI=;
	b=kT/v3CF7LPLeBhygspynIpfpU12jJmMekgQVGGx1aMHFRANoqhwXFd06h3JWS27O6HY3
	 wNC0k8T6ZCEfwuxADW7nrD1sAacmJ+WdYDBge6AOvL7oSqj1nOEAJxQIqpSTtxW7kT5UC
	 8+7JSXglwemEggeRxveF3cnYVU63/fnTw5z6KhpegU30wMQJDrAbsfouCQlJUsF83RS5F
	 53zJMiCJHCxGMC1l8SOXUGfIhD94OpZwNN27k1p8HEOowmGfHoAHwdp1p37Cuv+dumO9a
	 C3sreSoEKx4SxDY9KGCFrrYHa6U1WTylUbldi5I77IGDnVUSZ/wKu2SNyo/I1gncrTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ur3CgZru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4763606A681
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 20:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ur3CgZru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AC521F00A06;
	Tue,  8 Dec 2026 20:38:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762322;
	bh=sQF2rng6ptmr9FE5aGZW0fVWDxDmJhPh64r1rKW4ecI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ur3CgZruQq8IlL8uyvTsdbiEh+0o7zFFfShziT/iyvIOAm57CVNhzcsbE9safjj99
	 F+tewOLzW6+n1D+Jh/CSs8AxkOHNtmOrAyZq25bGaWiD4DlaZDj/1jMSeAjyhuDFmR
	 2wcvZw1yqBKcWYa0RWHVRsObbfqKPCZjlm8fEm9RQryXKgchWMfGU1UJHMgPZ4IEdN
	 XyKBtwcwYPC4FeGsEIeJm/fMxzg4a58zQUjgW6qWYvivZl57fcuzJA8nGZur4ssJMX
	 rtVYMuGKeJGSeY9qdjE3rgEw2YYj2IflwZp+ikJ1pEMcBsdbPDthLxEY4WhXrPwOmj
	 OM2+M9QzdLVZA==
Message-ID: <sashiko-outbox-257437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next V5 6/7] selftests: net: gro: Add PSP
 encapsulation and encryption
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261207203614.1309090-7-tariqt@nvidia.com>
References: <20261207203614.1309090-1-tariqt@nvidia.com>
 <20261207203614.1309090-7-tariqt@nvidia.com>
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
Date: Tue, 08 Dec 2026 20:38:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: net: gro: psp_encapsulate() iph->check-- wraps 0x0000
  to 0xFFFF
--

commit d7f1461d2fee82ef89a658f42be0260e918d3d84
Author: Cosmin Ratiu <cratiu@nvidia.com>

selftests: net: gro: Add PSP encapsulation and encryption

This commit adds PSP transport mode encapsulation and OpenSSL-based
software encryption to the gro selftest, along with PSP-specific
coalescing test cases.

> diff --git a/tools/testing/selftests/net/lib/gro.c b/tools/testing/selfte=
sts/net/lib/gro.c
> index 5aaf7a897b0bf..1bf4015d60306 100644
> --- a/tools/testing/selftests/net/lib/gro.c
> +++ b/tools/testing/selftests/net/lib/gro.c

[ ... ]

> +static char *psp_encapsulate(const char *pkt, int *lenp)
> +{

[ ... ]

> +	if (proto =3D=3D PF_INET) {
> +		struct iphdr *iph =3D (struct iphdr *)(psp_scratch + ETH_HLEN);
> +		bool bad_csum =3D checksum_fold(iph, ip_hlen, 0) !=3D 0;
> +
> +		iph->tot_len =3D htons(ntohs(iph->tot_len) + PSP_ENCAP_LEN);
> +		iph->protocol =3D IPPROTO_UDP;
> +		iph->check =3D 0;
> +		iph->check =3D checksum_fold(iph, ip_hlen, 0);
> +		/* Reapply csum corruption if needed. */
> +		if (bad_csum)
> +			iph->check--;

[Severity: Low]
Can iph->check-- leave a valid IPv4 header checksum when checksum_fold()
returns 0x0000?

Decrementing uint16_t 0x0000 wraps to 0xffff, which is equivalent to zero
in ones-complement checksum arithmetic and still validates as a correct
IPv4 checksum.  If updating iph->tot_len and iph->protocol produces a
recomputed checksum of 0x0000, the ip_csum test sends a valid checksum
instead of a corrupted one and fails.

Flipping a bit with iph->check ^=3D 1 avoids mapping 0x0000 to 0xffff.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207203614.1309=
090-1-tariqt@nvidia.com?part=3D6
