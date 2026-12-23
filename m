Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020571;
	b=hKTRZQvN8AwXXZSE84ya4VKCo9aSb/Xgth3RDMFF1Ltj0/4qhqRFKhvV9h4oRp31/Cwy
	 fTY7tic0r/VU0tEOHyN5URfa3lhpfrtvWYza3YUkWS5CbcdtxLBGqB2JY7QeO+8tO8vBj
	 OLUz+dETg5TLgD1VoD+btSmwQvq83q5NfsttYiVHmbdhjfZmZnz9gL58VNa8tDwAlxxkc
	 kLddKLWtjLcWBGs6/dJ2FEyomlZgUGXjHmJIFX9bgo3zHQM3goYByLfkfqHVDghCFeOFv
	 JZxE+gARF8Fzb18Zzvb65W3UPko4kemsQDlYKrqwydh1e45bv3BUrfPZQ9jSeSRGciQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020571;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GbMbrVHeoavp1gR3WxLi7OFHx/tT8m2dC9UqE28drNo=;
	b=Mod/JOfhAd24r01s88cwlQeEvBSHjfBkVGHmd5hoUDpEyF5mcDkn3N1H1zMp9en39TS8
	 Dyx6rso3MLlG2Wfkk0B81hhid7sTnBC7+ppD2v40nfqSUZDIIomMLcojLc1G7zd2s+7zG
	 dNUVwgLVQgMeiVL8nQghV1NtBLJ9u6ZD+PHb/vFMCOQME3QcS0i10SD8UnngIuUEWFeZp
	 t5gH9rsarqmFJwxaoNICio4MM5XUTBoPnYtoMYIOoQCVSzBFF5Xn+QyF0S0HzJEQkMlCI
	 qMSYMxkmEktZApo75h3c6c4vSNP8jbSAlj9bnzhajx0y/Nq6r4RTWiG/Z29Ji6Ufu/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sj66d6Gv;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C950D606A31A
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 10:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C950D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sj66d6Gv
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798020568; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=GbMbrVHeoavp1gR3WxLi7OFHx/tT8m2dC9UqE28drNo=;
	b=sj66d6Gv7p+B689NBnw0lyAAYkdhrd4dNNBpy6BgFsrK3eUU5eVUo4+VDWbVphvthILyWtiLVshGnizY+XSmV9fNcVRRVbr5D4flT+tqPI6RwKBs38p36lLaG71u4PdJG1LRhfNn5KJDLqMSKI22V+oH0xlxHPPRyJhyjsjlgdA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=chengyou@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XIFjScj_1798020567;
Received: from 30.220.104.166(mailfrom:chengyou@linux.alibaba.com fp:SMTPD_---0XIFjScj_1798020567 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 18:09:27 +0800
Message-ID: <7a8ef095-3008-4bc1-9a6c-3150d250ffcb@linux.alibaba.com>
Date: Wed, 23 Dec 2026 18:09:27 +0800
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
Subject: Re: [PATCH for-next] RDMA/erdma: Request only the used PCI BARs
To: Leon Romanovsky <leon@kernel.org>
Cc: jgg@ziepe.ca, davemadmaxxx@gmail.com, kaishen@linux.alibaba.com,
 linux-rdma@vger.kernel.org
References: <20261222061517.8246-1-chengyou@linux.alibaba.com>
 <20261223082733.GB119829@unreal>
Content-Language: en-US
From: Cheng Xu <chengyou@linux.alibaba.com>
In-Reply-To: <20261223082733.GB119829@unreal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/23/26 4:27 PM, Leon Romanovsky wrote:
> On Tue, Dec 22, 2026 at 02:15:17PM +0800, Cheng Xu wrote:
>> The driver uses only BAR0 and BAR2. Request just these regions instead
>> of every memory BAR exposed by the device.
>>
>> The exact BAR-mask check is unnecessary for supported devices. It can
>> leave regions reserved when a request succeeds but the check fails.
>> Remove the check to eliminate that error path.
>>
>> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
>> Reported-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
>> Link: https://lore.kernel.org/r/20261220122132.4030-1-davemadmaxxx@gmail.com
>> Signed-off-by: Cheng Xu <chengyou@linux.alibaba.com>
>> ---
>> Note for reviewers:
>> A local Sashiko review pointed out that this patch could skip a required
>> BAR if it were an I/O BAR. The required BARs are always memory BARs on
>> supported eRDMA devices, so this case cannot occur in practice. I am
>> therefore submitting the patch without an additional check.
>>
>>  drivers/infiniband/hw/erdma/erdma_main.c | 6 ++----
>>  1 file changed, 2 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
>> index 49dd79e7fe51..c5dfb8109067 100644
>> --- a/drivers/infiniband/hw/erdma/erdma_main.c
>> +++ b/drivers/infiniband/hw/erdma/erdma_main.c
>> @@ -262,12 +262,10 @@ static int erdma_probe_dev(struct pci_dev *pdev)
>>  	pci_set_drvdata(pdev, dev);
>>  	dev->pdev = pdev;
>>  
>> -	bars = pci_select_bars(pdev, IORESOURCE_MEM);
>> +	bars = pci_select_bars(pdev, IORESOURCE_MEM) & ERDMA_BAR_MASK;
> 
> Why do you need "& ERDMA_BAR_MASK"?
> 

Hi Leon,

Sorry, my previous reply went to the mailing list only.

I added the mask to match pci_release_selected_regions(pdev,
ERDMA_BAR_MASK) in erdma_remove_dev().

In fact, we can drop ERDMA_BAR_MASK from both paths. I will do
that in v2.

Thanks,
Cheng Xu

> Thanks

