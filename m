Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394133;
	b=gIWH9hkU/ibbTf3cQyAPCjTRP9QqILKwRhleQwTNQpVs94gtQZDcVH7tgdNnE1BkoAGx
	 olhpPhoKA3uklgLi96zOwHOhVAvO0KB9PBHG3PvZC+O/ex6Khr/Yudnf3+pNpQ4EwMDVK
	 J6ErWZL9ttsV9FaASOQaUW5S6++1+AG+2L7KJBWzGAeAXihqNLcymhc3JjYRdrGqa/OMo
	 Bg4sZQBdHTUW6MeGHWvnb5rY28+HWB4R5QWN+Db6k7xG/7XxNjZMvICvx2vs6UGpj3qHd
	 Q0rDNNbXnZx/qxouSAxfQEp9Ex3U1YTgeoGOOwF9+gZEAeSkWbTh4uKzUPK0693FloQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394133;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Mx/kWWm1XQK+OGvah7/qw2v4JJxR/upMCfE+s6FLUVw=;
	b=0MMN0pPXJTKVM/KdmPdIQC0h1nkactKVS5NxKxjKNB8uQUtcjnc0lK7uKMr0IduYuUTt
	 9Vx4jua060pgeCd3aeoiIGStqOQLoqr9r1/jfpgSTh7GQzYZvD8aJfkm1KEkI14VMfZJR
	 GLxqdaeAvpG1Fm7sFyrd37wcU6f2Wm3ES6UAjDx2kVbNyoqdsPAMNZxABN6pHtwNTso8H
	 QBKfmEI8fCc5mmQKXOG3BuJ4F5CsjAUy21kt9mo+AEwdiKcRgQ5JZtIjUEq1Mt6yYuEwq
	 Vgk+drz6O5IfXjsJY0Alo4ZXg6REJnoH3OzUcxTU/WkJpn2h+zTNyVZo3ERZoiALAKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EEzxdfly;
	arc=none smtp.remote-ip=91.218.175.68
Received: from out-68.mta0.migadu.com (out-68.mta0.migadu.com [91.218.175.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D243F606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 17:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D243F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EEzxdfly
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Vgc247Zwtj2UUt49Jy/JgsBfMDisJfhNNnuJoq+abZs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798394129; v=1; x=1798998929;
 b=EEzxdfly/Gnn1acG7FUy8gOYSCf9TmqNkbYrD5D3Lhf8mVSYU7f3DZSJ1cYERa8WL+3/NWsm
 2ySv+tattzWcqpWuy9tgelSkJS58Nsq8Xb2+fnTcCSpze2MdnZ96nsA+YvZ2DkroSXeR0qinl/6
 u+FkCVpzlQuNklybpT7PDpUg=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5beb49ef2be6bd7b;
	Sun, 27 Dec 2026 17:55:29 +0000
X-Mizu-Trace-ID: 5beb49ef2be6bd7b
X-Migadu-Flow: FLOW_OUT
Message-ID: <d8c012e3-07a3-4d23-8564-d1bb95341dc3@linux.dev>
Date: Sun, 27 Dec 2026 18:55:24 +0100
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
Subject: Re: [PATCH rdma-next v2 0/4] RDMA/siw: complete each READ exactly
 once on error and close
To: james@jamessawyer.co.uk, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>
Cc: Michael Bommarito <michael.bommarito@gmail.com>,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
From: Bernard Metzler <bernard.metzler@linux.dev>
In-Reply-To: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 25.12.2026 18:34, James Sawyer via B4 Relay wrote:
> After an error, siw can complete one RDMA READ twice, or leave a READ without
> a completion. With nvmet-rdma the first corrupts memory and the second leaves
> a release worker waiting forever in nvmet_sq_destroy(). A peer can cause both
> before it is accepted as a host.
> 
> Patches 1 and 2 stop the second completion. A peer gets it by sending a
> header that siw_get_hdr() rejects while another message is unfinished.
> Patches 3 and 4 complete the READs that are left behind when an earlier READ
> fails or the connection is closed. Patch 3 needs patch 1.
> 
> Tested on a 7.4 kernel with KASAN, using a raw iWARP peer and nvmet-rdma on
> siw. Without the series, both double completions give a use-after-free and a
> double free. With it there are no reports, and 10 of 10 complete READs still
> work. When the peer fails one READ while a second one is outstanding, this
> many connections left a stuck worker:
> 
>    mainline 82b2a2eebc     3 of 3
>    Ubuntu 7.0.0-56         5 of 5 (no KASAN)
>    patches 1-3             4 of 18
>    all patches             0 of 19
> 
> The double completion was also reproduced between two machines on an Ubuntu
> 7.0 kernel. There the peer needs a read depth of 1 and two commands, because
> siw_sq_flush() was only called with a pending transmit before commit
> eac80b6c55ca ("RDMA/siw: Flush the ORQ when CLOSING or TERMINATE moves to
> ERROR").
> 
> The reproducer is not posted here. I can send it privately to a maintainer.
> 
> ---
> Changes in v2:
> - Merge the series "RDMA/siw: flush all outstanding READs on error and
>    close" as patches 3 and 4. I had called the two series independent; that
>    was wrong, patch 3 needs patch 1 (Sashiko).
> - Patches 3 and 4: update the changelogs for the new order. No code changes.
> - Retest the combined series.
> - v1 of patches 3 and 4: https://patch.msgid.link/20261224-siw-flush-reads-v1-0-b850c41c4194@jamessawyer.co.uk
> - Link to v1: https://patch.msgid.link/20261224-siw-reject-hdr-v1-0-98df58bda6af@jamessawyer.co.uk
> 
> ---
> James Sawyer (4):
>        RDMA/siw: Complete the interrupted message, not the rejected header
>        RDMA/siw: Check mpa_len before switching the receive context
>        RDMA/siw: Advance the ORQ when a READ completes in error
>        RDMA/siw: Flush outstanding work when closing the connection
> 
>   drivers/infiniband/sw/siw/siw_qp.c    |  4 +++-
>   drivers/infiniband/sw/siw/siw_qp_rx.c | 44 +++++++++++++++++++++--------------
>   2 files changed, 29 insertions(+), 19 deletions(-)
> ---
> base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
> change-id: 20261224-siw-reject-hdr-142b8bea5a1c
> 
> Best regards,
> --
> James Sawyer <james@jamessawyer.co.uk>

Hi James, many thanks for working on that.

Believe it or not, I’m taking a break at the moment – from
siw as well. As we do not look at a world-shattering problem,
please give me a few days off.
And, I’ve learnt from reviewing previous AI-driven patches
that it’s definitely worth taking a closer look before
accepting them.

Thanks!



