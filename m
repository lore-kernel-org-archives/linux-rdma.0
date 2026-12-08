Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695236;
	b=ZkKt6XCdT/ULZBwrag2LmFtPQ0ugJ4BCCFMvg2Lx9xb/fszu6C72R/ZywIW70oe6mSXs
	 kWt4DMBJUNNAPg0X++yapdriFvONuofZYAGn2G0MSOu10K9jWjpyv0JTgwOel37KM4j9L
	 zPKicuHzKUxD8AwUnkc3ITBxUuZW/+yYW4LpId5e/jhy5HbJyT0jsPZhyt8Ri6+SBwsq5
	 02aKJl/0vbFs23iau+6pxeg5zJW/4OwvtQE+/nenFszal2qRSagZyfenwdtPUvQWPOAJM
	 S4PETEex7/aiTAkS1vXlJhQff5bULcwYHzC4uy9G6fvYeyw8RXcLB+2N+xWAtxj4/mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695236;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pLfCDFHIed1/E2GuAJY0jH0qi8W00yP3k76QuK/wAVY=;
	b=BoVD/MGpj2wf2RsjsSN/U3v5PR89s+bXDRsAxE7uFh0JWXbIfKZMbJvbnGuypVLvJnL2
	 abPFht04F2UatLrXCOVspO3ZpS02N3XAJ8uPI0m70TrKiAOPVA+Mq/K1lBGiPTeQtz2iW
	 wIb5jrMQLCZ2dmScRV9W59K/gLkzJpkWCcxleonsC060nIzY0MerK6e4KwfmDhcPd8QgO
	 tDPmCpIlpMwlGDl4izKCp7xC2NXtsWOt05+tDkT/HixUjL9fOKpc1dld1KJcQFKEquJXZ
	 hpcNvPXy74uYFw04w4WwmpC2iYtN4o5gYUu00RxW1jr7St7aMKNnX4i3ncEhyf3GC6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uSt4MeJV;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA895606A686;
	Tue,  8 Dec 2026 02:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA895606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uSt4MeJV
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796695230; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=pLfCDFHIed1/E2GuAJY0jH0qi8W00yP3k76QuK/wAVY=;
	b=uSt4MeJVfon5TYTyvMMUTo87DiYII+y22OtjGBCEFRYtqB+JGWwuMCiu8cfaw0r5ieSDbzd+JS1WdQ3KZkXEyn3MKUtt4WfiVz9+VzurDU+kykIYoUUUfOmJMmq+e7Mk7bSZ7Q/4YHl+HqUw2N4TpIgZ1RaokiH6X2dSzJNktmM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=chengyou@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGeGArv_1796695228;
Received: from 30.221.120.113(mailfrom:chengyou@linux.alibaba.com fp:SMTPD_---0XGeGArv_1796695228 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 10:00:29 +0800
Message-ID: <bae054c2-a940-f394-175a-2027dec37b83@linux.alibaba.com>
Date: Tue, 8 Dec 2026 10:00:28 +0800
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
Subject: Re: [PATCH] RDMA/erdma: free common IRQ before destroying CMDQ and
 AEQ
To: Ziheng Wei <zihengw03@163.com>, Kai Shen <kaishen@linux.alibaba.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261206084019.4331-1-zihengw03@163.com>
Content-Language: en-US
From: Cheng Xu <chengyou@linux.alibaba.com>
In-Reply-To: <20261206084019.4331-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/6/26 4:40 PM, Ziheng Wei wrote:
> erdma_remove_dev() and the error unwind path of erdma_probe_dev() call
> erdma_cmdq_destroy() and erdma_eq_destroy(dev, &dev->aeq) before
> erdma_comm_irq_uninit().  Because erdma_hw_reset() does not wait for an
> already in-flight erdma_comm_irq_handler() to finish, freeing the CMDQ
> and AEQ DMA rings before free_irq() can cause a use-after-free in
> erdma_cmdq_completion_handler() or erdma_aeq_event_handler().
> 
> Similarly, erdma_probe_dev() requests the common IRQ before initializing
> the AEQ and CMDQ.
> 
> Request the common IRQ after initializing the AEQ and CMDQ, and call
> erdma_comm_irq_uninit() before destroying the CMDQ and AEQ in both
> erdma_probe_dev() error unwind and erdma_remove_dev().
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
> 
> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>  drivers/infiniband/hw/erdma/erdma_main.c | 20 ++++++++++----------
>  1 file changed, 10 insertions(+), 10 deletions(-)
> 

Thanks,

Reviewed-by: Cheng Xu <chengyou@linux.alibaba.com>

> diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
> index 62dc22388..49dd79e7f 100644
> --- a/drivers/infiniband/hw/erdma/erdma_main.c
> +++ b/drivers/infiniband/hw/erdma/erdma_main.c
> @@ -295,22 +295,22 @@ static int erdma_probe_dev(struct pci_dev *pdev)
>  	if (err)
>  		goto err_uninit_device;
>  
> -	err = erdma_comm_irq_init(dev);
> -	if (err)
> -		goto err_free_vectors;
> -
>  	err = erdma_aeq_init(dev);
>  	if (err)
> -		goto err_uninit_comm_irq;
> +		goto err_free_vectors;
>  
>  	err = erdma_cmdq_init(dev);
>  	if (err)
>  		goto err_uninit_aeq;
>  
> -	err = erdma_wait_hw_init_done(dev);
> +	err = erdma_comm_irq_init(dev);
>  	if (err)
>  		goto err_uninit_cmdq;
>  
> +	err = erdma_wait_hw_init_done(dev);
> +	if (err)
> +		goto err_uninit_comm_irq;
> +
>  	err = erdma_ceqs_init(dev);
>  	if (err)
>  		goto err_reset_hw;
> @@ -322,15 +322,15 @@ static int erdma_probe_dev(struct pci_dev *pdev)
>  err_reset_hw:
>  	erdma_hw_reset(dev);
>  
> +err_uninit_comm_irq:
> +	erdma_comm_irq_uninit(dev);
> +
>  err_uninit_cmdq:
>  	erdma_cmdq_destroy(dev);
>  
>  err_uninit_aeq:
>  	erdma_eq_destroy(dev, &dev->aeq);
>  
> -err_uninit_comm_irq:
> -	erdma_comm_irq_uninit(dev);
> -
>  err_free_vectors:
>  	pci_free_irq_vectors(dev->pdev);
>  
> @@ -358,9 +358,9 @@ static void erdma_remove_dev(struct pci_dev *pdev)
>  
>  	erdma_ceqs_uninit(dev);
>  	erdma_hw_reset(dev);
> +	erdma_comm_irq_uninit(dev);
>  	erdma_cmdq_destroy(dev);
>  	erdma_eq_destroy(dev, &dev->aeq);
> -	erdma_comm_irq_uninit(dev);
>  	pci_free_irq_vectors(dev->pdev);
>  	erdma_device_uninit(dev);
>  
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
