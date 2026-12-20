Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727512;
	b=B/f+6ad2RrEXTz9h6EuyDe997JDGXR1KmrODSOL7/veN8djuaxcSUlUbQkITnJQ0wt/K
	 h/6B4/ukOKzwrEKPvCZaJh6iRaFGgKGoKxgR1Q6ke2jvZ1HQ68cUV600srYD4JwQOGkNy
	 kDa0hAlKc48miKY7v8lcxh6vt0LByRGTH09Y8S562DPE7xQBhj7FcGWmiQnaW9/lJ743S
	 bTGb6KUHX1t3MMuiAkjhuSp/etOkOHgg3PMUd1bzQ/C61VdDYJ2LXXqP/gtNRCr4l3R+U
	 /AIoeAozJv8ArwczIk8Mqcnc44NyPye8C3MwOVS4guVwNBcZQUGLAWIfjjLoUGnJTFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727512;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4RO9vURoCcAQz+6Rcdmd3JDNuEW2Aw2mmCTZttLrIgs=;
	b=ZUvrO4CR0aWyQ5Q1pBtbiKL6GJLNbHoKEUV5JiK5jy03QHC7+5cHMrRKE1254/41s9oT
	 mXhb/+zvbAD7junaE6NHQk1ZSKMJuZr3rv3LiEuml9+UODg9w3ofXmDzDS3NCtEwWmQ4a
	 phY/K4RyGnjUwyWPSQ0xrgRrUAYSf6ErEhmB/PBTFaSunLRYz31TeitLcMVlYmfWwKU88
	 wJXFiThZMPAK1FS+1BAWJSaw7u+NnQO0GIIjmFaQgJQgjIEB0we5i0eNhJQHBU5LplZL3
	 8r9wTZgHJluSQspxe24+rPCBrcP+12E/mUA2rSBTMqswi9Vwhg4pneon7lRTBio4AaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edmqf5GL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D92606A33B;
	Sun, 20 Dec 2026 00:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edmqf5GL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7F251F000DE;
	Sun, 20 Dec 2026 00:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727512;
	bh=4RO9vURoCcAQz+6Rcdmd3JDNuEW2Aw2mmCTZttLrIgs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=edmqf5GL8+he1aw5r4TCmdvuTQ6bAfP0RkdnQjZAeMDAXvyQWdrbZu3NZugvh9koh
	 NlIW9zb7XV/Fm+L9Ss2pTP2f3nPa69kq0CIPHuMghtX1O9opm7p3lhOYZeJQrG0HTX
	 1u4hHfpRwRisnw7arA7RH5U+BthD/u27LXPPcKqz3ZAwMRESzClKZp3tJxCCJ1raRm
	 GzVjgtXjvI0BpIt3lrwk42OEc8G6N823VmpoF/sOc1gh7+Y01d3FuJHE5qPI7CnmyU
	 dtCFYJDYl8gvF7DIP25R72oFsS84HUr8gq6bi3Va1BvcnMk34eaiv2Wufthjb6TdSl
	 GaR0Un6TL7J5A==
Subject: Re: [PATCH net-next v17 4/4] net: mana: add dynamic HWC queue depth
 with reinit path
From: netdev-bot+sashiko@kernel.org
To: weh@linux.microsoft.com
Cc: longli@kernel.org, kotaranov@microsoft.com, kuba@kernel.org,
 davem@davemloft.net, pabeni@redhat.com, edumazet@kernel.org,
 andrew+netdev@lunn.ch, willemb@google.com, jgg@ziepe.ca, leon@kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 shradhagupta@linux.microsoft.com, horms@kernel.org, ernis@linux.microsoft.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, weh@microsoft.com
