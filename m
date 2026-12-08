Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697394;
	b=uk/GYelzhY14AZ5EnZYC3g9sfxPlGgmHOBOVphv9pGCtMrRlCdZXRAmVv/UQOOPOj3Gi
	 NXn27MldEozne9Gq9FYODGGvGHg07+0bJ2USER0wBtBLAtDT9FwVnf+vYv7RUOpQqs76y
	 CZfyYFkVJVKVcVcAYpSmLkDgCQrCe2o7ZujUDmWFsOUi+BZB79U4nxL+oFP9dwwMB31lV
	 lniNuea5ER4Ib9HPHyHDPzXCBki9UAyFlN9NB0drKNEt7sS3YXCfx2iSHmfHS8Lh/ooKk
	 umP5PyP7rddII8KUWLkG9rigDvfGg44fnzwaOIheG6WFeNFDF5/1YhDzkqxuRoO62uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697394;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bJR8WBQ5BC9nntkroxQHlmJ3FLOhqSGmWOcDjiP1HUw=;
	b=BXO7aNiQcCYhiXo7nw2uK+kL+q3BcU1G2/9o3VOfxYSWjqDXn+8F/uVGiYlhZGI4VrKs
	 uJt8brN19JGP5OATKfHrKzNHSwiF8q3yzXJ/rgO8wCK66YNsNywAHvD+kDIgdcdk37+0Y
	 OQbrFuuVzhuq7g5ACTYm3WhK6dlLI3UQvksgLzChfgY9Qm3+oZ7VazwnGAUNm5d19zDtt
	 zzrOlxpvjW5YqM8qOGZ3Gkh0RFjAhIGuqc36RROCnDDedSngCmbic92vLnN9hSE0Aj3lO
	 +v9/BfRhw8+IMDQGxhF15R9AEZn3hOeK1KjdFK96LHFBYR9Pu0R1QYEfnnus3zxTqkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xYIL6GBG;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6928606A32D;
	Tue,  8 Dec 2026 02:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6928606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xYIL6GBG
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796697385; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=bJR8WBQ5BC9nntkroxQHlmJ3FLOhqSGmWOcDjiP1HUw=;
	b=xYIL6GBGkcXPHeC3kSacunFro22FE05lqGzKU+a/F2amwnGWuXfTyAabkQkrO3hQz6fqH/GIYBMfwd/690hesuGLVBgaZj5VZyUIlV1Vxf1Qv2TnCAGssvtAXzvhzDyewCmgOpaSgfC/Js2bHrirKPspuMuljQQHzaV4sRNJsYI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R561e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=chengyou@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGejKN._1796697383;
Received: from 30.221.120.113(mailfrom:chengyou@linux.alibaba.com fp:SMTPD_---0XGejKN._1796697383 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 10:36:24 +0800
Message-ID: <039eab78-9650-d2e2-5191-eeed9e757b0e@linux.alibaba.com>
Date: Tue, 8 Dec 2026 10:36:23 +0800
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
Subject: Re: [PATCH 04/10] RDMA/erdma: Check ib_umem_find_best_pgsz() return
 value in erdma_mem_init()
Content-Language: en-US
To: Lee Jones <lee@kernel.org>, Kai Shen <kaishen@linux.alibaba.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 Bernard Metzler <bernard.metzler@linux.dev>,
 Yang Li <yang.lee@linux.alibaba.com>, Wei Yongjun <weiyongjun1@huawei.com>,
 linux-rdma@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207115153.2995616-1-lee@kernel.org>
 <20261207115153.2995616-5-lee@kernel.org>
From: Cheng Xu <chengyou@linux.alibaba.com>
In-Reply-To: <20261207115153.2995616-5-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/7/26 7:51 PM, Lee Jones wrote:
> erdma_mem_init() passes the result of ib_umem_find_best_pgsz() directly
> to ib_umem_num_dma_blocks() without checking for zero.  When userspace
> supplies an unaligned virtual address or an overflowing range,
> ib_umem_find_best_pgsz() returns 0 and triggers a divide-by-zero panic.
> 
> Return -EINVAL via err_free_mem when ib_umem_find_best_pgsz() returns 0.
> 
> Fixes: 155055771704 ("RDMA/erdma: Add verbs implementation")
> Closes: https://sashiko.dev/#/bug/linux-4672ab35-0ab6-4ab4-9963-e4a1520e8c74
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/infiniband/hw/erdma/erdma_verbs.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Thanks,

Reviewed-by: Cheng Xu <chengyou@linux.alibaba.com>

> diff --git a/drivers/infiniband/hw/erdma/erdma_verbs.c b/drivers/infiniband/hw/erdma/erdma_verbs.c
> index ed33e83051e0..230a5dd87937 100644
> --- a/drivers/infiniband/hw/erdma/erdma_verbs.c
> +++ b/drivers/infiniband/hw/erdma/erdma_verbs.c
> @@ -803,6 +803,10 @@ static int erdma_mem_init(struct erdma_dev *dev, struct erdma_mem *mem,
>  
>  		mem->page_size = ib_umem_find_best_pgsz(
>  			mem->umem, attr->req_page_size, attr->virt);
> +		if (!mem->page_size) {
> +			ret = -EINVAL;
> +			goto err_free_mem;
> +		}
>  		mem->mtt_nents =
>  			ib_umem_num_dma_blocks(mem->umem, mem->page_size);
>  		break;
