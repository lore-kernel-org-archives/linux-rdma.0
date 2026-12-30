Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616426;
	b=0uL9S+g7OSBP77w4UP/HVpLSQyZG6KrNyuLunA/8L24tMyDbLHYcfBLlLFe/A23Uan9N
	 ESeEA8vvJc53/ZEvwnfyOmhgvU4+brpmtGP8sdl1/+Bol+mY+SFVtEayJAxa2NEQ7kAke
	 9jP/I0cL8S0HrSfnBzpWuf42nLPmjhiWqCNsqPcSMu50Q/l2wuYY4ErzexeFakSXnK92f
	 qC3ZjnfL8Dfe6umtVUGJCn/StOAa+z9tu6ysP3xkftiB3Qr9VJzQtQg6On/ku/JgM3Cx3
	 4Z0RUX7ekbT9TXmH8zpT//pNN6fNtOcOvaPAHuwgA78NjB3Fgw8mczr/4ThbCTwOveg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616426;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YC0HHm+pJO+M0kvEyKa4DRkrBVMoJADjeGJtRMRgBOY=;
	b=rGkxOny2sgWN5xySLEMrx8el7Kyp18QgTI0zLwvc2NrMvWBvX1Jf1kbphwUDVBFsZM1s
	 Z5KUNkB2vNixkwyEPnM7BSQoKuZqGPX2H56Y2zSL0ZmMcLPlGexaiqZzY2ZJrLTsyZR6A
	 PJUF5mw/I6gDYw3mmOHqtaA1tYYOOsf29/N0vI/ek/GaantemePZojkuGQWS5Kpl6kodl
	 NGmV53NGCw6iv7TpZAVsENWw71ZKW82heiFlnSNrIdQJdMGw9POOBAJmTFnFFpaK5i59a
	 LpNZST4g2byg1JLJJhpKirOfVJVjmvumuvfhPg9zvSxYVdCK7TirGV2DQfcRE0H8Vxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IWSmweRn;
	arc=none smtp.remote-ip=91.218.175.221
Received: from out-221.mta0.migadu.com (out-221.mta0.migadu.com [91.218.175.221])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA84606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 07:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IWSmweRn
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=E1blpCxy9oaOXtZ7rn4Qy6qwky0+Ovp1zb3GGJXVUUs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798616423; v=1; x=1799221223;
 b=IWSmweRnsPh8psnRhJeT2n+yxBlJCGsrK8SvyBvC9NAmO7v2dlNHQz8btc6KSXTEaulYij7n
 WWVAdwE9+tQwMVq4wibpXuiZQ6RscMtIpQPC9akz4ckaE771ArJEhVOLTcHlAMYkS72G6Qzc4gw
 fQ7dYXw7awtRir304Qsriwek=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1c4bcdd73fff0c02;
	Wed, 30 Dec 2026 07:40:23 +0000
X-Mizu-Trace-ID: 1c4bcdd73fff0c02
X-Migadu-Flow: FLOW_OUT
Message-ID: <03355352-fdc0-4f4f-98ac-b29527f7dedf@linux.dev>
Date: Tue, 29 Dec 2026 23:40:19 -0800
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
To: Haoxiang Lin <1328216639@qq.com>, linux-rdma@vger.kernel.org,
 Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: Shirong Qu <qc_n3ep@outlook.com>
References: <tencent_13872C527ABC63B2FD0DD9DE949EC7C7240A@qq.com>
 <0fbb86c1-d4fc-4cee-beae-0b6072b79831@linux.dev>
 <tencent_38F3EF6FC516A5B43B7E31196971C4A31305@qq.com>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <tencent_38F3EF6FC516A5B43B7E31196971C4A31305@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2026/12/29 22:58, Haoxiang Lin 写道:
> Hi Yanjun,
>
> Thanks for the review.
>
> To clarify, this patch is not trying to add or promote RXE support over
> non-Ethernet devices. The motivation is purely defensive: rxe_newlink()

We should not use dev->addr_len as the criterion for determining whether 
a device supports RXE.

For example, TUN and loopback devices have different addr_len values 
from physical NICs, yet they can work with RXE.

The actual compatibility requirements should be evaluated based on the 
capabilities RXE depends on,

including the packet transmission and reception paths and address 
handling mechanisms, rather than simply checking addr_len.

Otherwise, such defensive checks could unintentionally exclude valid 
device types and break existing RXE use cases.

Thanks a lot.

Yanjun Zhu

> currently only rejects VLAN devices (is_vlan_dev(ndev)) and does not
> check ndev->type or ndev->addr_len, so binding RXE to a non-Ethernet
> device with addr_len > ETH_ALEN succeeds today and triggers a kernel
> stack out-of-bounds read in rxe_mcast_add()/rxe_mcast_del().
>
> Concrete example we tested in a VM:
>
> 1. Device name and type:
>     ip6tnl0, an IPv6 tunnel device (type ARPHRD_TUNNEL6, addr_len == 16).
>
> 2. Binding steps:
>     modprobe ip6_tunnel rdma_rxe
>     rdma link add rxe0 type rxe netdev ip6tnl0
>     After that, calling ATTACH_MCAST via uverbs reaches rxe_mcast_add()
>     -> dev_mc_add(ndev, ll_addr), which reads 16 bytes from the 6-byte
>     stack buffer ll_addr[ETH_ALEN] and exposes the 10 extra stack bytes
>     in /proc/net/dev_mcast.
>
> 3. Use case:
>     There is no intended production use case for RXE over ip6tnl0.
>     Because rxe_newlink() allows binding to any non-VLAN net_device (and
>     rxe_init_device_param() even clamps addr_len with min_t(..., ETH_ALEN)),
>     a privileged user or misconfiguration can create this link today, and
>     tun/tap devices can also change link type via TUNSETLINK.
>
> Would you and the other RDMA maintainers prefer rejecting non-Ethernet
> devices (or ndev->addr_len != ETH_ALEN) up front in rxe_newlink()
> instead of returning -EOPNOTSUPP in rxe_mcast_add()/rxe_mcast_del()? If
> so, I am happy to update the patch in v4.
>
> Best regards,
> Haoxiang Lin
>
-- 
Best Regards,
Yanjun.Zhu

