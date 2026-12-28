Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422885;
	b=pfRAndJaGCMPu8ejKrA3u7YVJeRkbSNCSVq6Hl4BMvwWfvtePITEg6RFQ6cbgJRAP7ic
	 r9YrjXq1xG6F3qhFDtdSlVRxzcvMb4DZSst5ubZnYkOzwIyHMQa6v3NNuKg+LFlRAvLKf
	 +Ih58M5Aq0Xm9ygXMsSIG8921s7b/TDm6g+B+bv7cljDbo6yqD4M8zv87SQSKpCn7AphC
	 9iUE5R7yRvw/iqDd1hVdQMXP1FvpuDe/VL4ZVhYtxoTZgTqVbgYFpDMLi3uLArAG9Xw4W
	 vqwD64/vomvAgJ1w1GBuHWAC6uQeVL2RTz1+ecNBknuLXWLklx6gH8Ofu4JJHLbRmXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422885;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vzu063YzEhA3mdGPDvMQLDNlNRJPgBiiGag/6uH2kU0=;
	b=2zNh6WVubgc/iUf5HnH0Jlou8i5hEuy0fxV95ksFPz6D+86LuJPsPqooAYTyBl8+WH9R
	 UudE8su5Va+RxBUZQe5lyGFWq/L182KQGfEulobQJPQ1Fuw+InKR+nwqGUvEBntR4N3fY
	 8fRlKPJPDezxo+7qcwzAkLrufOFgn1a8OJeZmCvDBwnG1LoCfTWPjcbXPxoCg7v1IGkGg
	 WdxqgR37g66VsDUrMwIESqTGePtY8CTCQSLBtq8GWg2cRBAcKG5ouITtgdbNDf+gC5JJJ
	 e/hqaTYBLBCw4QTCLGZVkLt2yy3Hyal3udmPS1rzH2e57XQ5ezKkurVyoM9FwYXE2dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tC3B6JOB;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3D9606A31F;
	Mon, 28 Dec 2026 01:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC3D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tC3B6JOB
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798422875; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=vzu063YzEhA3mdGPDvMQLDNlNRJPgBiiGag/6uH2kU0=;
	b=tC3B6JOBDbz22XQ51sZrYkaVqV21BJwBs60hM9LhsGybcFiwuLtvssTmRXEG9zom0rQWS8t/mEvnxXc9r3q4i23lC3rjbzjFuS9Ya626WD/0o/OkQmV37kShetw8gmTd32SNRbrQQA4Shw/0IYqHmGwUy6Y5+JYxC86Z8a2R2Dg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=chengyou@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XIoCRLt_1798422875;
Received: from 30.220.104.166(mailfrom:chengyou@linux.alibaba.com fp:SMTPD_---0XIoCRLt_1798422875 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 09:54:35 +0800
Message-ID: <d9f2c545-0004-4209-9d5c-b1f34327ce5f@linux.alibaba.com>
Date: Mon, 28 Dec 2026 09:54:34 +0800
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
Subject: Re: [PATCH] RDMA/erdma: Clean up CEP on QP lookup failure in
 erdma_accept()
To: Junlin Li <junlin_0118@163.com>, Kai Shen <kaishen@linux.alibaba.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Yang Li <yang.lee@linux.alibaba.com>, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261227095510.1926162-1-junlin_0118@163.com>
Content-Language: en-US
From: Cheng Xu <chengyou@linux.alibaba.com>
In-Reply-To: <20261227095510.1926162-1-junlin_0118@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/27/26 5:55 PM, Junlin Li wrote:
> erdma_accept() marks the CEP in use with erdma_cep_set_inuse() and
> drops the IWCM handover reference before looking up the QP via
> erdma_qp_get_by_qpn(). If a concurrent erdma_destroy_qp() erases the
> QP from dev->qp_xa in between iw_cm_accept() and erdma_accept(),
> erdma_qp_get_by_qpn() returns NULL and erdma_accept() returns -ENOENT
> directly.
> 
> Returning early leaves cep->in_use set to 1, leaks the CEP and its
> associated TCP socket, and causes any subsequent CM worker or device
> teardown calling erdma_cep_set_inuse() on that CEP to hang
> indefinitely. In addition, the error path checks qp->cep without
> verifying qp->cep == cep, which could drop the wrong reference if
> validation fails on a QP already bound to another CEP.
> 
> Jump to the error path when QP lookup fails, guard QP teardown with
> if (qp), and only clear qp->cep when it points to cep.
> 
> Found by LLM-assisted static analysis.
> Tested in QEMU with KASAN by invoking erdma_accept() directly with a
> missing QP; not tested on real hardware.
> 
> Fixes: 920d93eac8b9 ("RDMA/erdma: Add connection management (CM) support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>
> ---
>  drivers/infiniband/hw/erdma/erdma_cm.c | 20 ++++++++++++--------
>  1 file changed, 12 insertions(+), 8 deletions(-)
> 

Reviewed-by: Cheng Xu <chengyou@linux.alibaba.com>

Thanks,
Cheng Xu

> diff --git a/drivers/infiniband/hw/erdma/erdma_cm.c b/drivers/infiniband/hw/erdma/erdma_cm.c
> index 70c5df566d9d..ec7da5adfe77 100644
> --- a/drivers/infiniband/hw/erdma/erdma_cm.c
> +++ b/drivers/infiniband/hw/erdma/erdma_cm.c
> @@ -1154,8 +1154,10 @@ int erdma_accept(struct iw_cm_id *id, struct iw_cm_conn_param *params)
>  	}
>  
>  	qp = erdma_qp_get_by_qpn(dev, params->qpn);
> -	if (!qp)
> -		return -ENOENT;
> +	if (!qp) {
> +		ret = -ENOENT;
> +		goto error;
> +	}
>  
>  	down_write(&qp->state_lock);
>  	if (qp->attrs.iwarp.state > ERDMA_QPS_IWARP_RTR) {
> @@ -1244,13 +1246,15 @@ error:
>  		cep->cm_id = NULL;
>  	}
>  
> -	if (qp->cep) {
> -		erdma_cep_put(cep);
> -		qp->cep = NULL;
> -	}
> +	if (qp) {
> +		if (qp->cep == cep) {
> +			erdma_cep_put(cep);
> +			qp->cep = NULL;
> +		}
>  
> -	cep->qp = NULL;
> -	erdma_qp_put(qp);
> +		cep->qp = NULL;
> +		erdma_qp_put(qp);
> +	}
>  
>  	erdma_cep_set_free(cep);
>  	erdma_cep_put(cep);

