Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727506;
	b=3ulUqJ7d1jv6xIWXMPaNFCE1QKZvwZvtnTEyjYUM7JstCPAtMZa6dcTIF0pbkt3TLgQ2
	 vBHxJ59FnTMSFmPeNXe6cGdvye5kqaXrsNM9hzciByleJPVFmE1u1I8YVozAmiCWcigGD
	 CNm9mr/rRnheKbz05NriQmPth9NNAUDq3erCTHFXE0VNLbD8r67TfeJmCQMVUA5pSWwHk
	 y9cU5M+LZw9PhVIJb7YTRhlveTXq+Dvvx+2Bl9Lb3b7diFEFndhy1piTqUJnkimOsoI75
	 7QM58pcts4XHKCjOEaUBi0+t3KPWm1cZocCcji44OdIB7t1ha4bbZNaSmr7Yq+dh3vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727506;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2Exoq3I4D/Ek8R2TyNj+yNhAb1bOr5/8W4uW3GjEfpU=;
	b=0FgxNX/gkrWUHZnIWcsKskYV5JuVUg27BwEpVQFhb4kpecLx8pvW8gVLIbo+J7fBXCV7
	 y01aIgEfycONVUWzOY5gWJYcK9QrFHJYG6iiIz+FXnVPlhbs8Gbt4BHGNaeBzRptSUNzB
	 1K8LbQKwAGwuhZPnlRkHgoF1eAi1xCFfEiW7wiLPc7RthkOY0Blv9EMpe8ODiiU5XnU2v
	 xgqM/gDcOgNlKKrm0KwnQL75CUMgo/G5t6w9R3WAk+CbkCvOgF6dQBjs737t5HmdWtiYk
	 4Ug1WH7QiMEnTk6WIGUb93zbzQG7wDLSjsEvwa+8pW+jujZXfYKo77/sT8DicX9L3qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lj0rTS2X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA56606A334;
	Sun, 20 Dec 2026 00:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lj0rTS2X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 878C31F000D9;
	Sun, 20 Dec 2026 00:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727506;
	bh=2Exoq3I4D/Ek8R2TyNj+yNhAb1bOr5/8W4uW3GjEfpU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Lj0rTS2XDpIwUoeWX89SFU+jkAQmzqzZf2hzO4uHbKQtwjM59V1zlZzEgD6uZpH9A
	 JIMzcOucgGZ7FTr92oBGTJin8wICHiTDou6Gg0iOtl1AMja5Y8ZtBuHPX2kRRDQpCR
	 UAffB1dQI3xjjORqRCcsEuUaBYx3Szz/U8E6naGeeG3AUbTiZPNfuggUJ4kt4VIKTr
	 LhWaCNY9twrAULtntBdlxrIRODMRMVl6mMG38AX4k3p8XKAYkNpvvhVC8SUI3uGj7X
	 gR7HieLF+eZB7EhVKautaI77rgseTIEddPeE4PAkqkDoRxn8o8vT5K951PJO9DIzyP
	 +GK6mIJL2J12g==
Subject: Re: [PATCH net-next v17 1/4] net: mana: track when the HWC has been
 handed to the PF
From: netdev-bot+sashiko@kernel.org
To: weh@linux.microsoft.com
Cc: longli@kernel.org, kotaranov@microsoft.com, kuba@kernel.org,
 davem@davemloft.net, pabeni@redhat.com, edumazet@kernel.org,
 andrew+netdev@lunn.ch, willemb@google.com, jgg@ziepe.ca, leon@kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 shradhagupta@linux.microsoft.com, horms@kernel.org, ernis@linux.microsoft.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, weh@microsoft.com
Date: Sun, 20 Dec 2026 00:45:05 +0000
Message-ID: <179772750512.3147.10701443346520722981@kernel.org>
In-Reply-To: <hwc-v17.47d894491436d81db492091cf21791e8.1@linux.microsoft.com>
References: <hwc-v17.47d894491436d81db492091cf21791e8.1@linux.microsoft.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch fixes several defects in the MANA HWC code but carries
  no Fixes: tags and no Cc: stable.
- [Low] The new comment in mana_hwc_destroy_cq() (hw_channel.c) says the
  EQ is destroyed before the CQ and comp_buf are freed "so EQ IRQ…

--

net: mana: track when the HWC has been handed to the PF

This patch has mana_smc_setup_hwc() report whether the PF may own the HWC
and stores that in hwc->setup_active. Teardown now uses setup_active instead
of gc->max_num_cqs to decide whether to send SMC_MSG_TYPE_DESTROY_HWC. The
device-reported max_num_cqs and cq_id are staged until gc->cq_table is
allocated and published, and teardown is reordered so the HWC EQ IRQ is
deregistered and an RCU grace period runs before cq_table and the HWC
queues are freed.

