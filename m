Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705077;
	b=lvnvVsi8hAs4LnmK6iOm4DYO9F6myq55EIaXlr7NrJWabV4HIg5iDFL7unZTYJ78MG9k
	 6LtbGgLhFIURhSBw681dc6dXdDRJxcVsbaaqHkncA7mIp543eKRSfsS5qBX1+i6WzozVR
	 p5au2dd/1mGv0IeLBnQxZUKzP+dM8ziZgTCzYRD3T/+82QNCktlP9rv6o5N8+duviUsRw
	 Z7hzWiIeMnwnWAtCJFjb1PXfN6FBzNRtUbMxiNAUFIfsY0a5Nvdun3ofMtjZjAiR66fag
	 LFEQAlSD8wn5GHkfQZbC/OjuCKCTcUpz2AbqTjcSdT8CvzJc8jag4DghJQUOOGk23og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705077;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T02eYtesrL6IyelyQ0Qc4TWnCwgE7MvQp7/H4Ti4K9I=;
	b=PrCMskgazluvlqojVYQlCEUx3Vzkl8ka9wQkhLtsj/kRWJaHTSgTQv19dC3SN9ccTGRL
	 +qguWusrjpPp/PMh+Om82MFgCfOdRzOg2favDanMdX7rj6jZApIIvInNnE1Mw9Q18gGAD
	 6jgojdysl7lluszpS9vWHb0la8cIYbvSWvMbFXihhuPjBaQrZSrwOqB08DUuZn5Q+5DcO
	 t34OZ9GsdG1gqUdBVjebjiVpMZ8pT2j7/Qc/Y7X01R+5aeP1iSi7oPWPW3JbjAwFAw3LL
	 TkamAD2jkugkwtBQ2hPN2mntUGonP1nN8rwBAAEXzNANzMyrzWNY2FPIclWDBTxjrfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJ6lJy58;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB882606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 08:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJ6lJy58
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A01FF1F000DA;
	Thu, 31 Dec 2026 08:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705076;
	bh=T02eYtesrL6IyelyQ0Qc4TWnCwgE7MvQp7/H4Ti4K9I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lJ6lJy58arIOCrUXKt+qmkMzpXzmywJryq/AXIKwrKUCtck+BH2GVCZ2AM8ROAE4e
	 QWbMF/gpRyUUxM2CUbZjrYTppRw2bEugt8qoQXrkY/8maVi5JH2YbnHH1/tFIUd3Nn
	 QonXPwH7Mq00q/hF7TQoWXhi3cEHW+i98AB+FXaORQG04JKWbPPjJWhrwyupQbLb6/
	 vDmafzGo1QY96biN3HgOcKEM3m1UFCGVR5Oe8a0h32OGd0HpocoLtQaRKGpxv2OIIX
	 nexHg/fbqOQWGzNIkMUOCw7pXnbCBFwJM3jBRL7laO4B5wCD8CPgdcVP7wVAqCEVs8
	 Np27ksr1jPhKQ==
Message-ID: <sashiko-outbox-293709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/cma: Fix AF_IB address comparison in
 compare_netdev_and_ip()
Reply-To: sashiko-reviews@lists.linux.dev
To: ElaineLai <laiyuhui@huawei.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261231073404.2114326-1-laiyuhui@huawei.com>
References: <20261231073404.2114326-1-laiyuhui@huawei.com>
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
Date: Thu, 31 Dec 2026 08:17:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] RDMA/cma: Fixes trailer cites fc008bdbf1cd instead of
  876e480da2f7
- [Low] RDMA/cma: unnecessary AF_IB entries inserted into IP-only
  id_table
- [Low] RDMA/cma: open-coded memcmp() instead of ib_addr_cmp() in
  compare_netdev_and_ip()
--

commit b5e85a58a5dd086906c48a5239384f395bdac411
Author: Lai Yuhui <laiyuhui@huawei.com>

> RDMA/cma: Fix AF_IB address comparison in compare_netdev_and_ip()
>
> compare_netdev_and_ip() compares destination addresses only for AF_INET
> and AF_INET6. Any other address family, including AF_IB, falls through
> to "return -1" even when two keys are identical. This breaks the total
> order the rbtree comparator is supposed to provide.
>
> An rdma_cm_id with an AF_IB destination on a RoCE device is inserted
> into the global id_table by cma_add_id_to_tree(). Because the comparator
> never returns 0 for such keys, node_from_ndev_ip() can never find the
> entry again, so cma_remove_id_from_tree() silently skips it while
> _destroy_id() still frees the rdma_id_private, leaving a dangling entry
> in the rbtree. The next cma_add_id_to_tree() traversal then dereferences
> the freed object in compare_netdev_and_ip(), triggering a KASAN
> slab-use-after-free.
>
> Handle AF_IB by comparing the GID (sib_addr), matching the existing
> IPv4/IPv6 behavior.
>
> Fixes: fc008bdbf1cd ("RDMA/core: Add an rb_tree that stores cm_ids sorted=
 by ifindex and remote IP")
> Signed-off-by: Lai Yuhui <laiyuhui@huawei.com>
> Reviewed-by: tang hui <tanghui20@huawei.com>

[Severity: Low]
Should the Fixes tag cite 876e480da2f7 ("RDMA/cma: Distinguish between
sockaddr_in and sockaddr_in6 by size") instead of fc008bdbf1cd ("RDMA/core:
Add an rb_tree that stores cm_ids sorted by ifindex and remote IP")?

In fc008bdbf1cd, compare_netdev_and_ip() fell through to ipv6_addr_cmp() on
sin6_addr, which matches sib_addr's 8-byte offset and 16-byte size.  Commit
876e480da2f7 restricted ipv6_addr_cmp() to AF_INET6 and introduced the
"return -1" fallback that broke AF_IB lookups.

> diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
> index a8723848dc839..56e45bbc78164 100644
> --- a/drivers/infiniband/core/cma.c
> +++ b/drivers/infiniband/core/cma.c
> @@ -480,6 +480,13 @@ static int compare_netdev_and_ip(int ifindex_a, stru=
ct sockaddr *sa,
>  				     &((struct sockaddr_in6 *)sb)->sin6_addr);
>  	}
> =20
> +	if (sa->sa_family =3D=3D AF_IB &&
> +	    __builtin_object_size(sa, 0) >=3D sizeof(struct sockaddr_ib)) {
> +		return memcmp(&((struct sockaddr_ib *)sa)->sib_addr,
> +			      &((struct sockaddr_ib *)sb)->sib_addr,
> +			      sizeof(((struct sockaddr_ib *)sa)->sib_addr));

[Severity: Low]
Can this use ib_addr_cmp() from include/rdma/ib.h instead of open-coding
memcmp(), matching ipv6_addr_cmp() above and existing callers in cma.c?

> +	}
> +
>  	return -1;

[Severity: Low]
Should AF_IB IDs be inserted into id_table at all, rather than skipped in
cma_add_id_to_tree()?

cma_netevent_callback() is the only lookup consumer of id_table and handles
only AF_INET and AF_INET6.  Inserting AF_IB IDs allocates id_table_entry
nodes and takes id_table_lock for entries that are never queried, while
leaving the "return -1" fallback for any other unrecognized family.

Skipping non-AF_INET/AF_INET6 IDs at entry to cma_add_id_to_tree() leaves
id_list_entry empty, which cma_remove_id_from_tree() already handles, and
avoids both the unnecessary allocations and the comparator fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231073404.2114=
326-1-laiyuhui@huawei.com?part=3D1
