Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285755;
	b=F3wOcSlO01jHJOi1vwLv9cIXNx8XY/noW638kvDonSha9fwrI3+tNPAeJE3nsCnQJEN1
	 Bl1Efg1AkqKJs4IR0x2z7sThWVlOShFP8X2wtxqqqn7TCwnEvdttEKwL9SJcFluosUdmf
	 AZxBl6BQac8x5h9waomqzHiXnuSeXmI0fp4xglzVdJfSXW2lQTYO+I5S7K2T+DoaU3H44
	 IpeHzBgvuEuZnYaKM12SOr5i+1JlGQMdNCOtbdTQsvflZclm59mHgTVMjzJ/T1KOBED7M
	 teGqYdvWicqReJ3orhDpAn+bRleE6DePChS2v8gnEnQgXtFRpZ551kj1fG/XKl1wOvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285755;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=znC4i3j8TCQijyoP7Mxq36Ym9jP6yeY2cWq5pfSpftg=;
	b=YA1UOtNvjDu+yfH/cbEecxyt94WMUvLHHPqvl/62EYzYPMYcX7nmb1aBzGveeF4eJrx2
	 XKLe/nsxcdLCGoR+/cpSWs5l6TG+k9vaHn0xjabcS1A9avHzFmdUVpbkA+1DyChBzrnZz
	 fSX1DJ4NxyE8R/rKD9ZFUrgPYd9VUJb0SYHPxNjPGd0Y5CI9bev7IdFEGPOGSEV4Ew9Y0
	 GDwOypFiCzRLfnyGNjxtGun6zFm+F2Sl0tlVQYKW33VaxojFjs9Jl992EZd3+s/1K5Tv9
	 +vKi413xXLOPVZOcNinsLKpE2z/xC+ABt3tMtty4regwZZe4NNyou1M6zJe95w5aodg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XJOlePXJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RXmidHRJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B801606A322
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 08:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B801606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XJOlePXJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RXmidHRJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796285754;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=znC4i3j8TCQijyoP7Mxq36Ym9jP6yeY2cWq5pfSpftg=;
	b=XJOlePXJz9hyWsx9XQ+l9y5KB6yaUgyebwwIYP5ifU1eb3BWWuPi6IgR+sSKaf98Mp+0Lf
	y60i81x/ftLpUNtKuD9qzP3oDefVRXowCcUBoqCnK8PxaOUPF4yHvW2VcgqahZaGY0BFdw
	AkbSGR2+iOzZyPIAc5tg3KXpKaRvFYY=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-468-9bgCYvsMNUeQM7V9RO3H1A-1; Thu, 3 Dec 2026 08:15:52 +0000
X-MC-Unique: 9bgCYvsMNUeQM7V9RO3H1A-1
X-Mimecast-MFC-AGG-ID: 9bgCYvsMNUeQM7V9RO3H1A_1796285751
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb8ae35aeaso116099265e9.3
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 00:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796285751; x=1796890551; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=znC4i3j8TCQijyoP7Mxq36Ym9jP6yeY2cWq5pfSpftg=;
        b=RXmidHRJkmt6ZrowJUtO6baeULvW8UD4QH55zOmBRz7GBpgSnERPlF7noDHzLcrxUu
         3aTLQ97knefcdC+h4KJwKTCKbA5c9FBIZ5pihmiqA7+S0KYyQql8YCragdrgKt5J8FPZ
         364eNcmJ9z5rUrFMWWf5kTzm/xDKCcBjJ86kH8qYL8oiyJfYEH0KMx/LG4uW2cd3+vWP
         DtBGEoYKUBONlLJoho2eNxjCus5BamSw4ufDrjNSqlZmuX96XBCz5xSgK8t2mcaNuvnC
         VXO+06yxpDttX5g963iHIDShcCag3Y6r6rgUQi8JsFhKQmxGzxaOH19Xev19v0r5Tu8n
         lV6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285751; x=1796890551;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=znC4i3j8TCQijyoP7Mxq36Ym9jP6yeY2cWq5pfSpftg=;
        b=bwqx/LWEG4Py7Sl3Eh1VORof+yBfCcDmbuYJ5OunZJy+bwe4bx/QtvKcrUOh41vWGv
         dMzst8aGb8yqdGkv/DnJtY0SnqhIIY0LAFsGL0d8+eizcp5Qp1/uY44HEAb1XF36h1Da
         FgD53NiJYaNi2LY4X/R/f9yGFRbDGBrIlWGKOFGmvSbWSquPzZqs2yqmS7Vp/gtD3I5E
         AnPNr+fDMOyatmIUM0faiO5XKpqNRdnW/RCFQn8CqEEZyloO5q+2FFCpWo7qPCBNbMAU
         7MfNObjPSqNi6p+av/r/d6EEwkcOFI4VBiF14Fao2K+wlHOiJhxG5pIjwZGXDUF1ELh9
         NviQ==
