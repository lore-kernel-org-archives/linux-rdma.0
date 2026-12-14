Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.254
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277466;
	b=JGHnnQ6BlebN+XhLhQSkfV8pA3vX9E6pLFH+SZu5XSyY8BNr5Jbn5Tm3gBNe/7hGfBQ8
	 ojV06ArMFMKVJzEqGI/uemRUPl+tfIahhGJItdIIYF+RDWfBhKf80g7pTEfUz0VgiMyNw
	 BHII2667sabcQJ8WDYdjYPZp+dH1ml+7Dsr4/wwECnYk9rfbt4chR2ivxFu2YRGyatN5+
	 y2XdHAVo5qZywjHZ0gNTecPwxJybPUKlfBbZObtWGr/Pw079JzI6ZiICpypEAsQNPI43b
	 2NLic0yI1I+mbrojE+s+dWtnmPn4CNfRKqTwxf/r03aGydrHz70HDJoaQ7PN82b3cMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277466;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:DKIM-Signature:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Authenticated-Id;
	bh=Tjok6xUzvWqBrwfP11MTtqsSACXjwv8djo0YXA+DkWQ=;
	b=oMxRhdlRbJjP4KaFdVQBC18049oVo4o00YfwNMtNG9ZEfFB9xFKN12hglI8pjfELAkiV
	 T4BBZL/AZiUudRuVKZQN81IP1MvszCt2z7bS7ksyVrSZoSRJzirbNW5d3vp9EUn+z9K7Z
	 IHwLa67jeVIqI8Q6I+cQsw6cWTxRpHnJfAzUkTpR9fnTwq3qE87nD628r7/03+x+zNwmu
	 b7NxKYurliDfQtuowarn+UmBo8QnH9PIq8Q25E6Fnlojtnx52nvssBiZgBcaOPCSdV70z
	 acyaEiIqFuIN3DfrIvDnw5hl6Dd67MMFygGqpzG/2ZgmIK6Wx8RUKQAydE4o/eNVu+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wii.dev;
	spf=pass smtp.mailfrom=wii.dev;
	dkim=pass header.d=wii.dev header.i=@wii.dev header.a=rsa-sha256 header.s=x header.b=WmRJKiDx;
	arc=none smtp.remote-ip=136.175.108.254
