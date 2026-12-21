Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850297;
	b=T/w40ye8Atc5UfjSuyAvznPvDBP0Pc/5wqKWhdjRqp7IFiMY/N/bMOxAy+jZOtVXk/Fr
	 KPtrVdqK/3rJo05cl/01+QM5NV4QWxNP/PzdTWfUWZxd+/Hw0Gh7gvS28phW9jFJurEsd
	 5H0SkdruEn7Y0hJpLi8cxFs1VZYi0ep4oQL2Isnp8AO6c5Mb6fplJfmbUaNgl68KryVjR
	 xEmoHX+5TUwHVkFozxkS6V9PVLsC716v8i6YeacGWBoN5WMAW6PMRMXLdlAqhMSCNMJFr
	 V1KnPGjjNmTpgoRXQsSUfcbZ0tHxPMU9aH5srpKqG2L/TDFYoItwuufRxfIw7wzVSTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850297;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=80VF3F8roJpeHELrQzQVuPhVmf6ZmqQFR/18Gv5G9Co=;
	b=cgMAGT2o35V5ozLSj2GQFSnIli3Czt4hSvyAgxc6FyNMWfxc7zBsQBLgWbvkHb+NMSg3
	 n1NWULqMNFLSdG/cP7+NXLvgdrVe75HLczTe7bS/bbIKjVc/gfr2ECzir7X26lmuaJMGz
	 rvWdFxDb2aGX1GVYfOWWd/O1+35Xzm/Q1/nDenK0PIzOWEET6dqOWT6l7JIJClxABNcYG
	 qVcKe1lF8d9+BSo9JuFGH1p8+lY/xWzPzNwFUCdcdeUnz+SMKhtJb2eZ9IhC60a3yJGry
	 tzsDoKiszD3Yepw3WZ7i4+8PuMhpjw0X8/az0YXnFrPARmzhCwD68vNYJ3NG7A+Ismg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=SYywLmAF;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAC2606A31A;
	Mon, 21 Dec 2026 10:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=SYywLmAF
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797850293; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=80VF3F8roJpeHELrQzQVuPhVmf6ZmqQFR/18Gv5G9Co=;
	b=SYywLmAFB3++DZMyzGs+xB2erRSz3pj4bUH5xsCi3IYjfbOBO4g7ZFrO/x2/AxkcWqktq7vd1MgFi3MIpsfkU/cKmNCBmOb0YR4W2+rzJ2LxtD2F8SB2Qnk44Y6KqQWtIG8D3utbeFZlJv0K9sh4nBQIAuwnXDp0BpI0nI1mV8I=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=chengyou@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XHrqX79_1797850292;
Received: from 30.221.112.185(mailfrom:chengyou@linux.alibaba.com fp:SMTPD_---0XHrqX79_1797850292 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 18:51:33 +0800
Message-ID: <ed6c76c5-3b68-411e-9f90-d686e9f09358@linux.alibaba.com>
Date: Mon, 21 Dec 2026 18:51:32 +0800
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
To: dave mad maxXx <davemadmaxxx@gmail.com>, leonro@nvidia.com
Cc: kaishen@linux.alibaba.com, jgg@nvidia.com, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220122132.4030-1-davemadmaxxx@gmail.com>
 <20261220195507.GL21659@unreal>
 <0f950fcb-8b1c-416e-8e63-d50b3c066e39@linux.alibaba.com>
 <20261221074926.GC15982@unreal>
 <CADy8qZiPqjAnUUPfCRU7ApV_rAf7Lmze_BEOtgBbvRHwdXk6bA@mail.gmail.com>
From: Cheng Xu <chengyou@linux.alibaba.com>
In-Reply-To: <CADy8qZiPqjAnUUPfCRU7ApV_rAf7Lmze_BEOtgBbvRHwdXk6bA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 12/21/26 6:18 PM, dave mad maxXx 写道:
>> The Linux kernel does not follow a defensive programming model. If a condition
>> should never occur, add a WARN_ON() check or delete it.
> 
> One concern about using WARN_ON() here is that, with panic_on_warn
> enabled, a potentially recoverable backend configuration error could
> trigger a kernel panic.
> 
> Would it be preferable to retain the existing validation and simply
> move it before the PCI resource reservation, as proposed in the patch?
> 

Hi David,

Thank you for spotting the resource leak. Following Leon's suggestion,
I will send a patch to remove the check and limit the requested regions
to the BARs used by the driver.

Thanks,
Cheng Xu

> Thanks,
> David
> 
> 
> On Mon, 21 Dec 2026 09:49:26 +0200, Leon Romanovsky <leonro@nvidia.com> wrote:
>> On Mon, Dec 21, 2026 at 10:37:16AM +0800, Cheng Xu wrote:
>>>
>>>
>>> 在 12/21/26 3:55 AM, Leon Romanovsky 写道:
>>>> On Sun, Dec 20, 2026 at 12:21:32PM +0000, David Maximiliano Hermitte wrote:
>>>>> In erdma_probe_dev(), pci_request_selected_regions() is called before
>>>>> validating that bars == ERDMA_BAR_MASK. If pci_request_selected_regions()
>>>>> succeeds (err == 0) while bars != ERDMA_BAR_MASK, the function jumps to
>>>>> err_ib_device_release, bypassing pci_release_selected_regions() and
>>>>> leaking the requested PCI memory regions.
>>>>>
>>>>> Check bars != ERDMA_BAR_MASK before calling pci_request_selected_regions().
>>>>>
>>>>> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
>>>>> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
>>>>> ---
>>>>> Changes in v2:
>>>>> - Add Fixes tag (suggested by Sashiko AI review).
>>>>>
>>>>> Found by static analysis; compile-tested only.
>>>>>
>>>>> drivers/infiniband/hw/erdma/erdma_main.c | 9 ++++++---
>>>>> 1 file changed, 6 insertions(+), 3 deletions(-)
>>>>>
>>>>> diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
>>>>> --- a/drivers/infiniband/hw/erdma/erdma_main.c
>>>>> +++ b/drivers/infiniband/hw/erdma/erdma_main.c
>>>>> @@ -263,11 +263,14 @@
>>>>> dev->pdev = pdev;
>>>>>
>>>>> bars = pci_select_bars(pdev, IORESOURCE_MEM);
>>>>> + if (bars != ERDMA_BAR_MASK) {
>>>>
>>>> I'm curious: what are we checking here? Is it possible to get a BAR that
>>>> doesn't exist in the hardware? How can these BARs differ from
>>>> ERDMA_BAR_MASK?
>>>>
>>>
>>> Hi Leon,
>>>
>>> The erdma PCI function is implemented by software in our backend.
>>> The check is defensive: it verifies that the exposed memory BAR layout
>>> matches what the driver expects, in case the backend gets it wrong.
>>
>> The Linux kernel does not follow a defensive programming model. If a condition
>> should never occur, add a WARN_ON() check or delete it.
>>
>> Thanks
>>
>>>
>>> Thanks,
>>> Cheng Xu
>>>
>>>> Thanks
>>>
>>>

