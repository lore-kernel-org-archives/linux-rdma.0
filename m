Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775676;
	b=3BN89UFc82Wh+m0ZXODX8XtQiyOQSyMm4SfS7HBnTbf2t6xiAI1ll0de9x44iJr1ItX5
	 6usW7HYqnBB4SiTqwxwLNYKjGwZYrDvrS8kSWeg+ROKNwVdMdA33ygwU1tBMmzq7C9SkE
	 etmC1BsjSC64UaupY7jJKi6fGk6eNqjdgcPV1BrtW+sHx4HaiHQTphdPKxN2f5yXL3U/G
	 Vy3Py91AOVEJrgE35r0NCWbCbOHKR3dg2q5AXnZo7JBe5zOVvUV2jr0TV0wLuXs3Dm57e
	 zm0WQrhq9oERMddXltjBI0iyFHeUYAJdJCpEjsLs4pFiksJYRxTi/FwrY+J7FE6OBAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775676;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l6r6OMFEgMCP10csYJ9Ed36mrGjfylfisLUDJeUKJZ8=;
	b=ditiWhlrLQYVvdZMF4YBBZa3u4HcPovIk+qFWN2tSQ1R4ke0WWzAWtZRdMw4ZxfNUTWq
	 MSH2x7niZO0sOQ7bQhfOoNUzzdCs/TViioXLUHADDALix3+maDpWYofsUZJzHZWfNNuGq
	 MHLQPutErRQOoweBh9FacB/KnjpLKUs7dTrVpx/kUlsrOY8MBv27GGodeTFFjURCYOzjW
	 D1RyqIpmCi23jWjtkzG7ZrpKn1EdnXNQgB0UmPdl1ABE0CZAzqvKoNWua5bOGxXh04hOS
	 OwImOhImxGuoc9bJMoLBEj318fDdBQ/JVHuomMP9a3CBJy6xJIlC/4ODzQ9xZS+TTCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeQtSe9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7F0606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 14:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeQtSe9h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B47F1F000D9;
	Sun, 20 Dec 2026 14:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797775675;
	bh=l6r6OMFEgMCP10csYJ9Ed36mrGjfylfisLUDJeUKJZ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TeQtSe9hRLx3iJdChTh2AJmdjlwmxGOPrWULzqnG4eCIfwP/ZXtRvKkVqThnF1E0T
	 9AT1sKdHfXtDH/VdNpZa6ZVyQCdYLeH6z4ZRV1iApr0J0a4Olcdsrv1O7jDf/J0lu6
	 vx4t7sPMTnma4Db6d3xvE7BnFYSmDsHK1bpsOjMu/2OyHSQ9tILyZyj1ofg3f8bJIE
	 pvqK2HMdwyuaUneR6VmVtpYZR75X+9v2nz6qwjH8bzfciyGu/9nzkxM9FpfcqOsLq1
	 6QQLobiu+T6bHGI5jSdhXdrO64kNTLPlvLkLu2901s6YSgA4XpPq4TJvSHWhjfip0y
	 f1xQqjJckXrnQ==
Date: Sun, 20 Dec 2026 16:07:51 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Showrya M N <showrya@chelsio.com>
Cc: jgg@ziepe.ca, linux-rdma@vger.kernel.org, bharat@chelsio.com,
	Anumula Murali Mohan Reddy <anumula@chelsio.com>
Subject: Re: [PATCH] RDMA/cxgb4: Fix use-after-free of ep via
 iw_cm_id->provider_data
Message-ID: <20261220140751.GG21659@unreal>
References: <20261218135324.6286-1-showrya@chelsio.com>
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
In-Reply-To: <20261218135324.6286-1-showrya@chelsio.com>

