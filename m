Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258086;
	b=q5bhyY9lvLeJx4JJKG20swfwdP3h3D0CNn+qBdKURSmtTvEGRofn2IPN0mgE8v8ydImI
	 bGOY2cwIdyqAJkN7AZQ3dN+tSXMlLza7RskN19vfpSpsWkOjZ70sWXD+618T8db0hnA2L
	 5KfAwafvlySd9jgPpZ48BjpPjgUVDr3ud/G2oZWDPwSVdXWGuK04Mk1nls9Gti3F1liVE
	 NqVB1Gb/fYdVmSerjRg3aTQXDujNESplDYNqjIQQ4AzSfnoUcJdcAODHPovCMVvx+8/7k
	 LF2AaTZUh1c7oZdGQyx0QQQgilSFa5f+a4T6sLfJDJ41dNfR2caIG1mgqFKWOA6YPww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nBhp2wfPn5e6FJrh7RoyHno9M5YQ2HWeEOM7xb6x/h8=;
	b=sIuS0bwlDqczuRZHzFzgL4P0ot8/FAO9fm6iIOmluDXJOgGaoFDM0eJ/lEG/1Of3tJ+m
	 nUrrfaItvBav58+sUkMJDfNCjg7qzGBa/tcenZEkHk3268rukzPE4Fkivnffr2TKfyCNy
	 JZKTpaJueo83Kgsx2KJQFKlpoyPHDJPPrLNuSQhp4nY4xzCFi7gVV9K4cVLcDX0GeidFH
	 ZcoGZJg52ugzixn5N+9at5Fqv0HvFRt4saNmcnmV4ixMX7L28x2aavFNmNONkW70cTcrh
	 YwIhYDQhOWVfashY7U810AGz4fl4x2nHhIFSTbZya6Kzirhbk+qxBleOfxinPTi8YMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buluQ8nB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FA5606A31D;
	Mon, 14 Dec 2026 14:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buluQ8nB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11BE31F01563;
	Mon, 14 Dec 2026 14:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258086;
	bh=nBhp2wfPn5e6FJrh7RoyHno9M5YQ2HWeEOM7xb6x/h8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=buluQ8nBhVaMhxz7GEcB6VL4dAtvOiHSXV/oqy3a3sEXvIVGyq6nFGsfckdLRXNWe
	 iiXHGL/LpMwdfdxB266LziroYquMZxpIhfV80CHz1tDRLXMqXbHphBSrkrNP0rPD8g
	 9lSSus/nGeqi4jB8q8PTAENZAQ70YgzzJpaSIVKgEshyNxrBhmFrryLJWVj2yvSm1v
	 XrsOwS08rHjsUj1Xtlol62/hlcLTgHRmMBr7HgDZlE/AZuRwqfsFreUvWXQNKW+s/6
	 SVeeT/7EiULfrD6T3Ok6NJn2oqnKkzQHKRXqIebDCXCeJYfqZYMJmICuuZudUQBR5t
	 fN72KqXtvZI9A==
Message-ID: <sashiko-outbox-268680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v15 4/4] net: mana: add dynamic HWC queue depth
 with reinit path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.4@linux.microsoft.com>
References: <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.0@linux.microsoft.com>
 <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.4@linux.microsoft.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:21:25 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] net: mana: early HWC EQ exposure races with queue and
  hwc_init_eqe_comp init
- [Medium] net: mana: inverted MAX_REQUEST and MAX_RESPONSE limits in
  HWC channel setup
- [Medium] net: mana: mana_hwc_depth_fits() caps depth at 8 and demotes
  >8 to 1
- [Low] net: mana: unmarked gdma_dev->doorbell reads in doorbell
  wrappers
- [Low] net: mana: hwc_timeout snapshotted before EQ fence in
  mana_hwc_rebuild_channel()
--

commit aff01b0abcfce04d18857c20b6e1587e1c36fc4e
Author: Long Li <longli@microsoft.com>

