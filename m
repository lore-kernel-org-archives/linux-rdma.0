Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798910858;
	b=TnObF0MlL3H08zxObRU/DxxrDKZJHYQjQ9p0BNv+5S/KGe2hsoeGDCAKqlq6mR8EhMMh
	 Pc16fZxMJzD8oQr/9eKtPs24PBJX3sgD6Idaa7nDJPuTXVb0dMgA3KPgXZiIenJN2iRja
	 cM4xvRhnVlBeS/yPuCuA+7LSCPJpvzQgKMzKqLMvqNHqwkr0QY07c4DnGJ384kLZXaAJn
	 UtKcFyr+11KY6O06U2LVSHpR5TKwSsEJd2V5On3cnR82QKqlvou+dkBxBtQoBlvVIN9w/
	 B/z9ZATwMW8Wm2A+tKzrooTzDIADgBI92VU3GW+XDBDtIW0/UbRfuVPOGiyeokszp+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798910858;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wlT6Zh1guMEmSWmIcctc6kwlBn0isBBGK84Yep3jpnU=;
	b=RFjOkWQoxistQzg1uIzgiobgOqf16TS1zuR+Jb67WLkYM7ZDfYJ21u3Ln9ULvn+6fwef
	 CPBYlQdEt+aqkXalaAVUeZIkx6DxP7xcXiCVQ13YsXr3ywLgsp4/J4VZGm9/0mfDW3eEm
	 MAxv0L5JrPhRRXlQkt+gxrFf0P7c/h2zDmcNlIHsCk9wKNS+4ge+O4vbv8oTaQdzi49/V
	 rYW+CNl/dJIi/A+CvXIvmb/A59qiGaUFDyH03q35hFXzu3sbRgmBLkm1S4B/u8fb/FeDo
	 1D/ZIQ4zWJqOkEC1tbGEBzt8fYhU71j6vbufmQg6XZ1PQXq3GOkaPLTZ1JCbOF7Hgjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2WUk+LL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59DB606A685
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 17:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2WUk+LL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802931F000CA;
	Sat,  2 Jan 2027 17:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798910858;
	bh=wlT6Zh1guMEmSWmIcctc6kwlBn0isBBGK84Yep3jpnU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l2WUk+LLM1dDhQVhSDa1ckBqzHu0uYaCXjOCisv9+cgLluiWoUz6VS65EuK39w659
	 4PvsmFeAcR9I2pfbVLcfZ6a/PtdYCEZFFjcm2/VcK1TqwXQVVyoh/L/rdQY6rGsKuB
	 s8toiysVEXELWJUp96s0znieH2I0FIoaOkzV5fyoOREwKqiCrrnS52Gtw1zPl4CVxu
	 Nc+iXkWGXPnAgeg0h1CxLaNPoDt74R8CxvmFQYSLzhnZVu8zg65A+dU6ss1mqF8Np4
	 Ol2WcGa0EEPnHsQD2qQ1Feywf6ShSoA6SCZkyrvTouiu5M55PlNMlbfcvEl3kKwddd
	 9xjkFy6SAApOg==
Message-ID: <sashiko-outbox-295667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] svcrdma: bound Read chunk allocations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-rdma@vger.kernel.org, "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20270102171739.991805-1-shawnq1@163.com>
References: <20270102171739.991805-1-shawnq1@163.com>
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
Date: Sat, 02 Jan 2027 17:27:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] svcrdma: hot-path temp alloc and unconditional heapsort in
  pcl_alloc_read()
- [Low] svcrdma: backslash-escaped quotes in Fixes trailer commit
  subject
- [Low] svcrdma: pcl_alloc_read() ignores maintainer WIP and non-LTS
  guidance
--

commit 93727b60bc6c652a5eff76b1d7cf1ebf0adf32d6
Author: Shawn Shao <shawnq1@163.com>

> svcrdma: bound Read chunk allocations
>
> The RPC/RDMA Read-list decoder allocates each distinct-position chunk with
> capacity for every segment in the list. A peer can therefore trigger
> quadratic retained memory and repeated position-list scans with a small
> transport header, before the generic RPC layer validates credentials.
>
> Sort decoded Read segments by position and original wire order, then allo=
cate
> each chunk for only its own segments. This preserves the existing chunk a=
nd
> segment ordering while bounding retained chunk memory to linear in the Re=
ad
> list size.
>
> Fixes: 78147ca8b4a9 ("svcrdma: Add a \"parsed chunk list\" data structure=
")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
The Fixes trailer escapes the inner double quotes with backslashes, so it
does not match the verbatim subject of commit 78147ca8b4a9 ("svcrdma: Add a
"parsed chunk list" data structure").  If the trailer is kept, it should be:

  Fixes: 78147ca8b4a9 ("svcrdma: Add a "parsed chunk list" data structure")

> diff --git a/net/sunrpc/xprtrdma/svc_rdma_pcl.c b/net/sunrpc/xprtrdma/svc=
_rdma_pcl.c
> index 8623722790f21..5d99b12e28c2e 100644
> --- a/net/sunrpc/xprtrdma/svc_rdma_pcl.c
> +++ b/net/sunrpc/xprtrdma/svc_rdma_pcl.c

[ ... ]

> @@ -153,32 +162,58 @@ bool pcl_alloc_call(struct svc_rdma_recv_ctxt *rctx=
t, __be32 *p)
>  bool pcl_alloc_read(struct svc_rdma_recv_ctxt *rctxt, __be32 *p)

[Severity: Low]
As reported by Chuck Lever on v1 [1], this rewrite of pcl_alloc_read()
conflicts with his unposted work in progress, and at the default 4 KiB
inline size a peer can already pin more memory with a single Read segment
(up to rc_maxpages << PAGE_SHIFT in xdr_count_read_segments()).

Does this still need to rewrite pcl_alloc_read() and carry a Fixes trailer
that queues it for stable/LTS backporting?

[ ... ]

> +	segments =3D kvmalloc_array(segcount, sizeof(*segments), GFP_KERNEL);
> +	if (!segments)
> +		return false;

[ ... ]

> +	sort(segments, nsegments, sizeof(*segments), pcl_read_segment_cmp, NULL=
);

[Severity: Medium]
Can the unconditional kvmalloc_array() and sort() in pcl_alloc_read() regre=
ss
performance on the NFSoRDMA WRITE receive hot path?

svc_rdma_recvfrom() -> xdr_check_read_list() -> pcl_alloc_read() runs on
every incoming Read list, and Linux clients in rpcrdma_encode_read_list()
encode only a single position per list.

This adds a temporary kvmalloc_array()/kvfree() pair on every non-empty Read
list and invokes non-adaptive heapsort with indirect comparator calls in
sort() on every multi-segment list, even when all segments share one
position.

A direct single-position fast path (or small stack buffer) that skips sort()
when positions are already non-decreasing would avoid both costs on normal
WRITE workloads.

[1] https://lore.kernel.org/r/5d2bbda1-94d8-4403-8794-535c31eb69d3@app.fast=
mail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102171739.9918=
05-1-shawnq1@163.com?part=3D1
