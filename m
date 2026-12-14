Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258080;
	b=SdLP+cx38kxWf+qMWn/IQKUhrBhp2udyUtXu0zmN9kEhRAJdkmePQUiJRvdgDiTduX15
	 Gjhfk/1VJwEnhME+InvN2veozfhQgb9TvIbYmIT7EWytVia6x7a/VYhmtHA6NKyULG8Zj
	 Jr0Icyng4gvybLUvL2RdqSJetAREGV7F9Hd1GHlwl6zM9G5aKLo1fsKnr0AIHHgStbvbW
	 NlQPWejNEdLPZxJv4X7sqD/Owzpq8XUNJkCEAzbLJ+jUPC1jHj82MZa0y3dzg3biI9v9m
	 KFv54N6JVbFUsaH1fkVK+JE8HvY/OregDJNrHOpyxVsI0plaFw9YBwxhdbqIa8Di7Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=piuvU7MF5XCY2kBZnAyfdf8/vxcXRCpX1uMHH4lvI+I=;
	b=Td/S1iVOYu8wXmLON5tjfknIhgvZ1To5JBd2o1tw0JwdfCSxyIgmv/m9RQPyWvadWQlT
	 Jh2dzTZxWqQSqAOXrRdlj0sk7Zf3U380gBnHimQT4umRiD7Mc+vaHmF+gpUG15P/Cxagv
	 +qHgQVHVp1bTRQ/8eSivt6ih5B+J9m9VhlPPPdsk7hVpDfuDaaMvMOP34cYTkfwFjxrQ8
	 geuMzqywq1IXAMjh5K5id6mYXWZBiPA8k6jJKROLxVt0MOVmmtaTHxYy0vhQkkd8PbFFe
	 mDr55DU+9IpqK2W67vHfB8xWfZdCJbJiH0hejJN1tZUu4gpBKujMOZn6TDkniVk++Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BD2CPu8b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AD2606A331;
	Mon, 14 Dec 2026 14:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BD2CPu8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75B131F00936;
	Mon, 14 Dec 2026 14:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258080;
	bh=piuvU7MF5XCY2kBZnAyfdf8/vxcXRCpX1uMHH4lvI+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BD2CPu8bLIh3FHOazXLBxjDTGrFidwi99AkQaVmRQw8pobagDhc0AKvf2UsZYhJXC
	 RPF5nQe5Ec4kPyOnWwarFksLy/Ljh0wxXa5OsnGtmXtqB3bzU4gy9nzrdo7TRV9yWW
	 PgVSo1UCZ7qDOuis0TqYsUzzAKUAVFYu2z1Lcjkwwpip7NYIfy/M1UNfeuQizVMamc
	 FeqR3FMwoYGwb5xOgC81lf/UTyKJyfLNvn0eXoTRPjhtOY03f6uJf/IK6q4Isy37/2
	 nd+Ua53u5wpMJBw9rE4HDPTXdLunhpqvHWn+ikSb2y8v6fmUFfsQ4u7CRkVrMa4QKX
	 ln0tnslN3oyRQ==
Message-ID: <sashiko-outbox-268679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v15 3/4] net: mana: support concurrent HWC
 requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.3@linux.microsoft.com>
References: <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.0@linux.microsoft.com>
 <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.3@linux.microsoft.com>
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
Date: Mon, 14 Dec 2026 14:21:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: mana: missing EXPORT_SYMBOL_NS for
  mana_hwc_cancel_timeout()
- [Medium] net: mana: non-FIFO slot stealing and waiter starvation in
  mana_hwc_get_msg_index()
--

commit 16a64871a4170d77bd52d46fd98e213fba3f340f
Author: Long Li <longli@microsoft.com>

net: mana: support concurrent HWC requests