Received: from mail-108-mta254.mxroute.com (mail-108-mta254.mxroute.com [136.175.108.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41225606A32F
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 19:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41225606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=wii.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wii.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wii.dev header.i=@wii.dev header.a=rsa-sha256 header.s=x header.b=WmRJKiDx
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta254.mxroute.com (ZoneMTA) with ESMTPSA id 1a276158d91000d084.02d
 for <linux-rdma@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 19:44:13 +0000
X-Zone-Loop: 173c5005c431c2c03eb3085562b6b9b6be6870575169
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=wii.dev;
	s=x; h=In-Reply-To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:Subject:Cc:To:From:Date:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=Tjok6xUzvWqBrwfP11MTtqsSACXjwv8djo0YXA+DkWQ=; b=WmRJKi
	DxQL4RRSgG60Qtu27+OJhk+pAyvWsJHRz4Qa4jB7W+NvnZ6jXliRsrqnZoDFffXSDhd/uk6Zym9oZ
	Lyr7WglcRr5U8fW7YgqS95tJCYOQtaG7faVWVf7kgEDbPYZcxDhbRTVOXM0mhEzIF8gTbpX1gZuv8
	XXTR7RmRsWqpEeIxzyC4VcF4OcQGkbTadZDsEkp1C/CkvjdoFl1y10HyxQZaMKGr8osyEkCeMjyu0
	RebIaOOXTMofxUgWFzOl7/TluSOXNb0W3oEQhF1IFdaXiHqL1eJpjP5t7K+9eX6hiE+ZnKj2bhstY
	lQJCQiu/AiqMeEMOzRWsz7tjL6UA==;
Date: Mon, 14 Dec 2026 19:44:00 +0000
From: Richard Patel <ripatel@wii.dev>
To: =?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, netdev@vger.kernel.org,
	bpf@vger.kernel.org, Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>,
	Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	"Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
	linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next v2 11/15] net/mlx5e: Receive into XDP-only
 memory providers
Message-ID: <ayBHAKDbK14wQLl+@wii.dev>
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-12-bjorn@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204162723.755897-12-bjorn@kernel.org>
X-Authenticated-Id: ripatel@wii.dev

On Fri, Dec 04, 2026 at 05:27:16PM +0100, Björn Töpel wrote:
> Let striding RQs with a program take XDP-only providers, and accept
> queue restarts with one, as other providers refuse XDP. Binds on the
> cyclic RQ fail, as it would spin on a short FILL ring.
> [...] 
> At MTU 1500, the linear RQ puts one packet per 4 KiB chunk. The
> nonlinear RQ puts every byte in fragments, so its head reaches the
> socket only with metadata. A bind or unbind pauses all channels
> briefly.

TLDR on mlx5e, explicit return vs XDP_ZEROCOPY:
- 38% fewer L1d cache misses, +4-5% throughput (rxdrop, l2fwd)
- 2.4x lower l2fwd p99 RTT @ 4Mpps
- slight perf regression for rxdrop 64B packets (~10Mpps vs ~13Mpps)
- fixes a bug where RX overload causes TX starvation

Test env:
- ConnectX-5 100GbE (fw 16.35.1012, rx_striding_rq on)
- in KVM guest E5-2667v4 3.2 GHz Broadwell-EP
- External load generator & PTP timestamper (73.3Mpps peak) on same L2
- CPU mitigations enabled

"patched"  = xsk-explicit-return-v2 (a32020630d6d) vs
"baseline" = e5ba10df689a.

Modes:
- baseline legacy-copy:  net-next XDP_COPY mode
- baseline legacy-zc:    net-next XDP_ZEROCOPY mode
- patched  legacy-zc:    yours    XDP_ZEROCOPY mode
- patched  explicit-4k:  yours    XDP_UMEM_EXPLICIT_RETURN 4K  chunks
- patched  explicit-64k: yours    XDP_UMEM_EXPLICIT_RETRUN 64K chunks w MAP_HUGETLB

single core throughput (busy-poll)

	rxdrop 64B:
	- baseline legacy-copy:   6.270 +/- 0.346 Mpps (450 cyc/pkt, IPC 1.91, 5.05% L1d miss)
	- baseline legacy-zc:    10.518 +/- 0.514 Mpps (245 cyc/pkt, IPC 2.02, 5.37% L1d miss)
	- patched  legacy-zc:    12.924 +/- 0.317 Mpps (247 cyc/pkt, IPC 2.07, 5.27% L1d miss)
	- patched  explicit-4k:  10.364 +/- 0.326 Mpps (311 cyc/pkt, IPC 2.03, 4.62% L1d miss)
	- patched  explicit-64k:  9.111 +/- 0.072 Mpps (328 cyc/pkt, IPC 1.41, 3.29% L1d miss 16.00 pkts/chunk)

	rxdrop 1024B / 1500B (explicit-64k beat every mode):
	- explicit-64k: 51.60 Gbps (6.178 Mpps, 3.52% L1d miss) /
		        52.44 Gbps (4.312 Mpps, 3.28% L1d miss)
	- patched legacy-zc: 49.15 Gbps (5.885 Mpps) / 49.92 Gbps (4.105 Mpps)

	l2fwd 64B / 1500B (explicit return beat classic legacy-zc):
	- baseline legacy-copy:  0.448 Mpps /  4.74 Gbps (0.389 Mpps)
	- baseline legacy-zc:    3.951 Mpps / 40.51 Gbps (3.331 Mpps)
	- patched  legacy-zc:    5.689 Mpps / 41.01 Gbps (3.372 Mpps)
	- patched  explicit-4k:  5.779 Mpps / 42.76 Gbps (3.517 Mpps)
	- patched  explicit-64k: 5.943 Mpps / 41.09 Gbps (3.379 Mpps, 3.45% L1d miss)

l2fwd RTT (timestamped by HW at load-generator, 64B packets)

       Unloaded:
       - baseline legacy-copy:  min 4.16 us | p50 7.15 us | p99 10.46 us
       - baseline legacy-zc:    min 3.92 us | p50 6.02 us | p99  9.84 us
       - patched  legacy-zc:    min 3.87 us | p50 4.66 us | p99  7.36 us
       - patched  explicit-4k:  min 3.90 us | p50 4.66 us | p99  8.57 us
       - patched  explicit-64k: min 3.89 us | p50 4.67 us | p99  7.35 us

       Probe tail latency with packet flood background load:
       - 2 Mpps: explicit-64k      p50 5.26 / p99  9.32 us
              vs patched legacy-zc     5.42 /     12.62 us

       - 4 Mpps: explicit-64k      p50 6.64 / p99 10.18 / p99.9 113.4 us
              vs patched legacy-zc     7.09 /     24.69 /       536.7 us
       
       - 8 Mpps: explicit-64k      p50   133.7 / p99   163.5 us
              vs patched legacy-zc     1,123   /     1,711 us 
         (not counting drops, lots of drops here)

The 8 Mpps drop issue is quite interesting. 

With XDP_ZEROCOPY busy polling, there's a livelock-type bug in l2fwd:
- XDP TX ring fills up
- so app cannot clean XDP RX ring (since no free TX ring slot)
- so app kicks NAPI via sendto()
- XDP RX ring fills up
- kernel cannot post to XDP RX -> calls xsk_buff_free() to drop ->
  returns buffers to HW RX ring
- kernel shovels HW RX descriptors around without posting new stuff to
  XDP RX
- kernel does not have enough time to clean TX (which fixes the spin)
(I think, at least, this is my plausible diagnosis)

XDP_UMEM_EXPLICIT_RETURN, there's not any such buffer-ownership ping-
pong between HW and XDP rings, so it's naturally resistant:
- XDP TX ring fills up
- so app cannot clean XDP RX ring
- so app kicks NAPI via sendto()
- XDP/HW RX ring fills up
- NIC drops RX packets with 0 CPU time
- kernel has ample CPU time to clean TX

Nice work!

Tested-by: Richard Patel <ripatel@wii.dev>
