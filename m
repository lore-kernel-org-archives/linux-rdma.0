Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623490;
	b=MNoKImd/MYceknC0SiR7kae7CRr8XEWaxRJigfYSBjaEs/r4Wpwis8/7Ne2Hf6pg5MpI
	 54tJIurNMSBXHTR3K45f7/9TepGGLU4foqu4di2PRv0uzUNuQoX1aLudMNxNv44eyGc23
	 HV2FKBHd78EROJlkj6FjqP6h9dY/Yvwo+fFNYt9Sarab3nkFbqBNIzUkGt/rWpuZ3VOJH
	 UJb84x9YE+zj6TGedwZE9H8CrgLnbri1cEVRb0Y9WOylJzyG8h28ZLeqhspAaEbrSHT5u
	 Dfui5Qhylo5UHfVX4X4JrtdRoOx8/jtKpis5DGR9NelcmPkOiVRJIPQG/T/gboMbYLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Krqxav7v30a83Ml772prMw7B1/R5J0zBT79n2Jw3IoM=;
	b=HfPy7R44UKiFuOtVLjyz3Xlq3gLPpritT8VdHkrdxOCBvJ7SZAzNEF/qoBctDmpfln7h
	 4JmHu0JaH+oTVzGC/rq/MEjWoDMTOVkkPF2J7MCy1NwIj0EbTUenHKk4z3pEGAN16k3f1
	 zebGpdtfszppWLxzPjn7mx63Nz+J7BDby8Qqwc32K5nTHwW/QpFq/e/NrbuKeGsadrU3n
	 2+Fs/ADQW80tg35YVBWUge7DSOxQZFtU69wkPr+kasx9wnQLJwND1upFin27dCKtc5IkC
	 us5uleeSmnmRe2Z7R4aTk4+MSdUZstE0nrqDN33uxUEj/DzBMP0Vf5cft0OiP1MSDLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaiZVPuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198C3606A32D;
	Fri, 18 Dec 2026 19:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaiZVPuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F022A1F000D9;
	Fri, 18 Dec 2026 19:51:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623489;
	bh=Krqxav7v30a83Ml772prMw7B1/R5J0zBT79n2Jw3IoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UaiZVPuNkagyYZoVsSVOwJWsKFXwrauGGtk1uawFNIit6cerYlOlj5nrFp/q3RqeM
	 LcGfm8iyFbs8Xr6IhsOxW3tM4UI9miHSQW7IdyfoJfPkNhTkDU13yVCBmYHg1G3Wnl
	 8GjtjoVVwNbFboHJITVpTkvNEG5s8DB2v2k3VbjS3OBB9blTnCSc+QjmiEuS3h3Gts
	 +F8zgg4bORTzwAndZVhy15P9eeFzI7axto+BYyb0qvazjp5gHCTTJbtAfgKv2luYz1
	 ifKsGdO3CgCZ4FEA4kxoLF+ZsC5bxaGVvZG11/n2RckJJPun82e3LBdMj74nlXollJ
	 99+ELuWCeTKmA==
Message-ID: <sashiko-outbox-278581@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 46/83] splice: don't fault with the pipe locked in
 vmsplice_to_user()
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-46-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-46-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:51:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] splice: unconditional wr_wait spinlock in
  vmsplice_feed_user_unlocked()
- [Low] splice: batch-1 demotion for O_DIRECT pipes in
  vmsplice_feed_user_unlocked()
--

commit 7bfbb8c6a2e514c00dbee0e9161dd4babb49afd9
Author: Christian Brauner <brauner@kernel.org>

splice: don't fault with the pipe locked in vmsplice_to_user()

This commit gives vmsplice_to_user() its own loop so that it copies with
page faults disabled under the pipe lock and falls back to claiming a batch
of pipe buffers and copying them without the pipe lock on a fault.