> mana_hwc_destroy_channel() currently uses gc->max_num_cqs > 0 to decide
> whether to send SMC_MSG_TYPE_DESTROY_HWC. That conflates PF ownership of
> the HWC with whether the VF happened to receive the
> HWC_INIT_DATA_MAX_NUM_CQS event: if establishing the HWC times out or
> fails before that event arrives, the PF already owns the HWC buffers and
> doorbells, yet teardown skips SMC_MSG_TYPE_DESTROY_HWC. Conversely, the
> device-reported max_num_cqs and cq_id are written directly to live GDMA
> state during IRQ handling before gc->cq_table is allocated.

[ ... ]

> Signed-off-by: Long Li <longli@microsoft.com>
> Signed-off-by: Wei Hu <weh@microsoft.com>

[Severity: Low]
The commit message describes several bug fixes. Should it also carry
Fixes: tags and Cc: stable?

The gc->max_num_cqs > 0 gate that skips SMC_MSG_TYPE_DESTROY_HWC came from
62ea8b77ed3b ("net: mana: Improve the HWC error handling").

The write to gc->max_num_cqs from mana_hwc_init_event_handler() before
gc->cq_table is allocated goes back to ca9c54d2d6a5 ("net: mana: Add a
driver for Microsoft Azure Network Adapter (MANA)"). In that window,
mana_gd_process_eqe() checks only cq_id >= gc->max_num_cqs before it
indexes gc->cq_table[cq_id], and the table can still be NULL.

The old teardown order in mana_hwc_destroy_channel() came from
684603842b78 ("net: mana: Add support to process throttled EQEs"). That
order frees txq, rxq and comp_buf while the HWC EQ is still on the GIC
eq_list. During that time, mana_hwc_init_event_handler() can still write
through hwc->rxq->gdma_wq and hwc->txq->gdma_wq.

684603842b78 is tagged Cc: stable@vger.kernel.org. Without a Fixes: tag
pointing at it, would stable trees that picked it up keep the old teardown
order?

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
> index fb9f38f65911c..dd77773a60d3c 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -384,14 +384,19 @@ static void mana_hwc_comp_event(void *ctx, struct gdma_queue *q_self)
>  
>  static void mana_hwc_destroy_cq(struct gdma_context *gc, struct hwc_cq *hwc_cq)
>  {
> -	kfree(hwc_cq->comp_buf);
> -
>  	if (hwc_cq->gdma_cq)
> -		mana_gd_destroy_queue(gc, hwc_cq->gdma_cq);
> +		mana_gd_detach_cq(gc, hwc_cq->gdma_cq);
>  
> +	/* Destroy the EQ before freeing the CQ and comp_buf so EQ IRQ
> +	 * deregistration drains handlers referencing hwc_cq.
> +	 */
>  	if (hwc_cq->gdma_eq)
>  		mana_gd_destroy_queue(gc, hwc_cq->gdma_eq);

[Severity: Low]
Is this comment accurate on the normal teardown path?

mana_hwc_destroy_channel() deregisters the EQ IRQ before it calls
mana_hwc_destroy_cq():

    if (hwc->cq && hwc->cq->gdma_eq)
        synced = mana_gd_deregister_eq_irq(hwc->cq->gdma_eq);
    ...
    if (hwc->cq) {
        mana_hwc_destroy_cq(gc, hwc->cq);

That call sets eq.msix_index to INVALID_PCI_MSIX_INDEX. When this function
then goes through
mana_gd_destroy_queue()->mana_gd_destroy_eq()->mana_gd_deregister_eq_irq(),
it takes the new early return:

    msix_index = queue->eq.msix_index;
    if (msix_index == INVALID_PCI_MSIX_INDEX)
        return false;

So this call runs neither list_del_rcu() nor synchronize_rcu(). Freeing the
CQ and comp_buf is safe only because the caller already waited for a grace
period.

At this commit, the drain the comment describes happens only on the
mana_hwc_create_cq() error path.

Later in the series, "net: mana: add dynamic HWC queue depth with reinit
path" moves HWC EQ IRQ registration into mana_hwc_prepare_channel(). After
that change the comment is never true. On the create_cq error path the IRQ
is not registered yet, and on teardown mana_hwc_teardown_queues() has
already deregistered it.

Could the comment instead say that callers must deregister the EQ IRQ and
wait for a grace period before calling this? A later change that relies on
the current wording and moves the caller's deregistration could cause a
use-after-free of hwc_cq.

> +	if (hwc_cq->gdma_cq)
> +		mana_gd_destroy_queue(gc, hwc_cq->gdma_cq);
> +
> +	kfree(hwc_cq->comp_buf);
>  	kfree(hwc_cq);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/hwc-v17.47d894491436d81db492091cf21791e8.0%40linux.microsoft.com
