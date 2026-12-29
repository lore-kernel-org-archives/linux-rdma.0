Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537993;
	b=DP1PwSenefxHYX7Hg3DNuBVRYPmYHGkPHyV3Z51wFz3GL6HfylvSN9qt7jcjsqzLbXJC
	 IF5gorBfEnAenIQqpb9Nw/pJodLy9rGKBaShqJ/yNw5QS+3qXcuT8sjwdFmS9bSJXtKY1
	 IiHNTRzxv70/6sEEnfo/kF/AzVWDabd7B9srvh5Hl2LRw/y52NJqmc9px99YJmIFUTLsT
	 T1SouVCfHfJL9+8dDAgWnO91/4hxXgWxR7BxbnnVLlCb6lXBs6lZ+nv9P1iiu8OuXqJW8
	 hoR8TWKjTZh/3QM/5ent74C6CCq9k7Q0ffLV39/F5zalZpgu2pyFgkveii6mCZoFZiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537993;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=xo2k828YKhWbFqzNHBdW58UKy5LoPJdYMeXYeAsAyZQ=;
	b=uvH8BeeES2OHt/kzrWmTzd6F2aWaN30jfCYavmDGRbBMqdsuCPuI+9NDxtyZ4OsMrpPV
	 P55hmkKfhtflEQn/POEPQkcZTwxLZFVRltJMVSPOkv3gnYlltBAX3J9dNgoWmcpxozeND
	 VaikHUgu7RYUmWCt0ipgudHIDRVKq+6ZOgYcNyW5KPaK0BHxdQMtaV2LZuEh0/CWzEeXH
	 Y8ddOUMBCbfj/9vIUHB0EPbcjZQJw+hmSDfI10aTEifZGISL9ln5vJuVFjxvqwIFrufoL
	 Nq8hqYUGvmC2CK9d/oJpAUZ81+0S7XJe4q6x4S3SCLRIAPo11GxUfipNmEb10SywG+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2+T62sH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED34A606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 09:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2+T62sH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCE8C1F000D9;
	Tue, 29 Dec 2026 09:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798537992;
	bh=xo2k828YKhWbFqzNHBdW58UKy5LoPJdYMeXYeAsAyZQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y2+T62sHhuoZBYTKlcQsvENYoqNNA6CAzmO+GLTyPT5/97b5M7gkrjIfM73dwEJ8S
	 Q2f5FY3NU85AHszcten2SwgFpkQK9vX6aVUiaV+3Rn0EP87beocVZx9SUNfofQFVh3
	 NGNrx+0RDxeDvQjzNLR7R2e3JT5jMXS+q1jDO4akaGN1aheD+UXE4XeCrFOBMrlhGM
	 GR6q4MGKq6az53SWxxjsWUQJfuzdKnnXW7sczH2B5esbDKXtvIZmR9vZt789TTIj3P
	 SQySbY+an6nbwEUssKkLeRH6OhbU0+iY9a8VeVKYE90ulVmcz7GNE3ca8scLbb75D5
	 eUdvtOwPNd5Nw==
Date: Tue, 29 Dec 2026 11:53:09 +0200
From: Leon Romanovsky <leon@kernel.org>
To: =?iso-8859-1?Q?=D6mer?= Mete Kaya <omermetekaya0@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Jiale Yao <yaojiale02@163.com>,
	Li RongQing <lirongqing@baidu.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Ira Weiny <iweiny@kernel.org>, Doug Ledford <dledford@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagig@mellanox.com>,
	Hal Rosenstock <hal@mellanox.com>,
	syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH] IB/mad: Flush the CQ work before destroying the MAD QPs
Message-ID: <20261229095309.GC20225@unreal>
References: <20261224205340.1878631-1-omermetekaya0@gmail.com>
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
In-Reply-To: <20261224205340.1878631-1-omermetekaya0@gmail.com>

On Thu, Dec 24, 2026 at 11:53:19PM +0300, Ömer Mete Kaya wrote:
> The completion handlers return early once the port is off
> ib_mad_port_list, but nothing waits for a handler that has already passed
> that check. ib_mad_port_close() can then destroy the QP, and the handler
> uses it in ib_post_recv().
> 
> This was safe while completions ran on port_priv->wq, as destroying that
> workqueue flushed them. They now run on ib_comp_unbound_wq.
> 
> Flush the CQ work after taking the port off the list. Any later run sees
> that and doesn't touch the QPs. Do the same when opening the port fails.
> 
> Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
> Reported-by: syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=dc85416c4f95590b306a
> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
> ---
>  drivers/infiniband/core/mad.c | 2 ++
>  1 file changed, 2 insertions(+)

You sent two patches with very similar fix without any explanation which
one is the real one. So let's drop both of them.

Thanks