X-Forwarded-Encrypted: i=1; AL+hErH5SWr7MJ/gHtrnszvdaCCbKZ468wKyoiMTwyEK9C9BZlRkpltgyKVvdRqt6ASwStfHuBWxRIWNU7SW@vger.kernel.org
X-Gm-Message-State: APuU4Z+yifB6t0X8EAcOXwM3RqrJYDxts8hAN/trjPyPS2xbjXAQiL9y
	gBqndQ0qm3yFjzDVkGduw3+LFR6S323XMoygeOwB47eFs1xY9TCa+7XSNEsJXz7kofnS5RMIT1j
	Mei2wP4nI726RBNhPFRjqXeztsepcrdQlHuKno8bgWLDFTLLcot0UudIXFfR+13E=
X-Gm-Gg: AZFdTZfPcS72O/lvFJgfuoiwF+TS0WB8cOrEXiwmHoxjYmwTOU11mL829RgpWndh5G4
	uq2UXAEV8Aa9VbsUbonlwfunDyPeo3oCHHbUlsSkvSUjeOm8TTx+GlqbnRNNCpLhFDCrTRHFZjS
	69gbwcDv8rH000ltTiRCbymoLt7Y8/VvFk83IiStiNhrMt4zM9yYTGuITA3MnDaNIMt8FsJs1Kc
	y504R6YzKdhL2JiFBm0FAoAkMVdWnaSfVDc+Oh55jaKmPrLI8XR7LMq07Qyg9rZC1ctcAc06MsZ
	SFAKBhMlyZqLYHzVQ7P80PRjiUmqk/dGcO5vtYp9ruiHQrIoapB/FJOyIZBxulXoTShr3LmPK59
	MLcB6WsIaUsjTkbqK1w+PuvZv0IXcVe8rUEIdDkrEV0nMUYlAZgy2Qsay2owJie0KWM3MkY28G9
	9IXgk3yl6mrJ1V/i5ZsSzAgoRwo4Bm/CEyAsJFSwwgMPg=
X-Received: by 2002:a05:600c:3b94:b0:4bb:6f41:39be with SMTP id 5b1f17b1804b1-4bb8880ca3cmr1022025455e9.15.1796285751539;
        Thu, 03 Dec 2026 00:15:51 -0800 (PST)
X-Received: by 2002:a05:600c:3b94:b0:4bb:6f41:39be with SMTP id 5b1f17b1804b1-4bb8880ca3cmr1022025015e9.15.1796285751136;
        Thu, 03 Dec 2026 00:15:51 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm81835385e9.11.2026.12.03.00.15.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:15:50 -0800 (PST)
Message-ID: <11661dad-1b08-42b9-b71c-ed9eced0c471@redhat.com>
Date: Thu, 3 Dec 2026 09:15:48 +0100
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
Subject: Re: [PATCH net-next V2 0/5] net/mlx5: LAG over VFs/SFs (virtual LAG)
To: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org
Cc: Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
 Moshe Shemesh <moshe@nvidia.com>, Or Har-Toov <ohartoov@nvidia.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Shay Drory <shayd@nvidia.com>
References: <20261120075959.2533702-1-tariqt@nvidia.com>
 <f104b1d4-16b1-442f-87cd-140a895eb2a4@nvidia.com>
 <9ac4726c-ddac-4edf-b2d7-78b300816c1a@nvidia.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <9ac4726c-ddac-4edf-b2d7-78b300816c1a@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 20:50, Tariq Toukan wrote:
> On 30/11/2026 11:14, Tariq Toukan wrote:
>> On 20/11/2026 9:59, Tariq Toukan wrote:
>>> This is V2 of the top patches submitted previously here [1].
>>>
>>
>> Hi,
>>
>> This mlx5 series (and a few others...) are still marked New and wasn't reviewed for 10 days. It also doesn't appear in Suie anymore.
>>
>> Please let me know if anything needs to be done from our side.
>>
>> Thanks!
>>
> Kind reminder.
> It got reviewed a few days ago.
> 
> I think tracking of this was lost for some reason.

Thanks for the head-up. Yes, that series and possibly others fell out
of PW/suie due to time limit in both queues before we where able to
process them. Unfortunately we are under the water - more than usual.

Please don't repost right now. I'll try to process the series later
today.

Thanks,

Paolo
