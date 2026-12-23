Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019549;
	b=loOUGKCEYZBlKw53iC9UNq9ttLP5ls4xgXLuh9Z6xPZdCsbOlu/1oKPU1l2/C5QqQR22
	 vS3i15P3rXgoHdACIu5YiYtp7Q6lmG34+/B3twLI5jDd+hSQBo99x+hvxc8DJQ+9LBXLU
	 G3ujZY2MWHjwkAGskDQSMEvwq/O+Mp28GV7p6xKNn2d9nS4LqQ/OAjM7x/xY5sY9EshmP
	 /iU6jEAqZUtacMZzr1ROr9thOMwes3TcGApgaOBB3hRBx8DtUnLpOLNwaOkBDIGzd0ZRH
	 ntwtGBzTa8eWuiLaRJR3At63k4v0RZWZH1/hJRGrIWNgJccvmosFuV8eXbt6uHo8WnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019549;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OguHi640XKnZ0uHpgKCle9tl9T7iHQYlwWul7NyDBAc=;
	b=GGUez6Essz7bUib8c8oewfiFIN7/vzMVN8Avq0rlIzB6cLPlABE7ixBU/wNl8XKopelW
	 R08pPJTORPtuH5sH1/fR9BEDQxagIlu5fkSROaBXxWAm4grorDoUW/qG0ejY5D4GGWyrc
	 xddmDnWOFcYRJYgBY4gwLyxd3UdB7nSl1DJszrBMzvDnEoFPKPeOcb68DJ/tW89kTzamC
	 S/yXZvcE0D+CCyhL6UCyBS7fOmuxusl1KGbT4NAf9rbTLOfBBJvydNv+UHXZJeU9Z5mLZ
	 4G8PhAnFYwQW+XwxQbQSD0z78hMOvDAN9v8oqq2sf6/GKjghXTl3LFqkEz97n7RqG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eN4DVdcW;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC546606A31A
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 09:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC546606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eN4DVdcW
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798019544; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=OguHi640XKnZ0uHpgKCle9tl9T7iHQYlwWul7NyDBAc=;
	b=eN4DVdcWdenYRaoL0pb4qw/ViQPbUPU6Ts6//TS2a1OtQk46saECaDhJb/Q47a1MgkTdB9Rf/Dh4L++CD2isyJLsBplAfpt4AvHhWo72Lcw74eb1k79ZhyGTIuIkmEcWWCR7rbxAMpfM9OvrkeO7lZZViFUPrW5qaGuUq+Dn448=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R681e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=chengyou@linux.alibaba.com;NM=1;PH=DS;RN=1;SR=0;TI=SMTPD_---0XIFpnW3_1798019543;
Received: from 30.220.104.166(mailfrom:chengyou@linux.alibaba.com fp:SMTPD_---0XIFpnW3_1798019543 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 17:52:24 +0800
Message-ID: <afc4473c-9456-4b92-98b0-1e30e4578616@linux.alibaba.com>
Date: Wed, 23 Dec 2026 17:52:23 +0800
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
To: linux-rdma@vger.kernel.org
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

I added the mask to match pci_release_selected_regions(pdev,
ERDMA_BAR_MASK) in erdma_remove_dev().

In fact, we can drop ERDMA_BAR_MASK from both paths. I will do
that in v2.

Thanks,
Cheng Xu

> Thanks

