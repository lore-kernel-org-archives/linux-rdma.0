Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622776;
	b=UhjL3Nwv/UEY1idnzuGjRRuRyEbujKO9n9DHb/fn5TpA0/pSZQb1D+u61iNsORAirI3z
	 965OduCIjgKmrzCRdmx8jB01ufsolqqBE4o6JPAoa5ConNSlQ8d3gbGhYp1dNO5OfM+fw
	 4FSOkvZwu1/w5cySPv+mx5w3Mqkt6lBOclnxq63K1qo9toIr2N81fMI1VqPA12N6nZ++9
	 sW93mO1uV+Yq+AcXlcrIgKqobB4477YyqzSO+2sJODWq95FBE6h/XfuLM0/THc2AE6pTM
	 qRRFO/0egeL0QKOpyWzuU0xIYXhRgHZ/M3uMfg6cAegiKMRMtQaYCEZGQ4nKvVN5TqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622776;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gLg11xHBWc3Nal1JeTtmWHC7m32Wai+5U9rs0fNJUzY=;
	b=Do04xQEzjqXSifCgeIUAMzO1nFTUH6MqTY10NE5Ymb2DCniIr/QMAapxNFB/86K6XOzz
	 4M3qKQ9+30Jv2W4E7YqIxPCuWKe5iVC3j68OcWzZ/9IrbRXLsdRBkfzpUUxUMKRwSVbqq
	 86P8XDbw3oulIEj/6ylUUhBVhZCea7krw3UA0Xq+AS9oxg3HQB0BizqbC+xwofriwOEcr
	 ZyqYlwBKIhMMKJ5xs4dHuZz1KEW2ulav/GZacV24SQBEdEe74mZUynv2OmMgLuRSH/erc
	 ampI9kT+gaepiGB3Qrq0F7JyrpX5yD8PTJhWQ9DF8ofE6CDf7Mh1/EwoNxl13SfhAEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hf9x2C/b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF30606A32D;
	Fri, 18 Dec 2026 19:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hf9x2C/b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1800C1F000D9;
	Fri, 18 Dec 2026 19:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622775;
	bh=gLg11xHBWc3Nal1JeTtmWHC7m32Wai+5U9rs0fNJUzY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hf9x2C/b0wFQiSJvxSIPPW1gsuYMBne1sinFcaMe+CmavOTk2gt7S+n2oerehPGkZ
	 EpCdrn8gkTo0WhE9nRetne9xQyVrZAnQ1m/rKlzz7W/Lv7tjZaaGscgPscJsyzD+Hn
	 PJ2SJ8OPsKgdqrhfe74LVmC0EBANsN9wSRoFI+5NGupISWvYzIWhl3Cu7YdKFvzS2v
	 TYzc6UwgHM//UBls1UYmgQnM/ySMapnPX/lFuLbjIn5G3LHDc2BzpgAyIDCPK4vcyt
	 qkQftW5AFAKg6lSrT5aJ/YRppO6M14g583bzWq0Nq8YGTbAMl9tE/+s2/fbPX93YB3
	 eDM2nvCXApfFw==
Message-ID: <sashiko-outbox-278547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 14/83] pipe: top up the page pool when a write has
 waited for space
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-14-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-14-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:39:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pipe: unconditional page prefill after interrupted or EPIPE
  write wait
--

commit 4f1153b433bda499962f681057653cf014f9c2af
Author: Christian Brauner <brauner@kernel.org>

pipe: top up the page pool when a write has waited for space

This commit replaces the plain mutex_lock() after waiting for pipe space
in anon_pipe_write() with anon_pipe_prefill_and_lock(), so large writes
refill the per-pipe page pool outside pipe->mutex on subsequent rounds.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index 1517cc492381c..ab00d4d822c78 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c

[ ... ]

> @@ -606,7 +606,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *=
from)
>  			wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM=
);
>  		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
>  		wait_event_interruptible_exclusive(pipe->wr_wait, pipe_writable(pipe));
> -		mutex_lock(&pipe->mutex);
> +		/* The read that made space has trimmed the pool. */
> +		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
>  		was_empty =3D pipe_is_empty(pipe);
>  		wake_next_writer =3D true;
>  	}

[Severity: Medium]
Should anon_pipe_write() skip anon_pipe_prefill_and_lock() when the wait
wakes due to a signal or a closed reader?

When wait_event_interruptible_exclusive() returns -ERESTARTSYS on a full
pipe, anon_pipe_prefill_and_lock() still calls alloc_page(GFP_HIGHUSER |
__GFP_ACCOUNT).  That can stall a signal-interrupted writer in direct
reclaim or memcg throttling before it aborts on signal_pending(current).

Similarly, when the last reader closes, pipe_release() wakes all blocked
writers via wake_up_interruptible_all(&pipe->wr_wait).  Each writer
allocates up to PIPE_PREALLOC_MAX pages before aborting with -EPIPE,
leaving PIPE_PREALLOC_KEEP pages pinned in the readerless pipe.

Using mutex_lock(&pipe->mutex) instead of anon_pipe_prefill_and_lock()
when wait_event_interruptible_exclusive() returns non-zero or
!READ_ONCE(pipe->readers) would avoid these allocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D14
