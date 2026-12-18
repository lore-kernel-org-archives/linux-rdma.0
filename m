Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623049;
	b=roiV4V9iqbhC/HCAqlvJdOiulg1vMo2Cxsb9Mmvo/FakeNWVDGPWwwlC/Ongwfrb8RJe
	 3T5aBTpGn0z0y77o0v9nBdp8OGd0++2aImt0fQrMF9LsaZ/LhylrVoJDo9VjXyyB60cJU
	 HdWsQ8q1g8mwPwAmu/fW3eq3Z4UUOW5mD2bnDnOWwO3EhbTTMdZMYqKTP/YooN7VVSZvf
	 Pfg7Hh9FvJ7G0HFr4HG64Pu6++p1i6hPONyBA20PA5tZ73twWTs8za325ambHM2UP8ObJ
	 URP4Q9tqEEJC04PWv6BfQhQCD3LNANd3k59D1tLVJMu8xgDCy8MAN+HC5CwUVeHyFEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OWiKfdxHYawxYin/hbCy7SjAMbSfz1guPxzFq4HL258=;
	b=qEcecuhmyaB4cYUdQo8PYbEXTBMujYmxDTSU1aYpaUCb33Xw0bc8aGRzXD0Tem89SE1H
	 w49CQ5gH50dxSlH6vfsL4aNIegdCaOkR4ZgB9q8jXdSgv8WNLtlwbzcpuLgFkeT/dpczY
	 VByBlHmL6skRwIa8Ay0N8e32SN4T/iIRzyz0PUAeidCZV6Y+LH8/CND0IxeXH3hZhZReu
	 NxraTLkeYHvU4vdXNhBP396nyPzIERcl4RdZShOSqQrn+av3VBPpkJ7uJ1N9m8DSVj7dp
	 ywzEHI4Fw5ZMZEDWkDRrMgVaccX1CygMt76AgpxbtwrOMgfpSjrj9nu/sJN1GpTO2dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDTOBz0q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE99606A32D;
	Fri, 18 Dec 2026 19:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDTOBz0q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05B911F000D9;
	Fri, 18 Dec 2026 19:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623048;
	bh=OWiKfdxHYawxYin/hbCy7SjAMbSfz1guPxzFq4HL258=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FDTOBz0q3H+KOTnids7XAtzx0iOy9szS09SL4ydNilz0dgeK2pFkBH95pOdbGpU0y
	 /DipfzywYjRCpJ2mB0p2AbBBsFMu912tvVXAOU3wuW6zV/Xb0cBAAaX8Wzuf/Gv4Ni
	 lel1E+cugbeh5ULi3Y64VXRpdmA2JVmO1HT3T+SkSUpGwHBGa6I1DIc4XsxowOFXyR
	 tseVOOZ6rZUoQS7gQ3KufYydclIli0nRuIPXwmkUDWQ5QNbEAATCROSPhhfSDppON9
	 xDTZWAH3Zftr4NVd8eCLx2NgwREDC9tB7fnR54jn49xzCEuVTChXBvRvIeh6NIP/zt
	 w8HHV1ZsamCyQ==
Message-ID: <sashiko-outbox-278566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 30/83] pipe: leave a slot for each task that waits
 for space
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-30-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-30-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:44:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pipe: pipe_fill_slots() still exhausts free slots and starves
  space_waiters
--

commit 61bb643389cadd83baa8624be997b7de8e217f33
Author: Christian Brauner <brauner@kernel.org>

pipe: leave a slot for each task that waits for space

This commit tracks tasks sleeping for pipe space in pipe->space_waiters
and changes pipe_reserve() via pipe_fill_slots() to leave up to half of
the free slots for those waiters.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index cc459c682aa6f..8f2702de11c01 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -336,10 +336,25 @@ static unsigned int __pipe_reserve(struct pipe_inod=
e_info *pipe, unsigned int nr
>  	return nr;
>  }
> =20
> +/*
> + * Returns how many of the free slots of @pipe, which is locked, a fill =
may
> + * take. We leave a slot for each task that sleeps for space, up to half=
 of
> + * them.
> + */
> +static unsigned int pipe_fill_slots(const struct pipe_inode_info *pipe)
> +{
> +	unsigned int free =3D pipe_free_slots(pipe);
> +	unsigned int sleepers =3D pipe->space_waiters;
> +
> +	if (unlikely(sleepers))
> +		free -=3D min(sleepers, free / 2);
> +	return free;
> +}
> +
>  /* Reserve up to @nr free slots of @pipe, which is locked. */
>  unsigned int pipe_reserve(struct pipe_inode_info *pipe, unsigned int nr)
>  {
> -	return __pipe_reserve(pipe, min(nr, pipe_free_slots(pipe)));
> +	return __pipe_reserve(pipe, min(nr, pipe_fill_slots(pipe)));
>  }

[Severity: Medium]
Can pipe_fill_slots() still exhaust all free slots and starve tasks in
pipe->space_waiters?

When free is 1, free / 2 truncates to 0, so pipe_fill_slots() returns 1
and pipe_reserve() lowers pipe->max_usage to leave 0 free slots.  When a
reader drains a full pipe one page at a time, a looping splice() can take
that sole slot before a woken writer relocks, sending it back to sleep.

Concurrent pipe_reserve() calls also drive free to 1 and then 0 on any
pipe size, because each call lowers pipe->max_usage and the next
recomputes free / 2 against only the remaining free slots.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D30
