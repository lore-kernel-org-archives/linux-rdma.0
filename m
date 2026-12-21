Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850214;
	b=KJ6is+GnxTL4DNJXhcSsrdMeOMTWY2fzzPApAUVEZp5WTdbVdaCoN4C4Yf3MLqr2IIsS
	 nGMlTHSQb4Z5h/q8NKh8qgyrkcz/Z6rM0Xai3GX2koTIlDH94pBX6/6tHy/T2F7rCX5N5
	 LJoLHlP4vLedE8ASs0kxn/Lno6A2x3riqca/httpUVlL+MiJ26gz1gSoUNWdLFsJwgJqZ
	 W8QT11oaQ4nKBpvUCDHgLU93l1nt+HBBxjC8uIlfYduBPiWi/Z6P9Csfzf6RvYRzhW+wr
	 T8ApGxVb1ipdhtMN0pjwLSvBYeYhTPhg79hqZkKI9gIoZg568XnghvECyR7+o/At94A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850214;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iytn5gKIxY4TX1G/Feg/ZHMumI4WFF8u3PDD0v/Z+dc=;
	b=qcd/48b2d+IgVW+lEJyCKjgVUYPqFoYcLpeXhAGLqM7l4jnj4DaysAKH2ltX2Q2UQRSi
	 1mCW9a2GYLXze5fwxIsYZCglz2DN2fkPwhF1extMIusNzFZSnJp9y5fEAjDeO1v0KA/r5
	 hORKSVkf/HlHQSiDKAsAg6xIFSqxLjAEvaliJWV/2W38KyauvLz893Ngy8Xh+TIx3MHu+
	 kffizdf2BT3hfjGvqKBirFR+TRFj7lOYKFT30L+hXORLlJPhVYDO7vhGE0XGwvVhGRNld
	 L2XfC4M+hG0oSBVDyW1Mq4dnWAvtcCVKNOpR8NiXse1qkvJaaiX+RAVsgA5hQBT4v/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=DCCEjH9U;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26130606A31A;
	Mon, 21 Dec 2026 10:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26130606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=DCCEjH9U
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797850210; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=iytn5gKIxY4TX1G/Feg/ZHMumI4WFF8u3PDD0v/Z+dc=;
	b=DCCEjH9UbqMKqp83Prh0SNPSyeXTKtyH33L1VTuohEyJD6H2QH81j0edbJLxMSYaLjOfZ3IxI+a/IcB5eYY2P1PQCHQVhvYilMYxYt3DPMPlku6BbmvGhgA1ayalyf4DypO/Rsq3mMq6Ix8hickg/Mc7JvHz6ZRmNVB5y9PmKtY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R401e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=chengyou@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XHrqWpu_1797850209;
Received: from 30.221.112.185(mailfrom:chengyou@linux.alibaba.com fp:SMTPD_---0XHrqWpu_1797850209 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 18:50:09 +0800
Message-ID: <1e3ae817-1904-4094-a661-2ba1f4fcea02@linux.alibaba.com>
Date: Mon, 21 Dec 2026 18:50:09 +0800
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
To: Leon Romanovsky <leonro@nvidia.com>
Cc: David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
 kaishen@linux.alibaba.com, jgg@nvidia.com, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220122132.4030-1-davemadmaxxx@gmail.com>
 <20261220195507.GL21659@unreal>
 <0f950fcb-8b1c-416e-8e63-d50b3c066e39@linux.alibaba.com>
 <20261221074926.GC15982@unreal>
From: Cheng Xu <chengyou@linux.alibaba.com>
In-Reply-To: <20261221074926.GC15982@unreal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 12/21/26 3:49 PM, Leon Romanovsky 写道:
> On Mon, Dec 21, 2026 at 10:37:16AM +0800, Cheng Xu wrote:
>>
>>
>> 在 12/21/26 3:55 AM, Leon Romanovsky 写道:
>>> On Sun, Dec 20, 2026 at 12:21:32PM +0000, David Maximiliano Hermitte wrote:
>>>> In erdma_probe_dev(), pci_request_selected_regions() is called before
>>>> validating that bars == ERDMA_BAR_MASK. If pci_request_selected_regions()
>>>> succeeds (err == 0) while bars != ERDMA_BAR_MASK, the function jumps to
>>>> err_ib_device_release, bypassing pci_release_selected_regions() and
>>>> leaking the requested PCI memory regions.
>>>>
>>>> Check bars != ERDMA_BAR_MASK before calling pci_request_selected_regions().
>>>>
>>>> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
>>>> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
>>>> ---
>>>> Changes in v2:
>>>> - Add Fixes tag (suggested by Sashiko AI review).
>>>>
>>>> Found by static analysis; compile-tested only.
>>>>
>>>>  drivers/infiniband/hw/erdma/erdma_main.c | 9 ++++++---
>>>>  1 file changed, 6 insertions(+), 3 deletions(-)
>>>>
>>>> diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
>>>> --- a/drivers/infiniband/hw/erdma/erdma_main.c
>>>> +++ b/drivers/infiniband/hw/erdma/erdma_main.c
>>>> @@ -263,11 +263,14 @@
>>>>  	dev->pdev = pdev;
>>>>  
>>>>  	bars = pci_select_bars(pdev, IORESOURCE_MEM);
>>>> +	if (bars != ERDMA_BAR_MASK) {
>>>
>>> I'm curious: what are we checking here? Is it possible to get a BAR that
>>> doesn't exist in the hardware? How can these BARs differ from
>>> ERDMA_BAR_MASK?
>>>
>>
>> Hi Leon,
>>
>> The erdma PCI function is implemented by software in our backend.
>> The check is defensive: it verifies that the exposed memory BAR layout
>> matches what the driver expects, in case the backend gets it wrong.
> 
> The Linux kernel does not follow a defensive programming model. If a condition
> should never occur, add a WARN_ON() check or delete it.
> 

Hi Leon,

Thanks for laying out the options. We have not seen a BAR layout
mismatch in production. I think we can remove the check without adding
a WARN_ON.

Thanks,
Cheng Xu

> Thanks
> 
>>
>> Thanks,
>> Cheng Xu
>>
>>> Thanks
>>
>>

