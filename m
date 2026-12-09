Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852574;
	b=Joh+j4OcvT0M/syG2EfZVzyZRmc+7thFOswUVa9M6lc9dsTuY8sVDlbl3CFrW3lfNbqG
	 MFBX+a/KPvLxg6qCvN4H11DHTcml25+tcJJHIJJUTWELer8RQ5fiboISCbyvEkUCX/t70
	 FHmHMr2FQeL3aPyDkbkegZnVq5bsP7aHhUj5I7iHNVHMTzd2cfToh36dpemcFQhNBGzie
	 ntNeMzEHivolWpCpHoisY/7o2xjz5exj9TdT8SMxXEj00247yOgAhtKQ2t3Zhpi6cQhPk
	 5sknjXeKOpMMgV4Nu5moS0zBJXG5jxPzSdiQt6PsB09IhipdBTb9ocR5IxUzvGCJrmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6aggAgGqmVJ0uuuH6dodQv494QUDqWfT/UNfqZjNX5g=;
	b=rkDwCNHijDyfdA7+Vhyo9vDq1szN89PbIH3I+iRBO0xRIE7Vr42ZxjQizxJHiRB54mC1
	 6k4bTdpVsp5ij0KjpJ6l358ZKWkeqW9sBtfxEXoBLAD6j5zXGlc7QFOQk3mUOjGK+2OS0
	 w7xKJGZ57l70UwOIcC0qxPktj3izOAqpmbWdasPXUB/Uc+u/CdL99YHtzYqxm+V1U5I98
	 FnRS0XnsszxDe4JxFVH4+UF7gBTPbJCcppdr6bXW2Gp56Gv4snVgOqwzl6BMXhjI4AF3N
	 z2auJh9QOsGlOAhyyWss4NzZIYVWHi+iD/CnjX2tFaKht6S+Ohr6vP91XNRYTn5pnmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dcy0O6W2;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C36606A325
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 21:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C36606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dcy0O6W2
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so860501b3a.0
        for <linux-rdma@vger.kernel.org>; Wed, 09 Dec 2026 13:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796852573; x=1797457373; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6aggAgGqmVJ0uuuH6dodQv494QUDqWfT/UNfqZjNX5g=;
        b=dcy0O6W2jx5vxyZbnqQZCSKREFWajtI0esiNgXTSAPmXeINgDYQb5bMjoBnUHp2Vig
         H4a4NInPbz+2CuH3mfEVMqpZ7i9OARLkiVnj7m9RSbhmLLPqSB3OIAcNn5SGs+Ipysfz
         s54xzVnhWQjfRQ9Eua3HkyTIwxQCpXpFcQGjltwpNUKI+iLUc/V2mgJ4yD1ZMOqIankv
         HL95bOsfRmg48tY8uDvCLFmyeLOgeHVfZYGZYUmgAJl5234hE+YPQ4tk2ogK4bKhS/R6
         myBOQfCuxAHlPjwtJwrqyzzkBwHB+CKnhkk0ADHYGmef4RsHbVarO5HPFfHalqCvMkgm
         9c2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852573; x=1797457373;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6aggAgGqmVJ0uuuH6dodQv494QUDqWfT/UNfqZjNX5g=;
        b=nbMDH/c6DPaLw6a7+zrqgkqN4QGNUpo1jHpiAvrKtgBfMsJRMzWDuzDzYIf2YxHUWU
         b/NG8Aeqgp19izwlJpQJWU10UcyuC2P/rgP09uq/tbx3uucxQVs0npFGX3KSqtNmqKVf
         BY9B8kUZHbmiq9Z6WPUvkwyZ9C8DxzhHp+hhTuKjkCf3jQKu4CDigPf9I2CiyJSnpTTO
         B+IWBzSmSc7VdkahpHe5H5vU3q2nN1fuQ9LEG0F3feyjD8qo9HVUaWhz3BlPO8qVLx7R
         9jOmeGMkk2VOiF5jfCavsLy/NN9kfWOYGZKGD0PTiAQBs9OQ87SjOo4h6Lgoz8DkpR4B
         5YfA==
X-Forwarded-Encrypted: i=1; AL+hErEUGseQydRxuZLM0sdG3q8hxexQvCbyfPM7tzsaZRsMNiAmTTNW2jseLonKEJ6lEfm0S/sNP2HBmYWw@vger.kernel.org
X-Gm-Message-State: AB4q+uFFTsiFRLYedqALSDeGK2pMCzzpVXssj02kjs5O2fOb+KsgY9q1
	OpuZUtVZ7zguNSDb2IFbKqkKrZFLRSwWC5CgIr6cgaFLmOMw6Rc/ClyCvpJ/xJmodDQ=
