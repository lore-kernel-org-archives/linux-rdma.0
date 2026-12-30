Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654612;
	b=zBbl9zq/sbYh3Gkm5Mg9q0EGt431t14ns+q1xABcr1w2K0F2FYppRz0Ow5fkSagEAWpy
	 Pa3c4dKjTd3WAihfpVIPV8jYxHE+gb3tkVV8nroaOMpPwo+VC5knUoxpwvyis4GWidmcT
	 XfcrA2Q9lpoC7qMDGsjI8l2db3vRTDMzFMBe6nf2a+3Uf4pjw5fkKB52sN0ZD2/SK7HQu
	 7b8L5luFdQiMsvZ1HX2nu0cZ+AB53kdStdH/RmmYkye4KmjsQmLWNtATcfyg0BTghhcTI
	 kXIPjO/urquTCaLXoHCaGDOeOMkz60ZoM12NWqrQxoVmcnKDBkwzT/VvL5tuHoRK/cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654612;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CZ74MrOuO2v93/N2Vj/DDZsM7Ygewx+x02yKpGhbOOs=;
	b=3B0l4kKALaTK9+z8B60TLCQ+cuLoF7E0MGTSsk5tsGMBmhu4XVRPwYObD4mKWFtSU4Zr
	 x/cbboEQrv+3tow6FYhjHR2uVXHUtHtZR1FCAqL02sRgZH8a9VQ/f3dBl1Wcpii+TG/QX
	 0LPbkaj2LXpthlt6X9zPJRT0wcX0jbj8fRAO/NF1RqPpxR6x+7ysRo1hdGZW3XkcBa1J9
	 rmT+/kWXvuppUYooiDyKMXwh6o/hc3M87iOHyvhr5ciqawyg6g7Dm9o4pvvlO7WjqtpWG
	 2VdMWo3W5s8UHx0w/w8gPzJnhabQNl09sCAhw8AcjBa2y71mqZMHgsDsZtBELwP4ScA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P8+RzDL4;
	arc=none smtp.remote-ip=91.218.175.12
Received: from out-12.mta0.migadu.com (out-12.mta0.migadu.com [91.218.175.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8724E606A68A
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 18:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8724E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P8+RzDL4
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YhDHwJ85CDjC/G8lYziDcjqiY3Xq+t331GWOX/5so0A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798654609; v=1; x=1799259409;
 b=P8+RzDL4JQfWhXD4XPNThFp3CelFzE1o1mtqYM4azOMeDf5mnpQbmKqtRV/2BHkwfo7exi8B
 xHGQ8pF/CJjL9HBsMl6hbJWrWRjQwSNNy9IhGLAGyeGedS0XUY713ZHTH0Qb7abF1SfAU7qJEPi
 O6IfSWYsGqwdqL87F2Yw/Q1g=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 59ef6bb48049467a;
	Wed, 30 Dec 2026 18:16:49 +0000
X-Mizu-Trace-ID: 59ef6bb48049467a
X-Migadu-Flow: FLOW_OUT
Message-ID: <db12add7-a3f3-491f-aae0-99c7622bfba5@linux.dev>
Date: Wed, 30 Dec 2026 10:16:46 -0800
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
Subject: Re: [PATCH rdma-rc v3] RDMA/rxe: check ndev->addr_len before
 dev_mc_add/del
To: Haoxiang Lin <1328216639@qq.com>
Cc: linux-rdma@vger.kernel.org, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 Shirong Qu <qc_n3ep@outlook.com>
References: <tencent_13872C527ABC63B2FD0DD9DE949EC7C7240A@qq.com>
 <0fbb86c1-d4fc-4cee-beae-0b6072b79831@linux.dev>
 <tencent_38F3EF6FC516A5B43B7E31196971C4A31305@qq.com>
 <03355352-fdc0-4f4f-98ac-b29527f7dedf@linux.dev>
 <tencent_A7431A73E54FC1D6A254373E29F97E71C605@qq.com>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <tencent_A7431A73E54FC1D6A254373E29F97E71C605@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2026/12/30 2:26, Haoxiang Lin 写道:
> Hi Yanjun,
>
> On Tue, Dec 29, 2026 at 11:40:19PM -0800, Zhu Yanjun wrote:
>> We should not use dev->addr_len as the criterion for determining whether
>> a device supports RXE.
> Agreed. The check in v3 would also make multicast attach fail on TUN
> devices, where addr_len is 0.
>
> For v4 I plan to drop the addr_len check and the NETDEV_PRE_TYPE_CHANGE
> change, and only fix the buffer in rxe_mcast_add()/rxe_mcast_del():
>
> -	unsigned char ll_addr[ETH_ALEN];
> +	unsigned char ll_addr[MAX_ADDR_LEN] = {};
>
> This fixes the out-of-bounds stack read without restricting which
> devices can be used with RXE.
>
> Does this approach look good to you? If so, I will send v4.
For fixing just this runtime issue, the MAX_ADDR_LEN approach is fine 
with me.

However, for RXE device support as a whole, simply doing this is not 
enough.

The actual compatibility requirements should be evaluated based on the 
capabilities

RXE depends on, including the packet transmission and reception paths 
and address

handling mechanisms, rather than simply checking addr_len.

Hopefully you can address not just this immediate bug, but also properly 
evaluate

overall device support going forward. Please make sure the updated patch 
passes

Sashiko's checks as well.

Thanks,

Yanjun.Zhu

>
> Best regards,
> Haoxiang Lin
>
-- 
Best Regards,
Yanjun.Zhu