This commit replaces the HWC semaphore with a wait queue and adds locking to
allow concurrent HWC requests and drain active senders during channel
teardown.

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/n=
et/ethernet/microsoft/mana/hw_channel.c
> index 176c78ff08453..b37164a3a4362 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c
> @@ -10,31 +10,61 @@ static int mana_hwc_get_msg_index(struct hw_channel_c=
ontext *hwc, u16 *msg_id)
>  {
>  	struct gdma_resource *r =3D &hwc->inflight_msg_res;
>  	struct hwc_caller_ctx *ctx;
> -	unsigned long flags;
> +	unsigned long rem, flags;
> +	DEFINE_WAIT(wait);
>  	u32 index;
> -
> -	down(&hwc->sema);
> +	int err;
> =20
>  	spin_lock_irqsave(&r->lock, flags);
> +	rem =3D msecs_to_jiffies(hwc->hwc_timeout);
> =20
> -	index =3D find_first_zero_bit(r->map, r->size);
> -	bitmap_set(r->map, index, 1);
> +	for (;;) {
> +		if (!hwc->channel_up) {
> +			err =3D -ENODEV;
> +			goto unlock;
> +		}
> =20
> -	ctx =3D hwc->caller_ctx + index;
> -	ctx->msg_id =3D index;
> -	ctx->output_buf =3D NULL;
> -	ctx->output_buflen =3D 0;
> -	ctx->error =3D 0;
> -	ctx->status_code =3D 0;
> -	ctx->responded =3D false;
> -	ctx->resp_pending =3D false;
> -	refcount_set(&ctx->refcnt, 1);
> +		if (hwc->hwc_timeout =3D=3D 0) {
> +			err =3D -ETIMEDOUT;
> +			goto unlock;
> +		}
> =20
> -	spin_unlock_irqrestore(&r->lock, flags);
> +		index =3D find_first_zero_bit(r->map, r->size);
> +		if (index < r->size) {
> +			bitmap_set(r->map, index, 1);
> +			ctx =3D hwc->caller_ctx + index;
> +			ctx->msg_id =3D index;
> +			ctx->output_buf =3D NULL;
> +			ctx->output_buflen =3D 0;
> +			ctx->error =3D 0;
> +			ctx->status_code =3D 0;
> +			ctx->responded =3D false;
> +			ctx->resp_pending =3D false;
> +			refcount_set(&ctx->refcnt, 1);
> +			*msg_id =3D index;
> +			err =3D 0;
> +			goto unlock;
> +		}
> =20
> -	*msg_id =3D index;
> +		if (!rem) {
> +			err =3D hwc->abandoned_msgs ? -ETIMEDOUT : -EBUSY;
> +			goto unlock;
> +		}
> =20
> -	return 0;
> +		rem =3D min(rem, msecs_to_jiffies(hwc->hwc_timeout));
> +		prepare_to_wait_exclusive(&hwc->slot_waitq, &wait,
> +					  TASK_UNINTERRUPTIBLE);
> +		spin_unlock_irqrestore(&r->lock, flags);
> +
> +		rem =3D schedule_timeout(rem);
> +		finish_wait(&hwc->slot_waitq, &wait);
> +
> +		spin_lock_irqsave(&r->lock, flags);
> +	}
> +
> +unlock:
> +	spin_unlock_irqrestore(&r->lock, flags);
> +	return err;
>  }
> =20
>  static void mana_hwc_put_msg_index(struct hw_channel_context *hwc, u16 m=
sg_id)
> @@ -46,7 +76,7 @@ static void mana_hwc_put_msg_index(struct hw_channel_co=
ntext *hwc, u16 msg_id)
>  	bitmap_clear(r->map, msg_id, 1);
>  	spin_unlock_irqrestore(&r->lock, flags);
> =20
> -	up(&hwc->sema);
> +	wake_up(&hwc->slot_waitq);
>  }

[Severity: Medium]
Can newly arriving callers steal freed message slots from woken waiters in
mana_hwc_get_msg_index() and starve them?

mana_hwc_put_msg_index() clears the bit in r->map and drops r->lock before
waking the head waiter.  Because DEFINE_WAIT() uses
autoremove_wake_function(), wake_up() removes that waiter from slot_waitq
before it runs.  A new caller entering mana_hwc_get_msg_index() does not
check for pending waiters and can claim the cleared bit first:

CPU0 (waiter)          CPU1 (releaser)         CPU2 (new caller)
                       mana_hwc_put_msg_index()
                         bitmap_clear(...)
                         spin_unlock(&r->lock)
                         wake_up(&slot_waitq)
                                               mana_hwc_get_msg_index()
                                                 spin_lock(&r->lock)
                                                 bitmap_set(...) <-- steals
  finish_wait(...)
  spin_lock(&r->lock)
  no free bit
  prepare_to_wait_exclusive(...)  <-- re-queued at tail

When the woken waiter loses the race, prepare_to_wait_exclusive() appends it
to the tail of slot_waitq.  Under sustained HWC contention, this breaks FIFO
ordering and can starve waiters until they fail with -EBUSY on a healthy
channel, a regression from the previous semaphore.

Handing the freed msg_id directly to the head waiter under r->lock (or
refusing new callers when waiters are queued) would preserve FIFO progress.

[ ... ]

> +bool mana_hwc_cancel_timeout(struct gdma_context *gc)
> +{
> +	struct hw_channel_context *hwc;
> +	unsigned long gc_flags, r_flags;
> +	struct gdma_resource *r;
> +
> +	spin_lock_irqsave(&gc->hwc_lock, gc_flags);
> +	hwc =3D gc->hwc.driver_data;
> +	if (!hwc) {
> +		spin_unlock_irqrestore(&gc->hwc_lock, gc_flags);
> +		return false;
> +	}
> +
> +	r =3D &hwc->inflight_msg_res;
> +	spin_lock_irqsave(&r->lock, r_flags);
> +	WRITE_ONCE(hwc->hwc_timeout, 0);
> +	spin_unlock_irqrestore(&r->lock, r_flags);
> +
> +	wake_up_all(&hwc->slot_waitq);
> +	spin_unlock_irqrestore(&gc->hwc_lock, gc_flags);
> +
> +	return true;
> +}

[Severity: High]
Does mana_hwc_cancel_timeout() need EXPORT_SYMBOL_NS(..., "NET_MANA")?

hw_channel.o is linked into gdma_core.o, while mana_serv_reset() in
gdma_pci.c is built into the separate mana.o module.  Without exporting
mana_hwc_cancel_timeout() like mana_hwc_get_max_req_size(), modular builds
with CONFIG_MICROSOFT_MANA=3Dm fail at modpost with an undefined symbol err=
or.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v15.2ab7d14ab27=
f49cbbc958e47ac938cd0.0@linux.microsoft.com?part=3D3
