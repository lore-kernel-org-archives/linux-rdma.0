Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662676;
	b=qXr+Oex+x7w+UG4Rx0WhRQNS0I1WcjvMZdAiYztLz1qi/C/6WpD4jMHhETLPYP6EPYPy
	 12k0oa/g4YBCsbL/3efvBZwruMBid+wFtC1bfl24UDYlSvuknhmbM5cw3MLqlEovKW2fd
	 ZWC1Cm2cp4h4ccJtctCaLYFirT+maUxAx9OzphMniSc/zvtzYeRizj0sGPxNioqpzCSGy
	 Ks8AnBBQuSIU0XShK28TYpKAoOCowVXfeobH+lOPKTutW+QFavQzCgekHeuYIuoDe06jA
	 I5+MUspiNXzeGRthvqvZSEEZ8rOEb9k5OHKuqMYmagNHRBzZ2V33MINsRbI5cs/nRtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662676;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KETGx5QgwEea6pUTzF+tauIhCj7bfsvq0hFTIhEPZMk=;
	b=nJLQVKsOzW9roQFCUW6rORDTVl1ZHWAgYh8bkvRcX1jkGQ9EG25UtABpQcpJAJrslrZ7
	 zYjbmAjsdHjTEQCwpwtKkODsS17LVNXn785mPjXCgzZyqxa3NSmyQyny7RwW/ww9Mc+La
	 g4oqdOXi85P5l5lPflZBjbdtJdIBfwO5rpDnO4NW7ydRzogpIurQVSpdYpQIyN2cO28q5
	 3CaX9B2e0RewWUAOiY7iWc182yj+3FtceTbY6gAki9R2bXsdf6svLG20hhs7SN8OwelWl
	 HCkf0E5RTe02gNsdMVSM/4p6img0u/0wwlll2T2R6olXkpwEVh5l2MQY6f0GzWaQr6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i3741kb+;
	arc=none smtp.remote-ip=91.218.175.29
Received: from out-29.mta0.migadu.com (out-29.mta0.migadu.com [91.218.175.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F46606A683
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 20:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F46606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i3741kb+
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uxM8hKfJNZneTCr/AwelJjobl3zB020LeBUpOy7+g7U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798662672; v=1; x=1799267472;
 b=i3741kb+hXOmkkjYw+u+sRcsZHYp8PGc9mryn97Jp6x3v3MEYbZLPQZSs5tiHb8q6xeWfpA5
 1FZzXzwVu1d4jzrzvWAIiiIterBT0NffFsfg13bdVN8YIjZL8ZhUJ6zvHK6mZscvJg1pFlq3CgN
 UuBVdp5Ay6K9oh8OywByAXu8=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ceb06aef9536639a;
	Wed, 30 Dec 2026 20:31:12 +0000
X-Mizu-Trace-ID: ceb06aef9536639a
X-Migadu-Flow: FLOW_OUT
Message-ID: <7db90268-c18b-4522-9aba-d1e919debdd0@linux.dev>
Date: Wed, 30 Dec 2026 12:31:06 -0800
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
Subject: Re: [PATCH rdma-rc v4] RDMA/rxe: fix stack out-of-bounds read in
 rxe_mcast_add/del
To: Haoxiang Lin <1328216639@qq.com>, linux-rdma@vger.kernel.org,
 Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: Shirong Qu <qc_n3ep@outlook.com>, stable@vger.kernel.org
References: <tencent_506324AF2ED27894602EFFE1D8BE94C2C70A@qq.com>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <tencent_506324AF2ED27894602EFFE1D8BE94C2C70A@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

在 2026/12/30 11:26, Haoxiang Lin 写道:
> rxe_mcast_add() and rxe_mcast_del() build a multicast address in a
> 6-byte stack buffer, ll_addr[ETH_ALEN], and pass it to dev_mc_add() or
> dev_mc_del().
> 
> Those functions read ndev->addr_len bytes from the supplied buffer. When
> an rxe device is bound to a net_device whose hardware address is longer
> than ETH_ALEN (for example ip6tnl0, with addr_len == 16), they read past
> the end of ll_addr. dev_mc_add() also copies the extra stack bytes into
> the device's multicast list, which is visible in /proc/net/dev_mcast.
> 
> Size ll_addr to MAX_ADDR_LEN, the upper bound for addr_len, and
> zero-initialize it. This keeps the read within initialized memory without
> restricting which net_devices can be used with rxe.

As a standalone bug fix for the stack out-of-bounds read, I am fine with 
this patch (similar in spirit to "RDMA/rxe: Bound MR copy and flush 
chunks to MR pages").

However, it only addresses a runtime issue and does not provide full 
support for ip6tnl0. Please make sure the commit message states this 
clearly, so it is not mistaken for complete feature support.

Reviewed-by: Zhu Yanjun <yanjun.zhu@linux.dev>

Thanks,
Yanjun.Zhu

> 
> This issue was found via manual code inspection assisted by AI/LLM
> analysis and confirmed at runtime in an isolated x86-64 QEMU/KVM VM by
> attaching a multicast group on an rxe device bound to ip6tnl0 and
> observing the out-of-bounds bytes recorded in /proc/net/dev_mcast.
> 
> Fixes: 8700e3e7c485 ("Soft RoCE driver")
> Cc: stable@vger.kernel.org
> Co-developed-by: Shirong Qu <qc_n3ep@outlook.com>
> Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
> Signed-off-by: Haoxiang Lin <1328216639@qq.com>
> ---
> Changes in v4:
> - Drop the addr_len != ETH_ALEN check, which would have broken multicast
>    attach on devices such as TUN (addr_len == 0) (Zhu Yanjun).
> - Drop the NETDEV_PRE_TYPE_CHANGE rejection in rxe_notify(); it is not
>    needed to keep the read in bounds.
> - Reword the subject and commit message, add Cc: stable.
> - Link to v3: https://lore.kernel.org/linux-rdma/tencent_13872C527ABC63B2FD0DD9DE949EC7C7240A@qq.com/
> 
> Note: AI assistance was used during problem analysis and draft preparation;
> all code changes and commit text were reviewed by the authors.
> 
>   drivers/infiniband/sw/rxe/rxe_mcast.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/infiniband/sw/rxe/rxe_mcast.c b/drivers/infiniband/sw/rxe/rxe_mcast.c
> index 5ca9211ab..94670908a 100644
> --- a/drivers/infiniband/sw/rxe/rxe_mcast.c
> +++ b/drivers/infiniband/sw/rxe/rxe_mcast.c
> @@ -30,7 +30,7 @@
>    */
>   static int rxe_mcast_add(struct rxe_dev *rxe, union ib_gid *mgid)
>   {
> -	unsigned char ll_addr[ETH_ALEN];
> +	unsigned char ll_addr[MAX_ADDR_LEN] = {};
>   	struct net_device *ndev;
>   	int ret;
>   
> @@ -55,7 +55,7 @@ static int rxe_mcast_add(struct rxe_dev *rxe, union ib_gid *mgid)
>    */
>   static int rxe_mcast_del(struct rxe_dev *rxe, union ib_gid *mgid)
>   {
> -	unsigned char ll_addr[ETH_ALEN];
> +	unsigned char ll_addr[MAX_ADDR_LEN] = {};
>   	struct net_device *ndev;
>   	int ret;
>   

