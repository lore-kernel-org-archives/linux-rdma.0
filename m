Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173236;
	b=F5xEXskI113snblm2RXB/BwNHAy24Xz49bH3BrZIQ20gmPs5EFOS2/4ivPvA+Vh0yGwt
	 A4eS2gGkRA8ySwHv2uipSBZ37yuMKHlqolIDYwsG18hh876FRDzy1Bwt13Rh8rb78b0At
	 lzQ8Ll2KpqoPQAyS/WmoPNHZNyxPOkQcr/7TJBudbV4IHXM4d7xR8IyzBtIcFSMxu5R1k
	 LjA0oo6KXN+9n5BRAHaU3hdGypdPP+KaY2+kaKmCKLP+BFfT5Jrul2J0KyJwsW06UYfyT
	 EHHRXY0DrNxtMYEa9D/1nIJ+aXD+YHR+MoM6kC/XLx9yre878dR0AS0aVefxOlf8Xew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173236;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SZO0u8IxC0i/38HZX2k0bBjL//UNIsKUDFRvFk3rQxw=;
	b=2mmFfwjfyyW5Yin+dBfRyF+Kas/ext/T2jf5JtEbq/HoL9fZHxP8ze2EzT8s1gxV0Izl
	 RpbE3j0cbK8B0WA3ZwwPDk7a+ypPfLJ+LTqYCi0PrHucyz/o4vFwfYqqITLJHsvMavZOu
	 lnYR2M/e8jKA1RN4awQ44PfSA2/ZGIC+Z1pLDnAl7EQSBohuGqqOUxBGNjPLtZ1LODPLe
	 UR437/gW0my3epV5aeNe3wXCX0+blaLVwcb0D4PELzcXiBHq2DsuQEWhjTTos9EYD3l+e
	 bzgvBcTW6cGwSW2ULZsdrLyCM4vngf864tMGFbfmijQM7yIiMHxuBs3qs0aB5jjX8DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="T/VReHXA";
	arc=none smtp.remote-ip=91.218.175.105
Received: from mta0.migadu.com (out-105.mta0.migadu.com [91.218.175.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DC0606A68F
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 14:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61DC0606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T/VReHXA
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PwFRRM3ph6FkOABor5thtTF5Cb192P2BLdIUw/8k8CQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797173231; v=1; x=1797778031;
 b=T/VReHXAm64OK3wVbd9JOEXOZm5M45HdEdun2TUdnh4Ajt+muxcmSvLPrytkKKSx1q6nUnqx
 tSkChUtg9HnEHtwM1VRdGoU2PKEpTXNhHHgj93BUoBbLzcc0SM1xosqOTV0tZEmGPodCZpjB7gB
 KpiDHG4ht9UfvysvQkV1WayE=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 58a4c55bfd104682;
	Sun, 13 Dec 2026 14:47:10 +0000
X-Mizu-Trace-ID: 58a4c55bfd104682
X-Migadu-Flow: FLOW_OUT
Message-ID: <f7b58aee-d4e9-41c4-8950-2f94a30509ab@linux.dev>
Date: Sun, 13 Dec 2026 15:47:05 +0100
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] RDMA/siw: Order the RQE flags load before reading the RQE
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org
References: <20261208173435.1606638-1-zhenwenliang@google.com>
From: Bernard Metzler <bernard.metzler@linux.dev>
In-Reply-To: <20261208173435.1606638-1-zhenwenliang@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 08.12.2026 18:34, Zhenwen Liang wrote:
> siw_post_receive() fills a receive queue entry, issues smp_wmb() and
> sets rqe->flags to SIW_WQE_VALID, but siw_rqe_get() checks the flags
> with a plain load that does not order its later loads of the entry.
> On arm64 and POWER it can then accept a newly posted entry but use the
> old entry's SGEs: the SEND data lands in a buffer the consumer already
> got back, and the new receive completes with its buffer not fully
> written. Use smp_load_acquire() for the flags.

Oh yes, if the consumer re-orders it's loads and first loads the
(old) sge list and later checks the flag which had been set valid
in the meantime, together with an update to the sge list, it
interprets an old, pre-loaded sge list. Excellent finding.

> 
> Reproduced on an arm64 VM (Google Axion) with Ubuntu's siw module and a
> test module: 58 receives used stale SGEs in 1.2 million iterations; 0
> with only this change applied to the same source.
> 
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
> 
> Fixes: 8b6a361b8c48 ("rdma/siw: receive path")
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> ---
> The SRQ path is not affected; it holds srq->lock. Tested kernel: Ubuntu
> 7.0.0-1018-gcp, whose siw_rqe_get() and siw_post_receive() match
> mainline.
> 
>   drivers/infiniband/sw/siw/siw_qp_rx.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/infiniband/sw/siw/siw_qp_rx.c b/drivers/infiniband/sw/siw/siw_qp_rx.c
> index e5b641c..ebce5fa 100644
> --- a/drivers/infiniband/sw/siw/siw_qp_rx.c
> +++ b/drivers/infiniband/sw/siw/siw_qp_rx.c
> @@ -348,7 +348,8 @@ static struct siw_wqe *siw_rqe_get(struct siw_qp *qp)
>   
>   		rqe = &qp->recvq[qp->rq_get % qp->attrs.rq_size];
>   	}
> -	if (likely(rqe->flags == SIW_WQE_VALID)) {
> +	/* Pairs with smp_wmb() in siw_post_receive(). */
> +	if (likely(smp_load_acquire(&rqe->flags) == SIW_WQE_VALID)) {
>   		int num_sge = rqe->num_sge;
>   
>   		if (likely(num_sge <= SIW_MAX_SGE)) {
Acked-by: Bernard Metzler <bernard.metzler@linux.dev>
