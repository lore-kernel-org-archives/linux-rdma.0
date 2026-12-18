Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623741;
	b=vzQkVcOEmcm2zaADha/tteO9fqj5EoHpYTN+XOQJxi/bKaZ7tPBoaOUJzL30aoZOylqQ
	 WZMmTvSuP+GyqXQk+n6rJSv9mCobw6xbb4WrjhHK9t+gX2nfrYP5g68fk4+jw6Fu0k61O
	 qGxmNc9Lpbr2WVpZTJwRdXu/S9Vlm0n6oMU/5cX/L6/kDvaskt6K9IkFwkEuPb4GzGThV
	 bml/KoGcwg3NdPGfAuPJU91L8rYCjry1zKOp8GDfu14q1kF4x5C85Pe0aNgjNn7l+FaW8
	 jhCzfgYxEEHN0nXUg/RLtP/SYlCMZzWhuQWnz+B8gfIrxaRq9pQNSzh1KTab5rRL68w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xIEP6X2USGKyGuNu6NlRPpWdcK6ma8KoUYTP38+UdB4=;
	b=1aq863nmuvL20dNrkN3iNVMkUFHDvJS57LhUIUyqbeF806oshwWHDhroXiAffVbRjWSG
	 cSIJLE0pmA5NFn3KitjdB0bbUHhuGmOXONvaX271PkTLrYWawLmOqSCQINBDDYcUj2Dzg
	 5YFi3nj9A9sctRY+qV4ewIYfHjs0gidwkSbDYxWIYhFLtxZc7Aw32PJMFbS1yRbpzkqTV
	 XkVeCayo+nBNfTIIoguBjEIqsqyFZtVYFXxTs15zaEoUhljS+12SdM7C4ZI5O3L4LtrWR
	 bPVIx7+V6AYRCTzAOI29jl9JBtvXSIP51un6xwmDhD+QRybCOMykK9F9neAhRB2djKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkuV5NmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91130606A32D;
	Fri, 18 Dec 2026 19:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkuV5NmR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1B71F000D9;
	Fri, 18 Dec 2026 19:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623741;
	bh=xIEP6X2USGKyGuNu6NlRPpWdcK6ma8KoUYTP38+UdB4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hkuV5NmRhuC9Ym6WOBEXO9l1wChbblMPB2RbRux8Rdt2/4+tVdsgrPFTJXgYkR9gw
	 U+fk8Rtz8Uw+sO6WXNC14AArcqxiEq0/LAZseiJ48Y5R/BRFCKT2JZueEVuQCNnsm9
	 lBm4841lGy3SLyevyoJd0FDq0EVLEvvK7fEiC1xtINiX1EpO0iqvFyhS1Psfk9VjhX
	 hfhHANnq2mxiqA+PWekZg/UYDHqrKuCAuqQeDaaTZlD+gAxcpH0mMYhHySxF+Pn1v5
	 fHrw4dsh7OPS0ITV2krPRgUbrORK+5f2E31B9HVNrxtqBlAr6zxuuOq+tG72ck6M+o
	 4R8XbcHQS1CBw==
Message-ID: <sashiko-outbox-278590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 58/83] pipe: serialize pipe_fasync() with the inode
 lock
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-58-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-58-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:55:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pipe: inode_lock() in pipe_fasync() causes FIFO stall and
  teardown hangs
--

commit a75ce7f901a0926e6ccb751adec4378ff9656418
Author: Christian Brauner <brauner@kernel.org>

pipe: serialize pipe_fasync() with the inode lock

This commit switches pipe_fasync() from locking the pipe to taking the
inode lock so that fasync_helper() allocations do not block pipe readers
and writers.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index b0dc3e2360e6e..8d60b0af080d6 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -1781,9 +1781,14 @@ static int
>  pipe_fasync(int fd, struct file *filp, int on)
>  {
>  	struct pipe_inode_info *pipe =3D filp->private_data;
> +	struct inode *inode =3D file_inode(filp);
>  	int retval =3D 0;
> =20
> -	__pipe_lock(pipe);
> +	/*
> +	 * fasync_helper() allocates so we use the inode lock to keep both lists
> +	 * in sync.
> +	 */
> +	inode_lock(inode);
>  	if (filp->f_mode & FMODE_READ)
>  		retval =3D fasync_helper(fd, filp, on, &pipe->fasync_readers);
>  	if ((filp->f_mode & FMODE_WRITE) && retval >=3D 0) {
> @@ -1794,7 +1799,7 @@ pipe_fasync(int fd, struct file *filp, int on)
>  		if (retval < 0 && read_ret > 0)
>  			fasync_helper(-1, filp, 0, &pipe->fasync_readers);
>  	}
> -	__pipe_unlock(pipe);
> +	inode_unlock(inode);
>  	return retval;
>  }

[Severity: Medium]
Can taking inode_lock(inode) here let named pipes stall filesystem metadata
operations and block FIFO teardown on remote or FUSE filesystems?

For a FIFO, pipefifo_fops uses the underlying filesystem inode, and toggling
FASYNC requires no inode ownership.  Because fasync_cache is SLAB_ACCOUNT, a
reader or writer over memory.high can throttle in try_charge_memcg() under
inode_lock(inode), stalling vfs_unlink() while it holds the parent dir lock.

In the reverse direction, vfs_unlink() and notify_change() hold
inode_lock(inode) across FUSE or NFS RPCs.  Since __fput() calls
pipe_fasync(-1, file, 0) for O_ASYNC files, close() and delayed_fput_work
can block uninterruptibly on a stalled filesystem RPC.

Pre-allocating with fasync_alloc() outside the lock and updating the lists
via fasync_insert_entry()/fasync_remove_entry() (or using a pipe-private
lock) would avoid taking the filesystem inode lock here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D58