net: mana: add dynamic HWC queue depth with reinit path

This commit adds a reinitialization path in mana_hwc_create_channel() to
rebuild the HWC at a PF-reported queue depth larger than 1 with fallback to
the bootstrap depth on failure. It also adds doorbell bounds checks,
power-of-two DMA buffer sizing, and enforcement of reported request and
response message size limits.

> diff --git a/drivers/net/ethernet/microsoft/mana/gdma_main.c b/drivers/ne=
t/ethernet/microsoft/mana/gdma_main.c
> index 9e6c8b41ebb79..ffb7549249e5c 100644
> --- a/drivers/net/ethernet/microsoft/mana/gdma_main.c
> +++ b/drivers/net/ethernet/microsoft/mana/gdma_main.c

[ ... ]

> @@ -947,8 +966,8 @@ void mana_gd_process_eq_events(void *arg)
> =20
>  	head =3D eq->head % (num_eqe << GDMA_EQE_OWNER_BITS);
> =20
> -	mana_gd_ring_doorbell(gc, eq->gdma_dev->doorbell, eq->type, eq->id,
> -			      head, SET_ARM_BIT, 0);
> +	mana_gd_ring_doorbell(gc, READ_ONCE(eq->gdma_dev->doorbell), eq->type,
> +			      eq->id, head, SET_ARM_BIT, 0);
>  }

[Severity: Low]
Should the other mana_gd_ring_doorbell() wrappers also use READ_ONCE() on
gdma_dev->doorbell?

mana_hwc_init_event_handler() stays installed on the HWC EQ after init and
writes gd->doorbell with WRITE_ONCE() on GDMA_EQE_HWC_INIT_EQ_ID_DB.
Meanwhile mana_gd_wq_ring_doorbell() (as well as
mana_gd_wq_ring_doorbell_ext(), mana_gd_ring_cq(), and mana_gd_ring_dim())
still performs an unmarked read of gdma_dev->doorbell, which can race under
KCSAN if a duplicate or late init event arrives while HWC WQEs are being
posted. Using READ_ONCE() across all doorbell wrappers and ignoring
GDMA_EQE_HWC_INIT_* events once HWC init completes would close this.

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/n=
et/ethernet/microsoft/mana/hw_channel.c
> index b37164a3a4362..3d02213425cdb 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> +static int mana_hwc_build_channel(struct gdma_context *gc,
> +				  struct hw_channel_context *hwc, u16 q_depth,
> +				  struct mana_hwc_init_report *report)
> +{
> +	int err;
> +
> +	/* Queue creation exposes the EQ to IRQs before ESTABLISH_HWC. */
> +	WRITE_ONCE(hwc->gdma_dev->doorbell, INVALID_DOORBELL);
> +	err =3D mana_hwc_init_queues(hwc, q_depth, HW_CHANNEL_MAX_REQUEST_SIZE,
> +				   HW_CHANNEL_MAX_RESPONSE_SIZE);
> +	if (err) {
> +		dev_err(hwc->dev, "Failed to initialize HWC depth %u: %d\n",
> +			q_depth, err);
> +		return err;
> +	}
> +
> +	err =3D mana_hwc_establish_channel(gc, hwc, report);
> +	if (err)
> +		dev_err(hwc->dev, "Failed to establish HWC depth %u: %d\n",
> +			q_depth, err);
> +
> +	return err;
> +}

[Severity: High]
Can an early MSI-X 0 interrupt hit mana_hwc_init_event_handler() before
hwc->hwc_init_eqe_comp and the HWC queues are initialized?

mana_hwc_init_queues() -> mana_hwc_create_cq() registers the HWC EQ on
gic->eq_list while MSI-X 0 is already enabled, before mana_hwc_create_cq()
assigns hwc->cq, before hwc->rxq and hwc->txq are created, and before
mana_hwc_establish_channel() calls init_completion(&hwc->hwc_init_eqe_comp).

