Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697526;
	b=UOayLNDfZX4uR3OQf2i6L0rrpu1yiOcGM1NjBiBBwraCtiHBdgkE403xpLbeC1EqAFIS
	 mMwT7+Lp0QIC33EK+me7rAg8+2NDpCCx4D6rBscrsyRAGQStw9yTxE3EoJVYM72VY0ydI
	 Jt/VGBq0HEGri85HMdhWaRuNXVY068aKMzAJPB7UeCBrj21RDS9un+AUFkeFsWBNMCQ6Z
	 j650y/pab28sfwbwlYwBDsvPM3/cbTzWhmsB8yJLDQdgz8GcAoFROscd4YqnDBY9zwT+2
	 N3jyaJjk9z6JJw8sYZq00KONVsKz50eK1hIkAArZ7JtiWkXuUdmJjhFt39VWG6jgSVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697526;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AzeBj+GQfspaKsdgHO65ibIj/GkS570j70VheuJEEmc=;
	b=0htnltMtwHQHlqpam0JMOfhfkGlx/ezwKzxKPQUFuqCgwwi7HPVP+H6/IwPX4HV9tr2M
	 dmAB4exC1R4dd/g8SDJD5/o/JeJMyWM1bNzXOR0SdwIAL+VmZeGB9MSvr57RngMzWtpMy
	 97Wpxjc7VE5R9pp0EsWuEx4jco4B3+bkVt3xi0VxE4TxC2D/fABapBKBnDoyceJ3/wsXv
	 sAl5ghuZEvbg563Oukj/QIUOQDZVxEG9rU882fVSIuzCMSu99MAiSZjXN4FtDEGD6pHdx
	 9ZM5ZAfIOBp+SZCN94YCigJEFuFupen4vJl9ZfbI1K9z90OdFhPWU8sGiuE2PVQiEsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=W7FgYOVe;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049F1606A31D;
	Tue,  8 Dec 2026 02:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 049F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=W7FgYOVe
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796697522; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=AzeBj+GQfspaKsdgHO65ibIj/GkS570j70VheuJEEmc=;
	b=W7FgYOVeMhTbxynu8ZTgeVEvO6cIaAaQH7YVkHIUOJTPA+izhsFp0eh72woVCuxOMrOqPMl+HglpvgD038aUklLJCot3uRFg0kgxIonT6qgyVt1ieC16TH0VDqpxJI2jXwQn/H9tM9eSYDOmslD0Xkc5WRu6W+ogBRtVRPY0YAQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=chengyou@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGeYSAO_1796697521;
Received: from 30.221.120.113(mailfrom:chengyou@linux.alibaba.com fp:SMTPD_---0XGeYSAO_1796697521 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 10:38:42 +0800
Message-ID: <811de1fe-aeda-a09d-1be1-7e50a85cb9a0@linux.alibaba.com>
Date: Tue, 8 Dec 2026 10:38:41 +0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:102.0)
 Gecko/20100101 Thunderbird/102.15.1
Subject: Re: [PATCH 05/10] RDMA/erdma: Validate user CQ buffer length in
 erdma_init_user_cq()
Content-Language: en-US
To: Lee Jones <lee@kernel.org>, Kai Shen <kaishen@linux.alibaba.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 Bernard Metzler <bernard.metzler@linux.dev>,
 Wei Yongjun <weiyongjun1@huawei.com>, Yang Li <yang.lee@linux.alibaba.com>,
 linux-rdma@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207115153.2995616-1-lee@kernel.org>
 <20261207115153.2995616-6-lee@kernel.org>
From: Cheng Xu <chengyou@linux.alibaba.com>
In-Reply-To: <20261207115153.2995616-6-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/7/26 7:51 PM, Lee Jones wrote:
> erdma_init_user_cq() pins the user-supplied qbuf_len without verifying
> that it is large enough to hold cq->depth completion queue entries.  A
> userspace caller specifying an undersized buffer allows hardware DMA to
> write completion entries past the end of the pinned memory.
> 
> Reject qbuf_len values smaller than (u64)cq->depth << CQE_SHIFT with
> -EINVAL.
> 
> Fixes: 155055771704 ("RDMA/erdma: Add verbs implementation")
> Closes: https://sashiko.dev/#/bug/linux-819a7435-6062-468e-9de1-d5a9e5796ef9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/infiniband/hw/erdma/erdma_verbs.c | 3 +++
>  1 file changed, 3 insertions(+)
> 

Thanks,

Reviewed-by: Cheng Xu <chengyou@linux.alibaba.com>

> diff --git a/drivers/infiniband/hw/erdma/erdma_verbs.c b/drivers/infiniband/hw/erdma/erdma_verbs.c
> index 230a5dd87937..8f2d28422a37 100644
> --- a/drivers/infiniband/hw/erdma/erdma_verbs.c
> +++ b/drivers/infiniband/hw/erdma/erdma_verbs.c
> @@ -2005,6 +2005,9 @@ static int erdma_init_user_cq(struct erdma_ucontext *ctx, struct erdma_cq *cq,
>  	};
>  	int ret;
>  
> +	if (ureq->qbuf_len < ((u64)cq->depth << CQE_SHIFT))
> +		return -EINVAL;
> +
>  	attr.start = ureq->qbuf_va;
>  	attr.virt = ureq->qbuf_va;
>  	attr.len = ureq->qbuf_len;
