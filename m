Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518270;
	b=ZgPMylV+IQ9IWihSUWOTJilwYqqxMiZ2ZJtbYD53nZB8do6es44fJwEnxzDIGidQfF15
	 DtE1fBKJikgSmvOtbofyTkYiC1DJyEkraWgUh0t8fJhk9U5UU5WIy2klLGlviV2UmQmnO
	 6z6o8k7Wd+dXilGeUnxR+dq+3l93qjFV1pO6EBmqjZkqIWFTZeMf/bDmKlgMNQK6yJKDP
	 meLqY2yx6dAxbmWS3Oy1w23/B/V2i+29g9cZD+5KF7Z1oklvRLw9zK+QNIo+uGQENy+I7
	 ZhGg3rxOyW06IdtmlobQsMb5jt0T++qZw7XKGtySM23f7cb2fRefkQX/fJqKJX87Avg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518270;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=1k1H8Jj7eEJUUv4NdDixTSl5qe/2GVdeUp9yPloFQn0=;
	b=Wf55DrKK8d4aqd+m4hcJDHGtO3kS3EmBzCOrA21BXFc4nZ1zHmbPrD2mSdwoXyZ48ANj
	 wQoIUJwLrvlkYpblAkg5rJ643Rmpub/Bc1iMtyvZYByM2RZsVs572JXdw5BFdCCNO+0VQ
	 vPQHQ1ToQj5rYKK0FjeIRxWPmM/W6O4L058EhyUWsmGZLFHneO9jLwvAj62tbndoz4b0I
	 /o5SiQE29pcFXDin33m9ih/WLD+RxnZqJqmiBl7wNZplpJMevnnsByxDKfuaR0hHSEJI+
	 h+rL2CbojVHPj+p9pvasmaPceamrf+Iu7gxFc4xcoDXUcO09bYqn0fbh7yaVrSXmykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eVMw0/rL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FF6606A32E;
	Thu, 17 Dec 2026 14:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVMw0/rL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50C801F01566;
	Thu, 17 Dec 2026 14:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518270;
	bh=1k1H8Jj7eEJUUv4NdDixTSl5qe/2GVdeUp9yPloFQn0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eVMw0/rL7S8sWR5mKG4LNulV9JIr/6hVkNUK7f6i1ZrlHC/WNZWwoSko+N/5g3DLW
	 RWy3zBGv3pi6+NWJ6RxfZw5HYtwSV8vI7TviCgXvUQxzef2urSVKJSMCS+QgEUlg9x
	 sctumBuCOJxenH2qcT/mzG74t43Yj8BPHpwUMr/Jo7P5pHoxAf8wb8yfokaLgmIrul
	 6YIPdT+OklCfYxsjS1Qize813laN0Ex+HOoOn93VC4RSf9QmjQrreah5YffsuWrl+f
	 4atANeHYcKa/GcSJfQPhou1/zMLg4IZtCTV+zEp0Jbpp6ptnVa/k6V2KxS3pwnRnUX
	 FqDEpXXUriaMA==
Date: Thu, 17 Dec 2026 16:37:45 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/counter: fix a double unbind of a QP counter
Message-ID: <20261217143745.GA32164@unreal>
References: <20261216063236.83899-2-mjambigi@linux.ibm.com>
 <sashiko-outbox-272332@kernel.org>
 <a968577c-3e50-4248-b7e1-d46aa0709486@linux.ibm.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a968577c-3e50-4248-b7e1-d46aa0709486@linux.ibm.com>

