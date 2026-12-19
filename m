Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723985;
	b=T/+Q5cBeHW1JupLJKKcUuxz+/0hm43O0V76HEmPbREONoj3+9YzE0+hJD/TzuHN+EzAX
	 gQ6bIIq9BlBh2FksYxJwP0PkLvynKuIqz4RQDW0qo1jI88LqTXl1DlIz2Gze8UlOP3bvx
	 XrznCL2YhtoqMYMiQltgc1XyDcfIl6atIqPZH5yrdNokwOQbiGhucRIbJKdlW1uM4nWCR
	 lAnqnmM5AnKFydLSXiir+VtF+kr25qYtGXLrhqkLro/p0L8wDMTtXpW/QDV0+yh+7VFd9
	 OhZHZUpZgg6QRj9v450isXf270DM4wagrx28E0AboWCdxNxLC6OMDukLERhyZuTONtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723985;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cDDBdOpmYF/W81v/278zKMjHbiIyx0oBv3DMPlDVpOU=;
	b=1n+IWe/MFcElFUCSWGCNAluDtudvAwLMdZaT7+vZdYvQcDJlTlCCqkjsUqg+C4wtHPx2
	 ChIfNHB/mUlSz0fnrwBMBrPQB0nwjmhMucabSz2ggPawL1BAGKTcvesUo9wjuJW9Or6Dc
	 XB6ypHJF3A+OIQIV0LPZVCKivix0CWKCzdizLq9ldrnUJJ9VfXIFPpJfpLTXROe4Et9ju
	 OxuTRxgWDJJ5nADNkAgZ66xY4jwyoNuRRK/0V18ALDRwkS5oj5U+OHYuca6bq2lFwsit3
	 n+R85xFS2vuSKNYHPmBuY63pn4C65symNeYy+qwDCHMcHC18GPgAWIitVnn3AQpWqLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rGmWLd8u;
	arc=none smtp.remote-ip=91.218.175.109
Received: from mta0.migadu.com (out-109.mta0.migadu.com [91.218.175.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F27606A32F
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 23:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F27606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rGmWLd8u
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0K+8FyAuNVD4/MR2feQktI6QJ8cqEx37eS51C5qKqF8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797723981; v=1; x=1798328781;
 b=rGmWLd8uz5eD75Ak7zlxtHDLw6dCJ1Jw1sGc7Dc2aoLO7a3+gCV0zxOn8PBbIK42yjv/kv5z
 gRIl5eDqDsSzmGk7cvQ13f8XM1av4W8VesaxJlMQHWuOx25xFNUOgGLrcAkc465nU5HFiwCo/rU
 T9mjqVw/fAy7y3Nk04AI9/MA=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c5d4693170457420;
	Sat, 19 Dec 2026 23:46:21 +0000
X-Mizu-Trace-ID: c5d4693170457420
X-Migadu-Flow: FLOW_OUT
Message-ID: <89dc2453-9542-4341-b89e-434ace1acca9@linux.dev>
Date: Sat, 19 Dec 2026 15:46:17 -0800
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
Subject: Re: [PATCH 0/3] RDMA/rxe: Fix send-queue completion error statuses
To: Vangelis Tasoulas <vangelis@tasoulas.net>, linux-rdma@vger.kernel.org,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: zyjzyj2000@gmail.com, jgg@ziepe.ca, leon@kernel.org, vangelis@meta.com,
 wguay@meta.com, dagmoxnes@meta.com
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <20261219190033.1659786-1-vangelis@tasoulas.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

在 2026/12/19 11:00, Vangelis Tasoulas 写道:
> This series fixes three send-queue completion behaviors in rdma_rxe to
> match the IBTA spec 11.6.2 and Table 83.
> 
> The flush fix is a prerequisite for the two status fixes: the send-queue
> flush completed every drained WQE with IB_WC_WR_FLUSH_ERR, including the
> WQE the error occurred in, overwriting the status rxe_requester() had
> assigned it. It now keeps that WQE's own status and flushes only the WQEs
> behind it.

I checked IBTA spec 11.6.2 and Table 83, and I agree with the goal of 
this series to return the proper completion error statuses. The overall 
direction looks good to me.

Please address the issues reported by Sashiko in the next version.

Thanks,
Yanjun.Zhu

> 
> With that in place: return -EFAULT for an invalid MR lookup in
> copy_data(), so the request path completes the work request with a
> Local Protection Error (IB_WC_LOC_PROT_ERR) instead of a
> Local QP Operation Error (IB_WC_LOC_QP_OP_ERR); and complete a SEND whose
> data segments sum past the port's maximum message size with a
> Local Length Error (IB_WC_LOC_LEN_ERR), which rxe_requester() previously
> did not detect.
> 
> Vangelis Tasoulas (3):
>    RDMA/rxe: Respect WC statuses when flushing SEND WQEs
>    RDMA/rxe: Return -EFAULT for an invalid MR lookup in copy_data()
>    RDMA/rxe: Complete over-length SENDs with IB_WC_LOC_LEN_ERR
> 
>   drivers/infiniband/sw/rxe/rxe_comp.c | 25 ++++++++++++++++++++-----
>   drivers/infiniband/sw/rxe/rxe_mr.c   |  9 +++++++--
>   drivers/infiniband/sw/rxe/rxe_req.c  | 12 ++++++++++++
>   3 files changed, 39 insertions(+), 7 deletions(-)
> 