> diff --git a/fs/splice.c b/fs/splice.c
> index 7d080567a45a0..90455a090d34e 100644
> --- a/fs/splice.c
> +++ b/fs/splice.c

[ ... ]

> @@ -1701,11 +1700,101 @@ static size_t vmsplice_link_pages(struct pipe_in=
ode_info *pipe,
>  	return total;
>  }
> =20
> -static int pipe_to_user(struct pipe_inode_info *pipe, struct pipe_buffer=
 *buf,
> -			struct splice_desc *sd)
> +static bool vmsplice_feed_user_consume(struct pipe_inode_info *pipe,
> +				       struct splice_desc *sd, size_t len)
>  {
> -	int n =3D copy_page_to_iter(buf->page, buf->offset, sd->len, sd->u.data=
);
> -	return n =3D=3D sd->len ? n : -EFAULT;
> +	struct pipe_buffer *buf =3D pipe_buf(pipe, pipe->tail);

[ ... ]

> +	if (buf->len)
> +		return false;
> +	pipe_buf_release(pipe, buf);
> +	pipe->tail++;
> +	sd->need_wakeup =3D true;
> +	return true;
> +}
> +
> +/* Copy a batch without the pipe lock. Returns like vmsplice_feed_user()=
. */
> +static noinline int vmsplice_feed_user_unlocked(struct pipe_inode_info *=
pipe,
> +						struct splice_desc *sd)
> +{
> +	struct pipe_buffer bufs[PIPE_DEF_BUFFERS] __uninitialized;
> +	unsigned int copied, nr, i;
> +
> +	nr =3D pipe_claim_tail(pipe, sd->total_len, sd->end, bufs);
> +	/* Wake the writers for the space made so far like read() does. */
> +	pipe_unlock(pipe);
> +	if (sd->need_wakeup) {
> +		pipe_wake_writers(pipe);
> +		sd->need_wakeup =3D false;
> +	}

[Severity: Medium]
Should this call splice_unlock(pipe, sd) instead of calling
pipe_wake_writers() directly?

vmsplice_feed_user_consume() sets sd->need_wakeup on every emptied buffer
even when the pipe was never full, and pipe_wake_writers() calls
wake_up_interruptible_sync_poll() without checking wq_has_sleeper().

On a large pipe with no waiting writers, every unlocked batch disables IRQs
and acquires pipe->wr_wait.lock, bouncing the cacheline shared with
pipe->mutex.  Calling splice_unlock() goes through wakeup_pipe_writers(),
which guards the wakeup with wq_has_sleeper(&pipe->wr_wait).

[ ... ]

> +static int vmsplice_feed_user(struct pipe_inode_info *pipe,
> +			      struct splice_desc *sd)
> +{
> +	bool unlocked =3D false;

[ ... ]

> +		/* Memory that needed a page fault once likely needs more. */
> +		if (likely(!unlocked))
> +			copied =3D pipe_buf_copy_nofault(buf, len, sd->u.data);
> +		if (unlikely(copied < len)) {
> +			/* Copy this buffer and more without the pipe lock. */
> +			iov_iter_revert(sd->u.data, copied);
> +			unlocked =3D true;
> +			ret =3D vmsplice_feed_user_unlocked(pipe, sd);
> +			if (ret <=3D 0)
> +				return ret;
> +			continue;
> +		}

[Severity: Low]
Does latching unlocked =3D true defeat batching for O_DIRECT pipes?

pipe_claim_tail() caps the claimed batch at one buffer when
PIPE_BUF_FLAG_PACKET is set so read() stops at packet boundaries, whereas
vmsplice_feed_user_consume() ignores that flag and keeps draining up to
sd->end.

After a single page fault on an O_DIRECT pipe with multiple queued packets,
every remaining packet runs a separate vmsplice_feed_user_unlocked() cycle
of unlock, wakeup, relock, and pipe_unclaim() barrier instead of draining
under one lock hold, even into already-faulted user pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D46
