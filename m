Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537799;
	b=23vN8hjr/Oa/uoumGXAnyMe5beQxY49Jtto02PzVz0fp7cNuKloQQUiwpASAArjOyHJJ
	 oyilBHie+Qb//IsmpXjc7j/UfnaU/0YuXe5iupaCo72401zESmdrQL9hFvHrpgF4eGGng
	 hyobnk8E6GDcgrAdDS4hEF+LfhA8KePJz0el0Xi0cW6DXok2quYhxLXZBKOdSyMMUjlxA
	 JUjXxOk1Tpr1jYl95jtrSqLb0Rs45yViJ1705/U8mKR5c/JfUzDyL0rJrez+em0wFmOCW
	 Lz/iKBRkQWlvPtsTcDA3qB+s1Ayq3/UNq/OSSq0St+/5MFhTwGPN6lQvjVONS6g341A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537799;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=OID8f9M2Kgzp/Qw16rX6sndSr85bytY7HNeAVSYxpcU=;
	b=AZ4taXZw/oMbK5BKBslOQM/S8ZvvIv+Nj2bjJZVTdbC3nN6vj4Vd9QU14WSKs7AQIznM
	 bDPI3pFxtlQkpADF/XPItmpmaTpSVrLUpJsLj0/abVcerexfRwo/9GQD66WBdJz2Rmfc3
	 D167V/P/mzkgxeVM8+NYl5riP1LPLdgeX9dbbJ3eVnIoX+TZC5r7y38Q+i9tnGlt3VuYY
	 tX+4XzO/sTqmnlhLsZU4rDdIga9OeLVlt0nOFc+NdJyaw9QcW6p1fb++9saP15MhJsV8j
	 lERH19r8dWDkZJMdRBYasFQeJNeI4dQ5TrOhwinzBTcvPXkiNXZqa4GjUc8QZL7eUEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwWh1tP3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21B2606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 09:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwWh1tP3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05AC41F000D9;
	Tue, 29 Dec 2026 09:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798537799;
	bh=OID8f9M2Kgzp/Qw16rX6sndSr85bytY7HNeAVSYxpcU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OwWh1tP3pkLz7Pn6+MATpC5gyGLG2FEjBxEjbt/10E73yVDPYuIpWkcZ/bA8aoNE/
	 UVng3KJF/e6xVC/NdHcALo/8D97WedNyQWD96ea2m4KbhDlOmaOHSsIu/ZnC68nFBR
	 vo+oRWCEaarKsG5oR1i/iW15CT7Q0O+cmCsOkc/fH8Z3ctbX28Bf+xPu/MSMWJS81B
	 G7YspEFu5+wBLnvKKl8i7LoNcndcVsKVc4zBAsR1MQQSXm2QB81C0HjyCOGkruLd/w
	 YiV8aKsAfFzBsu1EnjtfFmGz5eUW0TSC7V2lxocn+bvAZ74kHoQKXrhIYudPTHJAa/
	 RzfVLE6f8F4fg==
Date: Tue, 29 Dec 2026 11:49:55 +0200
From: Leon Romanovsky <leon@kernel.org>
To: =?iso-8859-1?Q?=D6mer?= Mete Kaya <omermetekaya0@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Doug Ledford <dledford@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	Ira Weiny <iweiny@kernel.org>, Hal Rosenstock <hal@mellanox.com>,
	Sagi Grimberg <sagig@mellanox.com>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH] IB/mad: Wait for agent_send_response() before freeing
 the agents
Message-ID: <20261229094955.GB20225@unreal>
References: <20261224205426.1878905-1-omermetekaya0@gmail.com>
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
In-Reply-To: <20261224205426.1878905-1-omermetekaya0@gmail.com>

On Thu, Dec 24, 2026 at 11:54:10PM +0300, Ömer Mete Kaya wrote:
> agent_send_response() looks up the port agent and then uses it without a
> reference, sleeping in ib_create_ah_from_wc() in between.
> ib_agent_port_close() can unregister and free the agent in that time.

How is it possible in upstream code?

Thanks

> 
> agent_send_response() is only called by the receive completion handler, so
> flush the CQ work after taking the agent port off the list.
> 
> Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
> ---
>  drivers/infiniband/core/agent.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/infiniband/core/agent.c b/drivers/infiniband/core/agent.c
> index 7847ede210bf..7a5fe4b61c7f 100644
> --- a/drivers/infiniband/core/agent.c
> +++ b/drivers/infiniband/core/agent.c
> @@ -222,6 +222,11 @@ int ib_agent_port_close(struct ib_device *device, int port_num)
>  	list_del(&port_priv->port_list);
>  	spin_unlock_irqrestore(&ib_agent_port_list_lock, flags);
>  
> +	if (port_priv->agent[1])
> +		flush_work(&port_priv->agent[1]->qp->recv_cq->work);
> +	if (port_priv->agent[0])
> +		flush_work(&port_priv->agent[0]->qp->recv_cq->work);
> +
>  	if (port_priv->agent[1])
>  		ib_unregister_mad_agent(port_priv->agent[1]);
>  	if (port_priv->agent[0])
> -- 
> 2.56.1
> 