CPU0 (probe)                        CPU1 (<hardirq> MSI-X 0)
mana_hwc_build_channel()
  mana_hwc_init_queues()
    mana_hwc_create_cq()
      mana_gd_register_irq()
                                    mana_hwc_init_event_handler()
                                      /* invalid doorbell or INIT_DONE */
                                      complete(&hwc->hwc_init_eqe_comp)
                                        swake_up_locked()
                                          list_first_entry() <-- NULL deref
  mana_hwc_establish_channel()
    init_completion(&hwc->hwc_init_eqe_comp)

Because hwc is zero-allocated, hwc_init_eqe_comp.wait.task_list is
{NULL, NULL}, so list_empty() evaluates false in swake_up_locked() and
dereferences NULL in hard-IRQ context.

On the rebuild and bootstrap-fallback passes in mana_hwc_rebuild_channel(),
mana_hwc_establish_channel() also re-runs init_completion() (re-initializing
wait.lock and task_list) and resets hwc_init_* fields while the newly
registered EQ is already live on gic->eq_list.

In the same window during mana_hwc_init_queues(),
mana_hwc_init_event_handler() dereferences hwc->cq, hwc->rxq, and hwc->txq
without checking for NULL.

Initializing hwc_init_eqe_comp once in mana_hwc_create_channel(), resetting
per-attempt init state with reinit_completion() before registering the EQ,
and deferring EQ registration until hwc->cq, hwc->rxq, and hwc->txq are
allocated would avoid all three races.

