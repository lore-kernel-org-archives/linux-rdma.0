Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779313;
	b=VU75KdNH5LJOpW5QDDM7RPSsm7HbiVwGgtARIriq8riRr3J1zVeXxvp5OpHjMZW+NXHz
	 RaUi5ATscVzg/9xgPjEtU9L7J1mJG6YC4rGJgtsDH33NnAA35vidPGNG2uep0WCLeGcGs
	 xyEE9G0MmGx/fZzqDdQ7OWbloQa5+ZbHbtKCPRDuFrxS8+9FzMyxnlZfIJxUBNG4RY4Hc
	 OaxjMf8yZ/QJjDySVDF/wr6WDTcNSwUWgF5ggSIXmYZY6Nz+p7iBaysQVQeLQuxGq6yWp
	 PSlZvEKWoPkeqHTTsI8uWHJykX6uFFMxv5oheR8pfLtZKYFrIiXyOfiXgcpkMz5s4Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779313;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9x9kCabxw4VoDhQhbZUeJy8VN/sueEm2saR/wHxzL4M=;
	b=iUJV0Rsn4FS3w2LK2HIUmdtM6HT3zreVtt0XJBsgXUdXUbFZwT9qCqTkdS2Cbt177lJg
	 x6qiajELLrRcTVC0h23bJJCymCi3hxRZyt1CdlhMT2m36Yv62CE/1c1xHAWqeGubGhoxu
	 eu2WGqTvhGe2GN6MWf0dB16QARQJrrpbm/c6Lw3b/X1nsU8kgB+4zezY3S2ptOLt2eiPQ
	 8H+ANvCIrCa52XofFc3HK82Wj/Rapp9kWygQ2uZC1Vrn+1k+L/Zo01CInhS0XRg+U+268
	 Z6GZqlvi9yg4Hz+XxnHFjGpqc9HkvUURH56BeDcZO0g3IMfigJtZ3OgNkGLOR+2WI1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JJ16GEf7;
	arc=none smtp.remote-ip=91.218.175.73
Received: from out-73.mta0.migadu.com (out-73.mta0.migadu.com [91.218.175.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE81C606A31F
	for <linux-rdma@vger.kernel.org>; Fri,  1 Jan 2027 04:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE81C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JJ16GEf7
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RqlJ510a5cSQwxHYUBKLjuiJf38sH/BbHkIrx+aq/pA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798779307; v=1; x=1799384107;
 b=JJ16GEf7tyYdFKmHIWvxmaJ6RA4pkFsWzPSjudY7uKHAl8iXtAqkcJ4Ebz9Fgsshkaje05vK
 g2LV9kDRFjKlG9Z4ilqT+3PSn3dSbzsNtvC4Q1X9RHU1CFCefmB6zV/aQbpBZjTlaU9rPCOMfwI
 87TNVgg/DTI5LqedBqPgOthw=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bd6febaf50789857;
	Fri, 01 Jan 2027 04:55:05 +0000
X-Mizu-Trace-ID: bd6febaf50789857
X-Migadu-Flow: FLOW_OUT
Message-ID: <b104ae14-a912-445a-ad8f-3193c9418534@linux.dev>
Date: Thu, 31 Dec 2026 20:55:01 -0800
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
Subject: Re: [PATCH rdma-next] RDMA/rxe: Do not flush the QPs when the netdev
 is only set down
To: Yifan Feng <evanfengff@gmail.com>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: xiongweimin <xiongweimin@kylinos.cn>, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yifan Feng <yifan.feng@bytedance.com>
References: <20261231225740.64644-1-evanfengff@gmail.com>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <20261231225740.64644-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

在 2026/12/31 14:57, Yifan Feng 写道:
> From: Yifan Feng <yifan.feng@bytedance.com>
> 
> Since commit 19881618ffa4 ("RDMA/rxe: Hold netdev reference for
> transmit skbs") rxe_notify() moves every QP of the device to the error
> state on NETDEV_GOING_DOWN.  That event is also sent for a plain
> "ip link set veth1 down", and nothing takes the QPs out of the error
> state when the netdev comes up again.  One of them is the GSI QP of
> the MAD layer, so the RDMA CM can no longer use the device:
> 
>    # ip link set veth1 down; ip link set veth1 up
>    # rdma res show qp link rxe1
>    link rxe1/1 lqpn 1 type GSI state ERR sq-psn 0 comm [ib_core]
> 
> rping to and from this host then gets no answer until the rxe device
> is deleted and added again.
> 
> The flush is there to start draining the QPs before the netdev
> disappears.  Do it only when the netdev is closed as part of its
> unregistration, which sets dev->dismantle.
> 
> Fixes: 19881618ffa4 ("RDMA/rxe: Hold netdev reference for transmit skbs")
> Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>

Hi Yifan,

Thanks for the fix. Only flushing QPs when ndev->dismantle is set during 
NETDEV_GOING_DOWN looks good to address the regression introduced by 
commit 19881618ffa4.

Reviewed-by: Zhu Yanjun <yanjun.zhu@linux.dev>

Thanks,
Yanjun.Zhu

> ---
> On rdma for-next (3e89eb91d933). Tested in QEMU with rxe on a veth
> pair between two network namespaces, on x86-64 and on arm64. 38 steps:
> rping and the state of QP 1 around "ip link set down" and "up" of each
> device, of a device under a VLAN and of a device moved to another
> namespace; a delete or a move of the netdev during a transfer; a
> delete after a set down. Right: base 23, this patch 35, and 35 on the
> parent of the commit in the Fixes tag (arm64, on 80e90eda17fc). No
> step is right on the base and wrong with this patch, and no delete or
> move waits for the netdev. KASAN and lockdep: no report.
> Not changed here, the same on the parent (the 3 steps that fail on
> every kernel): when a connection is closed while the netdev is down,
> QP 1 ends in the error state as well.
> Found and written with the help of an AI coding assistant.
> 
>   drivers/infiniband/sw/rxe/rxe_net.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/rxe/rxe_net.c
> index 9265e9b29249..9ccb5ea5b1d4 100644
> --- a/drivers/infiniband/sw/rxe/rxe_net.c
> +++ b/drivers/infiniband/sw/rxe/rxe_net.c
> @@ -778,7 +778,8 @@ static int rxe_notify(struct notifier_block *not_blk,
>   	switch (event) {
>   	case NETDEV_GOING_DOWN:
>   		/* Start draining TX queues before the netdev disappears. */
> -		rxe_flush_qps(rxe);
> +		if (ndev->dismantle)
> +			rxe_flush_qps(rxe);
>   		break;
>   	case NETDEV_UNREGISTER:
>   		rxe_flush_qps(rxe);
> 
> base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d

