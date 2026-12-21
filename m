Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820657;
	b=UOhpQ+xjoJhI7nhguYWZ4y7fczcdOzLjZmUKRPcVpLq9qVrv4nvzP9p4C52E6ZszRYwW
	 xVNi1Ns1mHIGPILqtBCtgtsblXl87bw74jh5e0VA6vNjvzJhTT8oXqTOQogB7vkg/TQQg
	 hBEXgEipi7E7ccYm7a2utwOvCPMSQ6etzhFsfSVZOOT1OJrCdxioObXJHtnkmm+EwwJCw
	 nUnoPQhuTnK7A2SDjp2hIuDsePEoqPfa0DDVuysoTT8ow/XDOHP95ibX7KwIyAhJuRMhA
	 1+tCJfy6P7FDav1gx7N1YqUCe7IDzBLWe9WS+jFFOM7ufy8u/+vjRX+KcjU5oZQZVLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820657;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TF0wCiWCnUJxxsFHIS1APzQNre3o+V88hgIVWjjXa2Y=;
	b=Yve+Qu1aXCjuVXTPvIyyOKJ4tmYXo9ACWE/oaBrWZE4DJwQ8wxb4tm+falHLtI5nUIYU
	 cdQWDGjJhiFFY9ZqQqfciAJ/pUE/xhHHdx9aEkP9ahzWZZpCIBM5vszoUf49ltpKiUhb8
	 soxsQ/4DypeYkKSwSVcjyXfytITsjSkeCjQUAHF8BgXmwY0+10lj2ddQPFfvTBPLVxsk7
	 HnxI8gR+zjpXa+MHf+803pvRrJ1EwvLFd+DHpqfSioBvIV8Y50gOC4JL5nRmLSvh1DFQ/
	 oMTB1n6UzGt6heK8xWk8oEdpDMj2uXjhs2DqERpC325AjMSgMhwDhA14DLVBpV7LD0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gv4szJh+;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBD9606A334;
	Mon, 21 Dec 2026 02:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBD9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gv4szJh+
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797820647; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=TF0wCiWCnUJxxsFHIS1APzQNre3o+V88hgIVWjjXa2Y=;
	b=gv4szJh+o8HmJ1ViCJC9gF+Wl4HxJBkJPI2JUUsyCbI4N776Lq7tOLya3395ov2XLCC5lBaf6ZFEZru+WeMFhLjigJSLKkw5ypMjnyZbcEnidvr9yibxux5mE8LJJ9Uo8wZIUSobXdeW4ajMSLR54JunoQiq1hOkQAPR6cggIsQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=chengyou@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XHk3z5m_1797820637;
Received: from 30.221.112.185(mailfrom:chengyou@linux.alibaba.com fp:SMTPD_---0XHk3z5m_1797820637 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 10:37:27 +0800
Message-ID: <0f950fcb-8b1c-416e-8e63-d50b3c066e39@linux.alibaba.com>
Date: Mon, 21 Dec 2026 10:37:16 +0800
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
Subject: Re: [PATCH v2] RDMA/erdma: fix PCI region leak on BAR mask mismatch
 in erdma_probe_dev()
To: Leon Romanovsky <leonro@nvidia.com>,
 David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Cc: kaishen@linux.alibaba.com, jgg@nvidia.com, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220122132.4030-1-davemadmaxxx@gmail.com>
 <20261220195507.GL21659@unreal>
From: Cheng Xu <chengyou@linux.alibaba.com>
In-Reply-To: <20261220195507.GL21659@unreal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 12/21/26 3:55 AM, Leon Romanovsky 写道:
> On Sun, Dec 20, 2026 at 12:21:32PM +0000, David Maximiliano Hermitte wrote:
>> In erdma_probe_dev(), pci_request_selected_regions() is called before
>> validating that bars == ERDMA_BAR_MASK. If pci_request_selected_regions()
>> succeeds (err == 0) while bars != ERDMA_BAR_MASK, the function jumps to
>> err_ib_device_release, bypassing pci_release_selected_regions() and
>> leaking the requested PCI memory regions.
>>
>> Check bars != ERDMA_BAR_MASK before calling pci_request_selected_regions().
>>
>> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
>> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
>> ---
>> Changes in v2:
>> - Add Fixes tag (suggested by Sashiko AI review).
>>
>> Found by static analysis; compile-tested only.
>>
>>  drivers/infiniband/hw/erdma/erdma_main.c | 9 ++++++---
>>  1 file changed, 6 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
>> --- a/drivers/infiniband/hw/erdma/erdma_main.c
>> +++ b/drivers/infiniband/hw/erdma/erdma_main.c
>> @@ -263,11 +263,14 @@
>>  	dev->pdev = pdev;
>>  
>>  	bars = pci_select_bars(pdev, IORESOURCE_MEM);
>> +	if (bars != ERDMA_BAR_MASK) {
> 
> I'm curious: what are we checking here? Is it possible to get a BAR that
> doesn't exist in the hardware? How can these BARs differ from
> ERDMA_BAR_MASK?
> 

Hi Leon,

The erdma PCI function is implemented by software in our backend.
The check is defensive: it verifies that the exposed memory BAR layout
matches what the driver expects, in case the backend gets it wrong.

Thanks,
Cheng Xu

> Thanks

