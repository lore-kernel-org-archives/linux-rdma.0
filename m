Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578743;
	b=kt0zWsX6K2UpDIHC+CdcyDrldXIREbGKCOkeX0DDBMfX80JMihmhESda1gtsDnDeJlh1
	 q2sm3NOYc+McByvb9R00cBHk8XC7ZBQSWW1c1UKXNJS9LKL2NRrZD50EWrsQ2iWkaI7fq
	 Q/LvGxXkqLdYo74DwyKJUGI9BI3wgULquTHawTx7KjcvRd7dlPM61gDyFCsIgtkMirX3T
	 SKUCU8G4nhOZXLxxtP4BrHBJUUCDST6nUotx7KiSb0sMahKoSIHbzpiofJknrD41G/eLp
	 Stkq8jHSvYRi7WqqxffgEecgzYolF7P8GgmUWa0RPyB2ImzG1PuA0nKtn1+CD68uaKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lDkoyXQ7mg2geDx+NqOAHzfLn8AtWhe25nuHa/CZgCw=;
	b=PCTrONQ1E2Lf4QeQs4tnXfWE9uhbeZebTjU++NLc4LZwp72HiYwak7UfYrdjsMTAnRzN
	 cg1II2XtV4i2/5hM0vA5nurrUcoXj+AoUMVF60/94NWMRrC/r0PhJWexl3bBld/QPvavW
	 1t7MgJZNroz0Wts6nSfulRefQtEKnJl2+UL2r8XNSPGyP7N/shLkDV75CjRbQuI6OI4S8
	 1bnN6C/Jx89WcR+DTjMBXxzx8QV83v8hm1fuFsaqgZZpRgVapJomkdw2l8hgzn3EjeysM
	 +QXr9VSJCVccUS6L6woz4Mr5HIP8VCxXodl7TZ5HRkbDoqX0tU1rVrdw8td9UCsNcjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xw8QI4wa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2EC606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 17:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xw8QI4wa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BBD81F0092B;
	Sun,  6 Dec 2026 17:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578743;
	bh=lDkoyXQ7mg2geDx+NqOAHzfLn8AtWhe25nuHa/CZgCw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xw8QI4waAXm2FlSadEWPeKWqsN1qqNk89jikh/PhdtsOrufmJ1tiuPcv+kiEDI0Vl
	 U4G2hDqHWWthHNdP/SKzNP8u+ql5oBQhs9ptSgVVdjzbX7y7DDnZz6ImPBj6VXfCdo
	 FAOEGHMCIiBglGYakXQo4v9DeOITkcIYbF72YFzRRPfP7C3yw9Kd/m60gKFOwj4YYX
	 Q8cwGJkT84/Jeb9cgGnwwmrjmrciXz1QyNWqSw9dE4rcxkQ8phhOj5YlEGMQ1eX1R1
	 iDFs8UPqJmNi52LW5ht19p5XVUIB3ItIZfbtBv6ZB4fTPOJGVoAfWQL9DFGySoQq17
	 AqAzZBjyylI2Q==
Message-ID: <sashiko-outbox-252673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] IB/hfi1: Wait for sdma_engine kobject release on
 unregister
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261206172229.3911254-1-irogers@google.com>
References: <20261206172229.3911254-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:39:02 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] IB/hfi1: module unload text UAF race in sde_kobj_release()
--

commit 17415a68c393e6824adeb877e08c0e556e12062a
Author: Ian Rogers <irogers@google.com>

IB/hfi1: Wait for sdma_engine kobject release on unregister

This commit adds a completion-based release callback to sde_ktype and
waits for each sdma_engine kobject release to complete in
hfi1_verbs_unregister_sysfs() and the error path of
hfi1_verbs_register_sysfs().

> diff --git a/drivers/infiniband/hw/hfi1/sysfs.c b/drivers/infiniband/hw/h=
fi1/sysfs.c
> index dc66938225896..7aa9735bd687b 100644
> --- a/drivers/infiniband/hw/hfi1/sysfs.c
> +++ b/drivers/infiniband/hw/hfi1/sysfs.c
> @@ -607,14 +607,16 @@ static const struct sysfs_ops sde_sysfs_ops =3D {
>  	.store =3D sde_store,
>  };
> =20
> +static void sde_kobj_release(struct kobject *kobj)
> +{
> +	struct sdma_engine *sde =3D
> +		container_of(kobj, struct sdma_engine, kobj);
> +
> +	complete(&sde->kobj_unregister);
> +}
> +
>  static struct kobj_type sde_ktype =3D {
> -	/*
> -	 * FIXME: Broken kobject lifetime (needs follow-up fix):
> -	 * hfi1_verbs_unregister_sysfs() calls kobject_put(&dd->per_sdma[i].kob=
j)
> -	 * and sdma_clean() frees dd->per_sdma via kfree() without waiting for
> -	 * final kobject cleanup.
> -	 */
> -	.release =3D NULL,
> +	.release =3D sde_kobj_release,
>  	.sysfs_ops =3D &sde_sysfs_ops,
>  };

[Severity: Low]
Can rmmod hfi1 unmap the module text while a kworker is still returning
from sde_kobj_release()?

When hfi1 is built as a module with CONFIG_DEBUG_KOBJECT_RELEASE=3Dy,
kobject_release() defers kobject_cleanup() to system_percpu_wq.  Once
complete() wakes hfi1_verbs_unregister_sysfs(), module unload can proceed
to free_mod_mem() without waiting for the worker to exit hfi1.ko:

CPU0 (rmmod hfi1)                 CPU1 (kworker)
hfi1_verbs_unregister_sysfs()
  kobject_del(&sde->kobj)
  kobject_put(&sde->kobj)
    schedule_delayed_work(...)
  wait_for_completion(...)
                                  kobject_delayed_cleanup()
                                    kobject_cleanup()
                                      sde_kobj_release()
                                        complete(&sde->kobj_unregister)
                                          /* preempted before return */
  /* woken up */
  ...
  free_module()
    synchronize_rcu()
    free_mod_mem(mod)
                                        /* return into sde_kobj_release */
                                        <-- use-after-free (module text)

Neither hfi1's teardown nor free_module() flushes system_percpu_wq, and
under CONFIG_PREEMPT_RCU=3Dy synchronize_rcu() does not wait for a worker
preempted outside an RCU read-side critical section.  If complete() is
not tail-call optimized (for example with CONFIG_FRAME_POINTER=3Dy),
resuming returns into unmapped hfi1.ko text and causes a kernel page
fault.

Keeping the completion release callback in built-in code, as
drivers/md/dm-builtin.c does for dm_kobject_release(), would avoid
returning into unmapped module text.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206172229.3911=
254-1-irogers@google.com?part=3D1
