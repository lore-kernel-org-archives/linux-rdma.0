Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844447;
	b=Wx2X5J6ylZTt5IIIKRlwFftWTdSeTrM1acPERo+02LLnrEDYDIj+NlBueMMx26Lq39X3
	 4lRqTc8OiSCjclppDjDDo6T6e4SqxU/5Vw60qBYO+A0KNegqxZD1JU49Va23YGMAe9Q6C
	 Ek3oKUBw7zOJq4CLVgQtTFTj8+tK/uIJA8SMWJ+9mg26DJpmB5iaSVTYCvWg9iS5DlVq+
	 mOcOqN8y+upILUDgzboJ/Al1iH5+UiAkvJbKhBF/A4U44cn6ebKt90+0BDCu2bKuPGn2N
	 TY+I2ARuJ8Jp5gHlMSchNcmQmCkl6q2CJMT/TPTWvi44Mmkfru/ZqN9NwyCuAvWq9TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844447;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QF8ejiBB5noh7Oh8kYj3/8D+ve7xbkvv1qUb4d8cUCU=;
	b=1UJzeCLL3R2opOFbFROikw6wsBE9+ijG5FTXVm3d7RYShFRrupZM3TGSvey1KMJlV4RV
	 tt+vIFaS7nVTman/g/MYR6rGtUIXLejgkomgSUUsTXtzr9WEry0VCL0fdaDgyHwTDBpFU
	 k9SPACCF9CiwOzW7MoashNrWG7CAAtujJl3AVQvbjbdcnNzrd5Pu/rQhVUtedq2zY9EV4
	 nlfJ5fAoPDY5Zt2RrKn3Hta3kFYPTzvwHoprBea+h/f1F/Fpa6C5mqP7Dgq5KwARnWHyD
	 jyOxRSgeTlCHl5H8JKRUjqIhgh8ZRnDQbqLUstWHRZGDATveM83V33mmjv+arFNBZ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4wHWKyU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3103606A686;
	Mon, 21 Dec 2026 09:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4wHWKyU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3998F1F000E4;
	Mon, 21 Dec 2026 09:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797844446;
	bh=QF8ejiBB5noh7Oh8kYj3/8D+ve7xbkvv1qUb4d8cUCU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j4wHWKyUQpLhaaXoa8LTImmF4MPITleeT1r+w9CrZ2m7Gphbo9fii2OhIjQOgVop1
	 hSyjQUer73snaRCCsPRdJi1VFkkvcgbxGDrRGaPp+GNOZutyi67QrLT/rHWWFDB/75
	 ktValqA0N2UooxyK6Gu2kkhcmahmWzFpl5dlXmUKv/zyjTGy+1/YkgXcjt58LvQIpb
	 Fo9tqXjSP0K/TxuaUST7ZjOgASAatXUJHdfWrRiX8UCSYCJsaKaN/lKB5p/nheam2H
	 /dAhbyg1duXc0rDufyPS3uasMpkjmHvr9FKijl5FQGH8k6no1pJKoU07GoXlA53gBX
	 9AtC7a/b1SNsA==
Date: Mon, 21 Dec 2026 11:14:03 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Jiri Pirko <jiri@resnulli.us>,
	Etienne AUJAMES <eaujames@ddn.com>, Parav Pandit <parav@nvidia.com>,
	zhenwei pi <zhenwei.pi@linux.dev>, Rosen Penev <rosenp@gmail.com>,
	linux-rdma@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/core: keep the GID table alive for GID
 entry references
Message-ID: <20261221091403.GF15982@unreal>
References: <20261216105522.79998-2-mjambigi@linux.ibm.com>
 <20261220095639.GB21659@unreal>
 <e8363609-9903-4459-98fd-428909e487b5@linux.ibm.com>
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
In-Reply-To: <e8363609-9903-4459-98fd-428909e487b5@linux.ibm.com>

On Mon, Dec 21, 2026 at 12:14:09PM +0530, Mahanta Jambigi wrote:
> 
> 
> On 20/12/26 3:26 pm, Leon Romanovsky wrote:
> > On Wed, Dec 16, 2026 at 04:25:23PM +0530, Mahanta Jambigi wrote:
> >> free_gid_work() re-derives the GID table from
> >> device->port_data[port].cache.gid. A client can hold a GID attribute
> >> reference (rdma_get_gid_attr()/rdma_hold_gid_attr()) past device
> >> unregistration; release_gid_table() warns about the entry and frees the
> >> table, and gid_table_release_one() then clears cache.gid. When the
> >> client later drops its reference, the delayed free_gid_work() runs
> >> without a table and dereferences NULL in mutex_lock(), panicking the
> >> kernel.
> >>
> >> Give the table a reference count, store it in the GID entry and take a
> >> reference for every entry. release_gid_table() drops the owner reference
> >> and the table is freed when the last entry is freed, after the table
> >> lock is dropped in the work path. The release-time leak scan runs under
> >> table->lock so it cannot race a concurrent entry free, and the work uses
> >> entry->table instead of looking it up through port_data. The dev_dbg()
> >> in the free path is dropped: it dereferences the device, which may
> >> already be freed when the delayed free runs.
> >>
> >> Found by code inspection; reproduced by holding a GID attribute
> >> reference across device removal: the release reports the GID entry ref
> >> leak and the delayed free oopses in mutex_lock().
> > 
> > So WARN_ON() did its job and caught a bug in the caller?
> 
> In that reproducer, yes: the test module holds the attribute across
> unregister on purpose. The patch does not silence the warning, it still
> fires. What changes is that the table then lives as long as the leaked
> reference, so a caller that never drops it leaks the table instead of
> oopsing. I agree that is masking the consequence of caller misuse, and I
> do not want that either.
> 
> > 
> > You're adding code that masks bugs in the caller, as your reproducer
> > demonstrated.
> 
> The reference I was targeting is the core's own: del_gid() queues the
> entry free through the kref, and the table can be released while that
> work is still pending, so free_gid_work() runs against a freed table
> with no caller involved. The original oops came from a syzbot rxe run,
> not from the synthetic holder, though I have not proven that the held
> reference there was the pending work rather than a client.
> 
> Two ways forward:
> 
> 1. Drop this patch and chase the caller from the original oops instead.
> 2. Rework it to drain the pending entry work before releasing the table,
> so the internal case is fixed and a genuine caller leak still fails loudly.
> 
> Which do you prefer?

Drop it, please.

Thanks