Date: Sun, 20 Dec 2026 00:45:10 +0000
Message-ID: <179772751048.3147.3922437943048142635@kernel.org>
In-Reply-To: <hwc-v17.47d894491436d81db492091cf21791e8.4@linux.microsoft.com>
References: <hwc-v17.47d894491436d81db492091cf21791e8.4@linux.microsoft.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Before this patch, the HWC_INIT_DATA_MAX_REQUEST and
  HWC_INIT_DATA_MAX_RESPONSE values from the PF were read and then…
- [Medium] mana_hwc_rebuild_channel() now tears down a live, tested
  bootstrap HWC (posted RQ WQEs, EQ/CQ/RQ/SQ rings handed to the PF via…
- [Low] This feature commit ("add dynamic HWC queue depth with reinit
  path") also contains fixes for bugs that exist today on the depth-1…

--

net: mana: add dynamic HWC queue depth with reinit path

The HWC first comes up at queue depth 1. If the PF reports a larger
depth that fits in the fixed 4 KiB rings, the patch tears the channel
down and rebuilds it at that depth, and falls back to depth 1 if the
rebuild fails. It also adds doorbell validation, gates the HWC init
events on an in-progress flag, and enforces the PF-reported message size
limits.

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
> index f4ef75a1eb371..16927aa978bbc 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -304,12 +334,28 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
>  
>  	switch (event->type) {
>  	case GDMA_EQE_HWC_INIT_EQ_ID_DB:
> +		if (!READ_ONCE(hwc->hwc_init_in_progress))
> +			break;
> +
>  		eq_db.as_uint32 = event->details[0];
> +		if (!mana_gd_is_valid_doorbell(gd->gdma_context,
> +					       eq_db.doorbell)) {
> +			dev_err(hwc->dev, "HWC: invalid doorbell ID %u\n",
> +				eq_db.doorbell);
> +			WRITE_ONCE(hwc->hwc_init_error, -EPROTO);
> +			WRITE_ONCE(hwc->hwc_init_in_progress, false);
> +			complete(&hwc->hwc_init_eqe_comp);
> +			break;
> +		}
> +
>  		hwc->cq->gdma_eq->id = eq_db.eq_id;
> -		gd->doorbell = eq_db.doorbell;
> +		WRITE_ONCE(gd->doorbell, eq_db.doorbell);
>  		break;
>  
>  	case GDMA_EQE_HWC_INIT_DATA:
> +		if (!READ_ONCE(hwc->hwc_init_in_progress))
> +			break;
> +

[Severity: Low]
The new code here is not wrong. But three changes look like fixes for
the existing depth-1 bootstrap path, not for the new rebuild path:

  - the doorbell validation in mana_hwc_init_event_handler()
  - the hwc_init_in_progress gating of the GDMA_EQE_HWC_INIT_* events
  - the INVALID_DOORBELL check added to mana_gd_ring_doorbell()

Before this patch, the PF-supplied value was stored without any BAR0
bounds check, unlike in mana_gd_register_device():

    gd->doorbell = eq_db.doorbell;

mana_gd_ring_doorbell() then does writeq() to
db_page_base + db_page_size * db_index.

Two more cases exist on the bootstrap path today:

  - An EQE that arrives before EQ_ID_DB rings with INVALID_DOORBELL from
    mana_gd_process_eq_events().
  - A late GDMA_EQE_HWC_INIT_DATA event can overwrite the RQ/SQ ids,
    pdid, gpa_mkey and dest_vrq_id/dest_vrcq_id of a live channel.

The commit message describes these changes as hardening "the protocol
and initialization boundaries exercised by the new path". Could they be
split out as separate fixes with Fixes: tags? That would let them go to
net and stable without the rebuild feature.

[ ... ]

> @@ -1060,23 +1160,209 @@ static void mana_hwc_teardown_channel(struct gdma_context *gc,

[ ... ]

> +static int mana_hwc_finish_channel(struct hw_channel_context *hwc,
> +				   const struct mana_hwc_init_report *report)
> +{
> +	int err;
> +
> +	hwc->rx_msg_size_limit = report->max_req_msg_size;
> +	hwc->tx_msg_size_limit = report->max_resp_msg_size;

[Severity: Medium]
Before this patch, HWC_INIT_DATA_MAX_REQUEST and HWC_INIT_DATA_MAX_RESPONSE
were read but never used. mana_hwc_test_channel() ignored its size
arguments, and mana_hwc_get_max_req_size() returned hwc->max_req_msg_size,
the fixed bootstrap buffer size.

Now they are enforced on every channel, including the depth-1 bootstrap
and the fallback:

mana_hwc_send_request()->mana_hwc_get_msg_index()
    req_len  > min(MAX_RESPONSE, SQ buf)  -> -EMSGSIZE
    resp_len > min(MAX_REQUEST, RQ buf)   -> -EMSGSIZE

mana_hwc_get_max_req_size() now returns min(MAX_RESPONSE, SQ buf). That
value bounds mana_gd_create_dma_region() and the new struct_size() check
in mana_ib_gd_create_dma_region().

Treating MAX_RESPONSE as the VF send limit seems to rest only on the
parameter naming in mana_hwc_init_queues(). The previous code used
hwc->max_req_msg_size as the outgoing request limit for both DMA region
creation paths, which reads the other way.

Suppose a deployed PF reports a non-zero value below the bootstrap sizes
in either field. Can requests that work today then fail with -EMSGSIZE
or -EINVAL? Examples are DMA region creation during probe and large
vPort or steering commands.

mana_hwc_prepare_channel() also warns "keeping bootstrap" when the
maxima differ, but the reported values are still installed here. Should
the commit message say these values used to be ignored, and cover
compatibility with existing PFs?

> +
> +	err = mana_hwc_test_channel(hwc);
> +	if (err)
> +		dev_err(hwc->dev, "Failed to test HWC: %d\n", err);
> +
> +	return err;
> +}

[ ... ]

> +static int mana_hwc_rebuild_channel(struct gdma_context *gc,
> +				    struct hw_channel_context *hwc,
> +				    u16 q_depth,
> +				    struct mana_hwc_init_report *report)
> +{
> +	u32 saved_timeout;
> +	int cleanup_err;
> +	int err;
> +
> +	err = mana_hwc_teardown_queues(gc, hwc);
> +	if (err)
> +		return err;

[Severity: Medium]
This tears down a live, tested bootstrap channel during a normal probe
or resume whenever the PF reports a depth above 1 that fits.

In mana_hwc_teardown_queues(), a failed DESTROY_HWC is only logged:

	if (hwc->setup_active) {
		err = mana_smc_teardown_hwc(&gc->shm_channel, false);
		hwc->setup_active = false;
		if (err)
			dev_err(hwc->dev, "Failed to tear down HWC: %d\n", err);
	}

The function then goes on to vfree(cq_table), mana_hwc_destroy_cq(),
mana_hwc_destroy_wq() and kfree(hwc->caller_ctx). By the time the error
reaches this check, the EQ/CQ/RQ/SQ rings and message buffers are
already freed.

mana_smc_teardown_hwc() itself says:

	 * For teardown, waiting for response is required to ensure hardware
	 * invalidates MST entries before software frees memory.

If DESTROY_HWC times out or the PF rejects it, can the device still DMA
EQEs, CQEs or RQ data into these freed pages? On the mana_gd_resume()
path, nothing disables bus mastering after mana_gd_setup() fails.

The cleanup_err teardown on the fallback path below has the same issue.
The old mana_hwc_teardown_channel() behaved the same way, but it only
ran on remove or failed probe. Here it is part of the normal success
path.

Would it be safer to leak the rings and buffers when DESTROY_HWC fails?
Another option is to avoid the DESTROY/re-ESTABLISH cycle altogether:
mana_hwc_depth_fits() keeps every hardware ring at 4 KiB, so only the
host-side bookkeeping and message buffers depend on the depth.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/hwc-v17.47d894491436d81db492091cf21791e8.0%40linux.microsoft.com