X-Gm-Gg: AZFdTZdZ9wb3l9I87a7WJr3zy21R5UmCocrVh/8b7NOsK4790oc7a+/7dzTu3/qpW1I
	AG/tKdqpAnYYBXkMVli47TbtFgMDv0PObEXn67allSQfeoZDzglLMT6lRMffqTxl22UpRhgAZSF
	e2jsSHNBQtVI+krziJ/XqSTSFrFuI2jikob2I+YUdZW24d/c4n9daPI7ezXlIX7tJJMBjFZ96an
	Q9VZYTHe3Cz35LFN8gUrRVa4XE7jWEkKTdwkVMk9Lsf5F7UcQeT6n1jsjclekVVlxSmhhDrbaUf
	vNKHKxAYBvzyji2VK33+j+MF6qBmXLel4umRNlUtPqq/ksifa+ZH7u4cOavCYngIPf9aWtSIa8n
	lBbi8qkVPLabpb3kLZCDq7+EUcqAH+/1HEFLyZgBn7bNKn02/W2uQRasa3wv1YsGlzlb79WdkEO
	XNlV00Gbi81GcGXCHyOHuB3xWay7V9M1OfDLskGcS6/enlJk//bJDDOiflJ6oDj4lLQUxskL9zp
	zCw+5dwlvEl6xA2XRr4EDfabGXtsHkg0LKKwWMjcxS2slLWAdaEAuiL8qak3ZdaFNUX98vFBqBZ
	GXqjiXf2blbSBnJW3d6oFF40kmyLwf7H0VLX4E+o+Q==
X-Received: by 2002:a05:6a00:2d94:b0:8e2:a121:fe31 with SMTP id d2e1a72fcca58-8e4fb5be816mr4396058b3a.7.1796852572901;
        Wed, 09 Dec 2026 13:42:52 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:5e::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d3ad2sm2466305b3a.15.2026.12.09.13.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:42:52 -0800 (PST)
Date: Wed, 9 Dec 2026 13:42:51 -0800
From: Joe Damato <joe@dama.to>
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
	mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com,
	cratiu@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
	john.fastabend@gmail.com, sdf@fomichev.me,
	linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, bjorn@kernel.org
Subject: Re: [PATCH net-next v2] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
Message-ID: <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>
References: <20261104195241.1883539-1-antonio@mandelbit.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261104195241.1883539-1-antonio@mandelbit.com>

On Wed, Nov 04, 2026 at 08:52:41PM +0100, Antonio Quartulli wrote:
> Without cache injection (DDIO/SDCI), the first accesses to a received
> packet's headers and skb_shared_info are DRAM misses, and the
> net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
> them. This caps the packet rate of a queue.
> 
> In the linear striding RQ path a packet takes one stride and the device
> fills the strides in order, so the packet MLX5E_RX_PREFETCH_DIST (4)
> strides ahead is known without its CQE: prefetch its headers and page,
> and the line its skb_shared_info will use if it has the length of the
> current packet, as in bulk flows. That line matters when every packet
> becomes its own skb: TCP inside an ovpn UDP tunnel gains 34% with it and
> 4% without.
> 
> AMD Ryzen 9 9950X, ConnectX-5 Ex, one RX queue on a dedicated CPU,
> MTU 1500, mean of 3 runs:
> 
>                                    before       after
>   UDP 512B flood, pktgen         2.52 Mpps    3.44 Mpps   +36%
>   TCP, 1 stream                  44.6 Gb/s    48.0 Gb/s    +8%
>     NAPI CPU cycles/packet            1334          715   -46%
>   XDP_DROP reading the packet,
>     NAPI CPU cycles/packet             409          280   -32%
>   XDP_TX, NAPI CPU cycles/packet       829          554   -33%
> 
> With the change, the XDP packet rates were limited by the sender, so
> cycles per packet are compared.
> 
> Suggested-by: Alexei Starovoitov <ast@kernel.org>
> Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>

Here is the CX-7 data I mentioned along with a very surprising finding about
clang and prefetch instructions on x86 that I suggest everyone takes a look
at, below. In short, clang generated kernels compile out prefetch instructions
so no prefetches happen in networking, including the ones added by
this patch on clang built x86_64 kernels (!!!!!!!).

Xeon Gold 6548N (Emerald Rapids, DDIO on), ConnectX-7 at 200G, 24
queues, one per core, MTU 1756, striding RQ, IOMMU passthrough.

The workload is a chain of XDP programs (filtering and L4 load balancing),
about 5.3k instructions per packet, XDP_TX only, 678B average packets
from a traffic generator.

18 Mpps (97 Gb/s), no drops either way:

                             before     after
  softirq, % of 24 cores       38.4      34.8
  cycles/packet                2046      1752   -14%
  instructions/packet          5247      5281
  IPC                          2.57      3.02
  L3 misses/packet             0.57      0.33   -41%

36 Mpps (194 Gb/s, line rate):

                             before     after
  softirq, % of 24 cores       99.5      84.4
  dropped, no RX buffer   2.29 Mpps        ~0
  cycles/packet                2327      2052   -12%
  IPC                          2.11      2.58

In a profile at 36 Mpps, the first touch of the packet
(mlx5e_xdp_handle() and the first BPF program) goes from 49% of the L3
misses to 3%.

With rx_cqe_compress on, the gain is the same (-12% cycles/packet at 36
Mpps), and compression itself made no difference here.

On the prefetch piece above:

on x86-64, prefetch() is __builtin_prefetch(), and clang drops it under the
kernel's -mno-sse, while gcc emits prefetcht0. In a clang build, the
look-ahead prefetches in this patch (and the existing net_prefetch() calls in
mlx5) compile to nothing; in my first test kernel the patch did nothing.

The numbers above include Martin's x86 fix below as the baseline (before) with
this patch applied on top of that (after) [1].

I plan to followup on the thread below to see if Martin's patch can be merged
because it's impact, even on its own, is significant.

[1] https://lore.kernel.org/all/20261103060658.696994-1-martin.ankerl@gmail.com/

Tested-by: Joe Damato <joe@dama.to>