> +static int mana_hwc_finish_channel(struct hw_channel_context *hwc,
> +				   const struct mana_hwc_init_report *report)
> +{
> +	int err;
> +
> +	/* The VF receives up to MAX_REQUEST and sends up to MAX_RESPONSE.
> +	 * If an init report omits a limit, keep the bootstrap buffer size.
> +	 */
> +	hwc->rx_msg_size_limit =3D report->max_req_msg_size ?:
> +				 HW_CHANNEL_MAX_REQUEST_SIZE;
> +	hwc->tx_msg_size_limit =3D report->max_resp_msg_size ?:
> +				 HW_CHANNEL_MAX_RESPONSE_SIZE;

[Severity: Medium]
Are rx_msg_size_limit and tx_msg_size_limit inverted relative to the VF's
request and response directions?

The VF is always the HWC requester: mana_hwc_send_request() sends
struct gdma_req_hdr requests on hwc->txq (GDMA_SQ) and receives
struct gdma_resp_hdr responses on hwc->rxq (GDMA_RQ). Assigning
max_req_msg_size to rx_msg_size_limit and max_resp_msg_size to
tx_msg_size_limit (and pairing them the same way in mana_hwc_tx_msg_limit()
and mana_hwc_rx_msg_limit()) causes mana_hwc_get_msg_index() to check
req_len against MAX_RESPONSE and resp_len against MAX_REQUEST, and makes
mana_hwc_get_max_req_size() return the MAX_RESPONSE-bounded limit.

If a PF reports asymmetric limits (such as a 4096-byte MAX_REQUEST and a
smaller MAX_RESPONSE), valid outgoing requests will be rejected with
-EMSGSIZE while oversized resp_len values will not be checked against
MAX_RESPONSE.

[ ... ]

> +static int mana_hwc_rebuild_channel(struct gdma_context *gc,
> +				    struct hw_channel_context *hwc,
> +				    u16 q_depth,
> +				    struct mana_hwc_init_report *report)
> +{
> +	u32 saved_timeout =3D READ_ONCE(hwc->hwc_timeout);
> +	int cleanup_err;
> +	int err;
> +
> +	err =3D mana_hwc_teardown_queues(gc, hwc);
> +	if (err)
> +		return err;

[ ... ]

> +	/* Restore the pre-rebuild timeout after fencing the failed EQ so a
> +	 * timed-out rebuild test cannot leave the bootstrap fallback at 1 ms.
> +	 */
> +	WRITE_ONCE(hwc->hwc_timeout, saved_timeout);

[Severity: Low]
Can saved_timeout snapshot a stale value before the bootstrap EQ is fenced?

CPU0                                CPU1 (<hardirq> MSI-X 0)
mana_hwc_rebuild_channel()
  saved_timeout =3D READ_ONCE(...)
                                    mana_hwc_init_event_handler()
                                      /* HWC_DATA_CFG_HWC_TIMEOUT */
                                      WRITE_ONCE(hwc->hwc_timeout, val)
  mana_hwc_teardown_queues()
    mana_hwc_destroy_cq()
  /* rebuild fails, fallback */
  WRITE_ONCE(hwc->hwc_timeout,
             saved_timeout)         <-- clobbers PF-configured timeout

Since mana_hwc_teardown_queues() leaves hwc->hwc_timeout untouched, reading
saved_timeout after mana_hwc_teardown_queues() returns would preserve any
timeout update delivered before the bootstrap EQ was torn down.

[ ... ]

> +static int mana_hwc_prepare_channel(struct gdma_context *gc,
> +				    struct hw_channel_context *hwc)
> +{
> +	struct mana_hwc_init_report report =3D {};
> +	int err;
> +
> +	err =3D mana_hwc_build_channel(gc, hwc,
> +				     HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH,
> +				     &report);
> +	if (err)
> +		return err;
> +
> +	if (report.queue_depth > HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH) {
> +		if (!mana_hwc_depth_fits(report.queue_depth)) {
> +			dev_warn(hwc->dev,
> +				 "HWC depth %u exceeds ring capacity, keeping bootstrap\n",
> +				 report.queue_depth);
> +		} else if (report.max_req_msg_size !=3D
> +			   HW_CHANNEL_MAX_REQUEST_SIZE ||
> +			   report.max_resp_msg_size !=3D
> +			   HW_CHANNEL_MAX_RESPONSE_SIZE) {
> +			dev_warn(hwc->dev,
> +				 "HWC maxima req=3D%u resp=3D%u differ from bootstrap %u/%u, keeping=
 bootstrap\n",
> +				 report.max_req_msg_size,
> +				 report.max_resp_msg_size,
> +				 HW_CHANNEL_MAX_REQUEST_SIZE,
> +				 HW_CHANNEL_MAX_RESPONSE_SIZE);
> +		} else {
> +			return mana_hwc_rebuild_channel(gc, hwc,
> +							report.queue_depth,
> +							&report);
> +		}
> +	}

[Severity: Medium]
Why does mana_hwc_prepare_channel() fall all the way back to depth 1 when
the PF reports a queue depth above 8, instead of clamping to the fitting
ring capacity?

mana_hwc_depth_fits() caps depth at SZ_4K / GDMA_MAX_SQE_SIZE (8) because
mana_hwc_create_wq() sizes the HWC SQ and RQ using generic worst-case
GDMA_MAX_SQE_SIZE (512) and GDMA_MAX_RQE_SIZE (256), even though HWC only
ever posts fixed single-SGE WQEs (64-byte SQEs and 32-byte RQEs per
mana_gd_post_work_request(), allowing up to 32 inflight pairs in the 4 KiB
CQ). If a PF advertises a queue depth of 16 or 32, the driver logs a
warning and leaves all HWC control-plane RPCs serialized at bootstrap
depth 1.

Since mana_smc_setup_hwc() does not pass a queue depth to the PF, clamping
the target depth to the maximum fitting depth (and checking
report->queue_depth >=3D target_depth on rebuild) would preserve concurrenc=
y.
Similarly, requiring exact equality with HW_CHANNEL_MAX_REQUEST_SIZE and
HW_CHANNEL_MAX_RESPONSE_SIZE skips the rebuild when the PF omits either
limit (0), even though mana_hwc_finish_channel() treats 0 as defaulting to
the bootstrap buffer size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v15.2ab7d14ab27=
f49cbbc958e47ac938cd0.0@linux.microsoft.com?part=3D4
