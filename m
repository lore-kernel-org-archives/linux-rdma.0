Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623852;
	b=oRCx9ocg0D9fsenYsx6fAxs3hM8YaRQ5+GQL2wG78mpRLv65JG0lwYrfVmD3SHXHgzKG
	 hc9TDyg3iTMFIfLb+nLwHCt5Ts9GfEFXWVkxkbwRzoCfhyxCwRj0g3Vhb5IrRmblh7cx1
	 D548NV0y5mY7A2WocIhUnvzZU/6uuVaWAOTqb3luKHsPQICx4rLQoi33BHdB8oiWoIx/M
	 RrwvzerRQWsVeVWO0H5MAX/PbC8s9sXEXATG1fb0lhNhHl2je//usDSspt1LW0F295Q0G
	 ZEEVNa2cCGzd5oSYHk87PrWWzffYpP+SiVmWOeLAjjitQ6qhwiAof/J5RhgS7ySWXkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623852;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+91Nx3oScJPdpbvY2exGXW4eRAh8GEuBCTyg0YsVV3c=;
	b=Lml5CM+OPFVJ4BSp+V4UaQyawnj9dJJHHBmsr10Gsqgcqaxbp6CSrO17vhVOLGfJ70ZD
	 e6MgQF61/OX0KXhDhwHTG7/NgKS/iY+t8lYs0ezQxXfhfsXoE28Yg4Crlhij5hY8AQ3Q+
	 smYh/GN4h9zswtc8mo+XN6pCt/bjkg5w6Ne27GXKb/Lp6861XhKfD67GqEB0QXiONyEfv
	 LDXNbKJlQv2+nRmDUoVnQBD/AIp9X6iU/a4QVxtx0LUIMcZabjOq0QoYdrTNqJ2THBHD6
	 ZF7e1bE9bHssHPHn/wAD6TndmQBLEDl9PYXWbsZRZlYha2NXHNZ3lwbBeFVukXhjvrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq+tLLQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD3F606A32E;
	Fri, 18 Dec 2026 19:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq+tLLQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC61A1F000D9;
	Fri, 18 Dec 2026 19:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623851;
	bh=+91Nx3oScJPdpbvY2exGXW4eRAh8GEuBCTyg0YsVV3c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hq+tLLQ1oZw6gX7ojggJd4La+nJRAtsCNbn21gXDRGEiIw/a68YpfDX/vvqlr+MUE
	 LZew2uJTiKbueqOijAHLmRxNeJazuZoY4lRLoyI+1OZm7J9I1FwSJzY57zR4sHpeLS
	 kw4K7+0PFs006kwvBxUEou3GGVOek8tCorMktl70xxKg6UAbcpzPaHhIazpkmFYFqw
	 9T+ySvTcFZ7P5/kZMeY9sSEzS+NR77h1cOFODJz/5HDrOWuwzwUXAVyt58fDs0Rert
	 T/L3N4jzYnCfzYTf5IdPZq0lrIBPECSPh2DNK1EZWXOmXxW5pTr2/11W0OUUrzNHFT
	 /1SstaY/uhZPQ==
Message-ID: <sashiko-outbox-278599@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across
 ->write_iter()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:57:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pipe: 16-bit index wraparound aliasing in pipe_end() on 32-bit
--

commit fec4009a2c3d58ca1586b08f59c2eb45479ca216
Author: Christian Brauner <brauner@kernel.org>

splice: don't hold the pipe lock across ->write_iter()

This commit drops the pipe lock across ->write_iter() in
iter_file_splice_write() by claiming the buffers being written and
recording the initial pipe head in sd->end, adding pipe_end() to stop
multi-iteration splices at that snapshot.

> diff --git a/fs/pipe.h b/fs/pipe.h
> index d04068436bc1a..007fe521b988c 100644
> --- a/fs/pipe.h
> +++ b/fs/pipe.h
> @@ -39,6 +39,26 @@ static inline bool pipe_has_data(struct pipe_inode_inf=
o *pipe)
>  	return !pipe_is_empty_lockless(pipe) && !pipe_claimed(pipe);
>  }
> =20
> +/*
> + * A consumer that drops the lock of @pipe only takes what the pipe held=
 when it
> + * started to take. It remembers the head at that point as @end and ends=
 there.
> + * Head and tail only count up so that is still the same place later. Re=
turns it
> + * for @pipe, which is locked, or the tail if another task took what was=
 left
> + * while the pipe wasn't locked.
> + */
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +				    unsigned int end)
> +{
> +	/*
> +	 * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +	 */
> +	unsigned int head =3D READ_ONCE(pipe->head), tail =3D pipe->tail;
> +
> +	if (pipe_occupancy(end, tail) > pipe_occupancy(head, tail))
> +		return tail;
> +	return end;
> +}

[Severity: Low]
Can pipe_end() alias a stale end on 32-bit kernels when the pipe lock is
dropped without pipe_claim()?

On !CONFIG_64BIT, pipe_index_t is unsigned short, so pipe_occupancy() wraps
every 65536 buffers.  If a consumer drops pipe_lock without claiming the
tail, concurrent tasks can cycle 65536 buffers while it is unlocked so the
saved end lands back inside (tail, head] modulo 65536.

This happens later in the series in commit "pipe: bound how many buffers
one lock hold walks", where splice_from_pipe_feed() unlocks without
claiming.  pipe_end() then returns the stale end instead of tail, so the
consumer keeps taking newer buffers instead of stopping at its snapshot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D38
