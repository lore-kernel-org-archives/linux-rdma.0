Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580286;
	b=zL2NhV3e5GnMm5zGeje07h77OnfLPxEqsvhVB51B/m+wiGZHW/GoYJY81U+XOai4H1aG
	 0nYFvwEv1Iqx64NaRe0kUKPp2xZ9riZa7OJe7nMAV9eWAeHxkB94aNSmxesQ6wvg1BWOJ
	 NfMaEDPp59e/TaSKXHJJXwSqVjJGR27q5pYW0oD4Wh/tM57Ww9U9rM9bCrKHCCHnD7RGD
	 8IiOj+JNPWPaXl5TJOzb6Im4HJkooXIGw2uPBgHE6afCayYam3WF2HpIJBXX7hrXxIECD
	 VwvB6Hkk0PGx08HWE821oVUDhSKXDD7j5JktiRWKc2xAuWfiOGfAUNuI2tQ38iphuBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SNqDlYfRRGZ20rUqXJXnj/gzcdtkG3d7RheuPk9hNvQ=;
	b=LJKa0i8e3qdozFDI7YnsIotgcp/eFib/wiob/YrCUhKEV6BHisR9TjqG0s4A7WPlaPbJ
	 IHzO4WO/nAxJJf4szzHZ92pd2m7gMR3IR/yosrkaAf21RlgjNQnw7XlTfueB6z5xO6mVl
	 Z/EaF8K3MpJWwaL+yWH+6x22BS2zAtMuxvTlqYcS2bmwGf8RtQ8kPbAdzkHHoQReX8SB7
	 oPwUMixMOdp0hqnh7JAmZbgh3ksnoGYyQEXjEdTcvILdCPKjVXkd2HemJlNjm77SC+i/E
	 1bHtoZFLv97qshB69A+9kd1d6cwbRSIg5iC6tWPqRZjC8NvtjFHyRmRG1uUpOI+1psg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OoM1r+gU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC3B606A332
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 07:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OoM1r+gU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B994B1F000DB;
	Fri, 18 Dec 2026 07:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580286;
	bh=SNqDlYfRRGZ20rUqXJXnj/gzcdtkG3d7RheuPk9hNvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OoM1r+gUeISmIYkdFw95+51m79sVW68LIUEybaXoXSjb9Hp+Q/QJHfqmey+Tzf+vN
	 j9SqRgb5gBAmZgcSRY658HmsQXoDTCg01hbaIdrwNgwSoNP8kKP9l4JhjAO0Fq4FAb
	 uUijxqH+S1+L4S73+NFxyKyFqa+3B/5Edd7Vpslx9XOgrpBi3o70DLT60RDqRztuuo
	 AMy20FGN/M574xBhHpgJQaJmhDdD75MpIJSGKcpAq/09TtJF+UcY6JMdqgnBkxWgDn
	 eYAPs1v7aAFkR3HIjR6m5Rd5wvbfQmOGD9TZsJPgWy0mFdPQm7fZPXJaNVDoquv3lj
	 wGIoKvgsrJx3g==
Message-ID: <sashiko-outbox-276952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] svcrdma: bound Read chunk allocations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-rdma@vger.kernel.org, "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261218074234.141022-1-shawnq1@163.com>
References: <20261218074234.141022-1-shawnq1@163.com>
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
Date: Fri, 18 Dec 2026 07:51:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] svcrdma: hot-path temp alloc and unconditional heapsort in
  pcl_alloc_read()
- [Low] svcrdma: backslash-escaped quotes in Fixes trailer commit
  subject
--

commit ed99328acbe4cfd082e20021f7b262e933df5f22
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
The Fixes trailer backslash-escapes the inner quotes of the commit
subject, which breaks exact subject matching.  Should this be:

  Fixes: 78147ca8b4a9 ("svcrdma: Add a "parsed chunk list" data structure")

> diff --git a/net/sunrpc/xprtrdma/svc_rdma_pcl.c b/net/sunrpc/xprtrdma/svc=
_rdma_pcl.c
> index 8da0f0dc7e472..d0a9ad3bd96e6 100644
> --- a/net/sunrpc/xprtrdma/svc_rdma_pcl.c
> +++ b/net/sunrpc/xprtrdma/svc_rdma_pcl.c

[ ... ]

> @@ -153,32 +162,58 @@ bool pcl_alloc_call(struct svc_rdma_recv_ctxt *rctx=
t, __be32 *p)
>  bool pcl_alloc_read(struct svc_rdma_recv_ctxt *rctxt, __be32 *p)
>  {
>  	struct svc_rdma_pcl *pcl =3D &rctxt->rc_read_pcl;
> -	unsigned int i, segcount =3D pcl->cl_count;
> +	struct svc_rdma_read_segment *segments;
> +	unsigned int i, j, nsegments =3D 0, segcount =3D pcl->cl_count;
> =20
>  	pcl->cl_count =3D 0;
> +	if (!segcount)
> +		return true;
> +
> +	segments =3D kvmalloc_array(segcount, sizeof(*segments), GFP_KERNEL);
> +	if (!segments)
> +		return false;
> +
>  	for (i =3D 0; i < segcount; i++) {
> -		struct svc_rdma_chunk *chunk;
> -		u32 position, handle, length;
> -		u64 offset;
> +		struct svc_rdma_read_segment *segment =3D &segments[nsegments];
> =20
>  		p++;	/* skip the list discriminator */
> -		p =3D xdr_decode_read_segment(p, &position, &handle,
> -					    &length, &offset);
> -		if (position =3D=3D 0)
> +		p =3D xdr_decode_read_segment(p, &segment->position,
> +					    &segment->handle, &segment->length,
> +					    &segment->offset);
> +		if (!segment->position)
>  			continue;
> =20
> -		chunk =3D pcl_lookup_position(pcl, position);
> -		if (!chunk) {
> -			chunk =3D pcl_alloc_chunk(segcount, position);
> -			if (!chunk)
> -				return false;
> -			pcl_insert_position(pcl, chunk);
> -		}
> -
> -		pcl_set_read_segment(rctxt, chunk, handle, length, offset);
> +		segment->order =3D i;
> +		nsegments++;
>  	}
> =20
> +	sort(segments, nsegments, sizeof(*segments), pcl_read_segment_cmp, NULL=
);

[Severity: Medium]
Does this add unnecessary allocation and sorting overhead to the normal
NFSoRDMA WRITE receive path?

pcl_alloc_read() runs per RPC via svc_rdma_recvfrom() ->
svc_rdma_xdr_decode_req() -> xdr_check_read_list(), where Linux clients
(rpcrdma_encode_read_list()) only emit a single Read chunk position.
Previously that case needed one kmalloc_flex() with no temp buffer.

Now every non-empty Read list does an extra kvmalloc_array()/kvfree()
and copies segments twice, and multi-segment lists always run heapsort
with indirect pcl_read_segment_cmp() calls even when all segments share
one position.

A direct fast path for single-position or already-ordered Read lists
would avoid this hot-path regression while still bounding multi-chunk
allocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218074234.1410=
22-1-shawnq1@163.com?part=3D1