On Wed, Dec 16, 2026 at 01:06:45PM +0530, Mahanta Jambigi wrote:
> 
> 
> On 16/12/26 12:16 pm, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] RDMA/counter: KCSAN data races on qp->counter and
> >   port_counter->mode.mode
> > --
> > 
> > commit 24705141e1face98dc1e3a9e06ffab6558944882
> > Author: Mahanta Jambigi <mjambigi@linux.ibm.com>
> > 
> > RDMA/counter: fix a double unbind of a QP counter
> > 
> > This patch looks up the counter by id in rdma_counter_unbind_qpn() and
> > revalidates qp->counter under counter->lock in __rdma_counter_unbind_qp()
> > before running the driver unbind and dropping the binding reference.
> > 
> >> diff --git a/drivers/infiniband/core/counters.c b/drivers/infiniband/core/counters.c
> >> index a2c85840c501a..0d148e11190f4 100644
> >> --- a/drivers/infiniband/core/counters.c
> >> +++ b/drivers/infiniband/core/counters.c
> > 
> > [ ... ]
> > 
> >> @@ -616,15 +628,25 @@ int rdma_counter_unbind_qpn(struct ib_device *dev, u32 port,
> >>  		goto out;
> >>  	}
> >>  
> >> +	counter = rdma_get_counter_by_id(dev, counter_id);
> >> +	if (!counter) {
> >> +		ret = -EINVAL;
> >> +		goto out;
> >> +	}
> >> +
> >>  	port_counter = &dev->port_data[port].port_counter;
> >> -	if (!qp->counter || qp->counter->id != counter_id ||
> >> +	if (qp->counter != counter ||
> >>  	    port_counter->mode.mode != RDMA_COUNTER_MODE_MANUAL) {
> >>  		ret = -EINVAL;
> >> -		goto out;
> >> +		goto out_counter;
> >>  	}
> > 
> > [Severity: Low]
> > Does this unlocked read of qp->counter trigger a KCSAN data race when two
> > STAT_DEL requests run concurrently? While one request checks qp->counter
> > here without counter->lock, the other can be clearing qp->counter with a
> > plain store in the driver's counter_unbind_qp() callback.
> > 
> > The new qp->counter != counter check in __rdma_counter_unbind_qp() also
> > races with a concurrent bind to a different counter under that second
> > counter's lock, and port_counter->mode.mode is read here without
> > port_counter->lock while paths like rdma_counter_set_auto_mode() update it.
> > 
> > Using READ_ONCE()/WRITE_ONCE() for qp->counter (and reading
> > port_counter->mode.mode under port_counter->lock or with READ_ONCE())
> > would avoid these data races.
> 
> Subject: Re: [PATCH rdma-rc] RDMA/counter: fix a double unbind of a QP
> counter
> 
> Hi,
> 
> Thanks for the review. These are hint reads, not the authoritative check
> for the unbind.
> 
> The same-counter case is serialized by `counter->lock`:
> `__rdma_counter_unbind_qp()` revalidates `qp->counter == counter` under
> that lock, and the driver re-reads `qp->counter` under its own lock
> (`mqp->mutex` in mlx5). A stale value observed before the lock either
> returns `-EINVAL` or makes the driver call re-check the pointer, so the
> race cannot corrupt the refcount.
> 
> The remaining case — a concurrent bind to a different counter writing
> `qp->counter` under that counter's lock — is the separate bind-vs-unbind
> gap. This patch only serializes unbind-vs-unbind for the same counter
> and does not claim to close that one.
> 
> `port_counter->mode.mode` is a policy check: a concurrent mode change
> only decides whether this manual-mode request is accepted, and it was
> read unlocked before this patch as well.
> 
> All three accesses predate the change: the old code read `qp->counter`
> twice and `mode.mode` unlocked in `rdma_counter_unbind_qpn()`, and
> `__rdma_counter_unbind_qp()` read `qp->counter` before taking the lock.
> The patch passes the counter in and moves the recheck under
> `counter->lock`; it does not add a new race class.
> 
> `READ_ONCE()`/`WRITE_ONCE()` would be reasonable hygiene, but the stores
> are in mlx5 and ionic, so it would spread this stable fix across
> drivers. I can send a separate cleanup adding the annotations (or
> `data_race()` for the hint reads) if wanted.

I’d prefer a correct solution backed by an actual stack trace in the
commit message.

Let’s drop this patch for now.

Thanks

> 
