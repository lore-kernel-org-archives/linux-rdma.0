Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622760;
	b=h8h/yAD6xHtY0NrYioNGVdVV8D1ZHDhanR9FWgmlBL0g9PokZ9W9pSYUdqI2B3F6WIe5
	 3jXwhrGBq7k5A1wbEnwCtITscLn5604aIN2mpYcuqYVGKeybPJpXQKDQOJuJHbSJaBdzr
	 ApxatZTICEK4RAlZd2TKV5tTWmd8npEsro73XoQBLN7uxyl4ufXKbKh64jDZfpnWP1teB
	 72kmT7i8qjbHlpDQf4VxKRBiswG1pJ4JoLaRVsQhj+DZk/UpZ0D4vxb80mNAgSOj7LMh4
	 kQMAAZ9o+qIndG9UxXrO7vRxX3Hf1hBK4wQG7A1Y+N86IbKAYDgueC9b095k6SOzgig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622760;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OFbZkxtmoPLbEqQa7rsV++AmxGwDKnOS7ojcY6balUI=;
	b=zKtNij0xiYT620TWKW5IqNgORxfkvF+IAGO0sjpmiiFSgab/2bw3jHzrB+C39xhK+8d7
	 rLpvPzWmchq7PBEcYdTMojNRZrTrprVkomEl1O8+PY3YRCBq3u5gpvQNjlyeRRFSuuvu/
	 T1v9/vuWkOGYL6HtaD8hLIvn15cE8FsMyYN3Wk+iY3FBzluTjg+Dftnf97CeHbDQe7qpZ
	 hNFz6zpqbMWWLY2t7pIoT8jk1mTydzGUGKpvJ4VhoJh5NkIa1oV9xXkfHa4udx4Nw8kaS
	 ww+VuvZZQ9JHkh8jAknsIUkNnl7pWM76ib7d3SjIBgE+qzqthkrDJoHlPeArd6T9tKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYBKNn2n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23261606A32E;
	Fri, 18 Dec 2026 19:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYBKNn2n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B37B21F000D9;
	Fri, 18 Dec 2026 19:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622759;
	bh=OFbZkxtmoPLbEqQa7rsV++AmxGwDKnOS7ojcY6balUI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XYBKNn2no1sqqxBtnwBMDchtSbZa1VEfykmRaqQ/2elwpzQib/2rGIxeKWqCStsSB
	 omc8MPNJjD/CdQzULRGd/Uypd1HOmLNowbdtqpZbYDgTvxWA3wNx4F36Gi+wcrAYmD
	 /KplF2+k7WArM8wDbZdTPNmdnNwBbIprkLe0WalTsQcBAZS/ALkWZu1o6Nu2davQL7
	 B0pDmRg7/WqjOY78YKLfOrz9hhFeS6Fvf1PQ7wPXKpHJJBqynydsCCKcNHOm61jn+u
	 yMIZ5jcEoSc9nhmu8ecJDGFgsb9IHR5DV6D2tZgy9lToTvaFpbj5h8chDxRbej8O5v
	 vWr8n4O3ihRJQ==
Message-ID: <sashiko-outbox-278544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 06/83] pipe: annotate racy checks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-6-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-6-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:39:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pipe: unmarked writes race with READ_ONCE() in pipe_poll() and
  coredump
--

commit 6922deec6a8019f3bf03910fd6d53ba8d425ff86
Author: Christian Brauner <brauner@kernel.org>

pipe: annotate racy checks

This commit wraps lockless reads of pipe->readers, pipe->writers,
pipe->w_counter, and pipe->max_usage in pipe_poll() and
wait_for_dump_helpers() with READ_ONCE().

Link: https://lore.kernel.org/r/20220308025820.2077261-1-lv.ruyi@zte.com.cn

> diff --git a/fs/coredump.c b/fs/coredump.c
> index 82ef9d115999a..f3d7f2b584029 100644
> --- a/fs/coredump.c
> +++ b/fs/coredump.c
> @@ -607,7 +607,7 @@ static void wait_for_dump_helpers(struct file *file)
>  	 * We actually want wait_event_freezable() but then we need
>  	 * to clear TIF_SIGPENDING and improve dump_interrupted().
>  	 */
> -	wait_event_interruptible(pipe->rd_wait, pipe->readers =3D=3D 1);
> +	wait_event_interruptible(pipe->rd_wait, READ_ONCE(pipe->readers) =3D=3D=
 1);
> =20
>  	pipe_lock(pipe);
>  	pipe->readers--;
> diff --git a/fs/pipe.c b/fs/pipe.c
> index 4c1122597a3c3..b5eea3a991c9d 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -728,18 +728,19 @@ pipe_poll(struct file *filp, poll_table *wait)
>  	if (filp->f_mode & FMODE_READ) {
>  		if (!pipe_empty(idx.head, idx.tail))
>  			mask |=3D EPOLLIN | EPOLLRDNORM;
> -		if (!pipe->writers && filp->f_pipe !=3D pipe->w_counter)
> +		if (!READ_ONCE(pipe->writers) &&
> +		    filp->f_pipe !=3D READ_ONCE(pipe->w_counter))
>  			mask |=3D EPOLLHUP;
>  	}
> =20
>  	if (filp->f_mode & FMODE_WRITE) {
> -		if (!pipe_full(idx.head, idx.tail, pipe->max_usage))
> +		if (!pipe_full(idx.head, idx.tail, READ_ONCE(pipe->max_usage)))
>  			mask |=3D EPOLLOUT | EPOLLWRNORM;
>  		/*
>  		 * Most Unices do not set EPOLLERR for FIFOs but on Linux they
>  		 * behave exactly like pipes for poll().
>  		 */
> -		if (!pipe->readers)
> +		if (!READ_ONCE(pipe->readers))
>  			mask |=3D EPOLLERR;
>  	}

[Severity: Low]
Should the concurrent writers to pipe->readers, pipe->writers,
pipe->w_counter, and pipe->max_usage also be marked with WRITE_ONCE()?

These fields are still updated with unmarked plain writes and compound
increments/decrements in wait_for_dump_helpers(), pipe_release(),
fifo_open(), pipe_resize_ring(), and watch_queue_set_size().

KCSAN does not treat compound plain RMWs (++/--) as atomic, and under
CONFIG_KCSAN_STRICT=3Dy it still reports data races against these READ_ONCE=
()
checks unless the matching writer sites are marked (or the fields use
__data_racy).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D6