On Fri, Dec 18, 2026 at 07:23:24PM +0530, Showrya M N wrote:
> From: Anumula Murali Mohan Reddy <anumula@chelsio.com>
> 
> Dumping cm_ids with "rdma res show cm_id" can crash in
> c4iw_fill_res_cm_id_entry():
> 
>  BUG: unable to handle page fault for address: 00007ffc37c14f4c
>  #PF: supervisor read access in kernel mode
>  #PF: error_code(0x0000) - not-present page
>  Oops: 0000 [#1] PREEMPT SMP PTI
>  RIP: 0010:__mutex_lock.constprop.0+0x209/0x6a0
>  Call Trace:
>   c4iw_fill_res_cm_id_entry+0x94/0x280 [iw_cxgb4]
>   res_get_common_dumpit+0x2ca/0x4a0 [ib_core]
>   netlink_dump+0x19f/0x3d0
>   netlink_recvmsg+0x1cf/0x290
> 
> iw_cxgb4 stores the ep in iw_cm_id->provider_data and never clears it,
> but the iw_cm_id outlives the ep: after the connection is closed or a
> connect request is rejected, it stays until the ULP destroys the cm_id.
> A dump in that window uses the freed ep. Above, its memory had been
> reused and mutex_lock() faulted on a garbage owner pointer.
> 
> Clear provider_data before the ep is released: in deref_cm_id(), and in
> c4iw_accept_cr() and c4iw_reject_cr(), which drop the ep reference taken
> for the connect request upcall without calling deref_cm_id().
> 
> The dump runs in parallel with the CM, so it can still read
> provider_data just before it is cleared and use the ep after the last
> c4iw_put_ep() frees it. To close that race, free the ep with kfree_rcu()
> and, in the dump, read provider_data and take an ep reference with
> kref_get_unless_zero() under rcu_read_lock(). An ep that is being freed
> has a zero refcount and is skipped; otherwise the reference keeps it
> alive while it is copied. provider_data is now cleared and read
> concurrently, so use WRITE_ONCE() and READ_ONCE().
> 
> Fixes: 116aeb887371 ("iw_cxgb4: provide detailed provider-specific CM_ID information")
> Signed-off-by: Anumula Murali Mohan Reddy <anumula@chelsio.com>
> Signed-off-by: Potnuri Bharat Teja <bharat@chelsio.com>
> Signed-off-by: Showrya M N <showrya@chelsio.com>
> ---
>  drivers/infiniband/hw/cxgb4/cm.c       | 11 ++++++++++-
>  drivers/infiniband/hw/cxgb4/iw_cxgb4.h |  1 +
>  drivers/infiniband/hw/cxgb4/restrack.c | 24 +++++++++++++++++++++---
>  3 files changed, 32 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/infiniband/hw/cxgb4/cm.c b/drivers/infiniband/hw/cxgb4/cm.c
> index a6f520f49d59..8bad18a9f71c 100644
> --- a/drivers/infiniband/hw/cxgb4/cm.c
> +++ b/drivers/infiniband/hw/cxgb4/cm.c
> @@ -149,6 +149,11 @@ static DEFINE_SPINLOCK(timeout_lock);
>  
>  static void deref_cm_id(struct c4iw_ep_common *epc)
>  {
> +	/*
> +	 * Hide the ep from c4iw_fill_res_cm_id_entry(). Do it before
> +	 * rem_ref(), which may free the cm_id.
> +	 */
> +	WRITE_ONCE(epc->cm_id->provider_data, NULL);
>  	epc->cm_id->rem_ref(epc->cm_id);
>  	epc->cm_id = NULL;
>  	set_bit(CM_ID_DEREFED, &epc->history);
> @@ -411,7 +416,8 @@ void _c4iw_free_ep(struct kref *kref)
>  	if (!skb_queue_empty(&ep->com.ep_skb_list))
>  		skb_queue_purge(&ep->com.ep_skb_list);
>  	c4iw_put_wr_wait(ep->com.wr_waitp);
> -	kfree(ep);
> +	/* c4iw_fill_res_cm_id_entry() may still read the kref under RCU */
> +	kfree_rcu(ep, com.rcu);
>  }
>  
>  static void release_ep_resources(struct c4iw_ep *ep)
> @@ -3101,6 +3107,7 @@ int c4iw_reject_cr(struct iw_cm_id *cm_id, const void *pdata, u8 pdata_len)
>  	mutex_lock(&ep->com.mutex);
>  	if (ep->com.state != MPA_REQ_RCVD) {
>  		mutex_unlock(&ep->com.mutex);
> +		WRITE_ONCE(cm_id->provider_data, NULL);
>  		c4iw_put_ep(&ep->com);
>  		return -ECONNRESET;
>  	}
> @@ -3113,6 +3120,7 @@ int c4iw_reject_cr(struct iw_cm_id *cm_id, const void *pdata, u8 pdata_len)
>  
>  	stop_ep_timer(ep);
>  	c4iw_ep_disconnect(ep, abort != 0, GFP_KERNEL);
> +	WRITE_ONCE(cm_id->provider_data, NULL);
>  	c4iw_put_ep(&ep->com);
>  	return 0;
>  }
> @@ -3228,6 +3236,7 @@ int c4iw_accept_cr(struct iw_cm_id *cm_id, struct iw_cm_conn_param *conn_param)
>  	mutex_unlock(&ep->com.mutex);
>  	if (abort)
>  		c4iw_ep_disconnect(ep, 1, GFP_KERNEL);
> +	WRITE_ONCE(cm_id->provider_data, NULL);
>  	c4iw_put_ep(&ep->com);
>  	return err;
>  }
> diff --git a/drivers/infiniband/hw/cxgb4/iw_cxgb4.h b/drivers/infiniband/hw/cxgb4/iw_cxgb4.h
> index e17c1252536b..6dd38934a326 100644
> --- a/drivers/infiniband/hw/cxgb4/iw_cxgb4.h
> +++ b/drivers/infiniband/hw/cxgb4/iw_cxgb4.h
> @@ -887,6 +887,7 @@ struct c4iw_ep_common {
>  	struct c4iw_wr_wait *wr_waitp;
>  	unsigned long flags;
>  	unsigned long history;
> +	struct rcu_head rcu;
>  };
>  
>  struct c4iw_listen_ep {
> diff --git a/drivers/infiniband/hw/cxgb4/restrack.c b/drivers/infiniband/hw/cxgb4/restrack.c
> index 4f45d961d913..a5d6f4f6e5cd 100644
> --- a/drivers/infiniband/hw/cxgb4/restrack.c
> +++ b/drivers/infiniband/hw/cxgb4/restrack.c
> @@ -206,12 +206,25 @@ int c4iw_fill_res_cm_id_entry(struct sk_buff *msg,
>  	iw_cm_id = rdma_iw_cm_id(cm_id);
>  	if (!iw_cm_id)
>  		return 0;
> -	epcp = (struct c4iw_ep_common *)iw_cm_id->provider_data;
> -	if (!epcp)
> +
> +	/*
> +	 * The ep may be freed concurrently: provider_data is cleared before
> +	 * the ep is released and the ep is freed via kfree_rcu(), so only
> +	 * use it if a reference can be taken under RCU.

I don't understand this comment or the patch. You added kfree_rcu() to allow
concurrent release, but now say that RCU protection is needed because of it.
That doesn't add up.

Thanks

> +	 */
> +	rcu_read_lock();
> +	epcp = READ_ONCE(iw_cm_id->provider_data);
> +	if (!epcp || !kref_get_unless_zero(&epcp->kref)) {
> +		rcu_read_unlock();
>  		return 0;
> +	}
> +	rcu_read_unlock();
> +
>  	uep = kzalloc_obj(*uep);
> -	if (!uep)
> +	if (!uep) {
> +		c4iw_put_ep(epcp);
>  		return 0;
> +	}
>  
>  	table_attr = nla_nest_start_noflag(msg, RDMA_NLDEV_ATTR_DRIVER);
>  	if (!table_attr)
> @@ -222,11 +235,13 @@ int c4iw_fill_res_cm_id_entry(struct sk_buff *msg,
>  	if (epcp->state == LISTEN) {
>  		uep->lep = *(struct c4iw_listen_ep *)epcp;
>  		mutex_unlock(&epcp->mutex);
> +		c4iw_put_ep(epcp);
>  		listen_ep = &uep->lep;
>  		epcp = &listen_ep->com;
>  	} else {
>  		uep->ep = *(struct c4iw_ep *)epcp;
>  		mutex_unlock(&epcp->mutex);
> +		c4iw_put_ep(epcp);
>  		ep = &uep->ep;
>  		epcp = &ep->com;
>  	}
> @@ -263,8 +278,11 @@ int c4iw_fill_res_cm_id_entry(struct sk_buff *msg,
>  
>  err_cancel_table:
>  	nla_nest_cancel(msg, table_attr);
> +	kfree(uep);
> +	return -EMSGSIZE;
>  err_free_uep:
>  	kfree(uep);
> +	c4iw_put_ep(epcp);
>  	return -EMSGSIZE;
>  }
>  
> -- 
> 2.52.0
> 
