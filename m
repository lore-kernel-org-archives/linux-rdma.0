Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623751;
	b=JfJSy+jWvXUunHy0KiwQ2MxHpA0rUvHyWP3eMa3jCnCg3raIB4rjzDZ3gszSahBQjB+N
	 cBkxv4u+9KzFlAGGW475iyEkSmTBdJ+XFylDP1FaMNkB2HWnXnP16rkmIxLIQ3sCCzfsm
	 CAp8JcwT4KSfNTIqC1IpIhyan6FKE/Ll1OHg7QqvYDhrD0wVHogQ6N8OhEzAnv0xYMi21
	 MbUrHluSv4VTeLVOpuL9Po5Y9lx206ta0F0H8uJzjKY77vVS0vI3zHPJJb8A+1y+ZBT1N
	 aKanpFS41YOXIX5WhGgyY5mHVIPPrjc5QhPh1cRiqsSOvYxY0YX/PMoqKdi1WTnqkDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZrVhg7xOErpfd12ghpzcjxWDbFkT7+mNF1JWumeP4Pc=;
	b=HL0VwH+pFvFrdBM+xgtowA5S8oJ+SHx/EUt4DoJabPBbaKEiiHQhwUN632zIIlfzpHVl
	 vxhq+Gg92cm/G6E1zZamIExpXhI/ax37hQUkIrQAUncNUgbq/m37FftEJKz2Lqr3F5Yax
	 WA9s4mllNxfonYjrr9gbt4Akt1EmRtvDVeNSkUY5vSHN0IOaCpAj2cXBHu4+tr3KQlZCS
	 eiHQltj856dYjRPcAiqZeKewc/jI4P8cWtXbtjqLtRunLUGzBZcqCIAXj/lAfSp8rZ84k
	 xIiRK3X+7D2PI6Rf1kxRhpePAhvOdTT9bWKV0TtAW7IY65OEHqVSRMbo+u1CfmQZWaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuY8k4iA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6F1606A32D;
	Fri, 18 Dec 2026 19:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuY8k4iA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16AFB1F000D9;
	Fri, 18 Dec 2026 19:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623750;
	bh=ZrVhg7xOErpfd12ghpzcjxWDbFkT7+mNF1JWumeP4Pc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YuY8k4iAEQq4k4LkRqQRPc6swySoNDKcPIddXVsluJsTZyIvZr7nNFS5AMz3p6FGE
	 11chZaNec11rcrCCrRz/kOSdssG7BWOQimLVKbJacrLL4AO1foPGg/QtsruD/B9dL/
	 dYwjpMGn1P/kgfFnmxboHANZUOc8Cxt69ZWVUQ6PUBqT0IniPCez0G3sK/GDa+urHJ
	 mrMW/hwMLMDIgl7rlrJ3Glb5Z9vvCdcDzdLv9NTkz8YzSslyfhrm68oUPKeNtXd4ld
	 u4yNmvpNX5xxwnIOoV7FXt0safKt7hdVhCCcpSVOi/UTTovanQe4Ns2b2uOff5REcz
	 SH9NvYQxcZmLQ==
Message-ID: <sashiko-outbox-278592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 59/83] splice: don't grow iter_file_splice_write()'s
 vector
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-59-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-59-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:55:47 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] splice: capping iter_file_splice_write() breaks O_DIRECT and
  kernfs/sysctl
- [Medium] splice: using pipe->ring_size defeats stack fast path on
  private pipes
- [Medium] splice: capping write batch multiplies O_SYNC flushes and
  serializes O_DIRECT
- [Low] pipe: data race on pipe->ring_size between splice write and
  pipe_resize_ring()
--

commit 554f8c0c1fe9b021a39d46f5bd2e49ab5ef8fdc2
Author: Christian Brauner <brauner@kernel.org>

splice: don't grow iter_file_splice_write()'s vector

This commit sizes iter_file_splice_write()'s bio_vec array once before
locking the pipe, using a stack array for default-sized pipes and capping
the allocation at PIPE_HOLD_BUFS buffers instead of growing it under
pipe_lock().

> diff --git a/fs/splice.c b/fs/splice.c
> index 20ada9fe63104..8f3120d6f9d80 100644
> --- a/fs/splice.c
> +++ b/fs/splice.c
> @@ -734,16 +734,25 @@ iter_file_splice_write(struct pipe_inode_info *pipe=
, struct file *out,
>  		.pos =3D *ppos,
>  		.u.file =3D out,
>  	};
> -	int nbufs =3D READ_ONCE(pipe->max_usage);
> -	struct bio_vec *array;
> +	/* For a pipe of the usual size. The loop below fills it in. */
> +	struct bio_vec stack[PIPE_DEF_BUFFERS] __uninitialized;
> +	struct bio_vec *array =3D stack;
> +	/* If the pipe grows in the meantime it takes more than one write. */
> +	unsigned int nbufs =3D READ_ONCE(pipe->ring_size);
>  	ssize_t ret;

[Severity: Medium]
Does reading pipe->ring_size here defeat the stack fast path for private
pipes?

Once a task runs splice_file_to_pipe() into a pipe larger than 16 buffers,
splice_private_pipe_size() permanently grows current->splice_pipe->ring_size
up to PIPE_HOLD_BUFS (256) while splice_file_to_pipe() restores max_usage to
16.

Every later do_splice_direct() call (sendfile(), copy_file_range()) caps
each read in do_splice_read() to pipe->max_usage (16 buffers), yet
iter_file_splice_write() will allocate and free a 4 KiB bio_vec array on
every 64 KiB chunk instead of using stack[PIPE_DEF_BUFFERS].  Using
pipe->max_usage when pipe_is_private(pipe) is true would keep direct
splicing on the stack fast path.

[Severity: Low]
Can this lockless READ_ONCE(pipe->ring_size) race with pipe_resize_ring()?

CPU0                              CPU1
iter_file_splice_write()          pipe_fcntl()
  READ_ONCE(pipe->ring_size)        pipe_lock(pipe)
                                    pipe_resize_ring()
                                      pipe->ring_size =3D nr_slots
                                        <-- data race

pipe_resize_ring() updates pipe->ring_size with a plain store under
pipe_lock(pipe), which triggers a KCSAN data race against the unlocked
READ_ONCE() here.  Using WRITE_ONCE(pipe->ring_size, nr_slots) in
pipe_resize_ring() would pair the accesses cleanly.

> =20
>  	if (!out->f_op->write_iter)
>  		return -EINVAL;
> =20
> -	array =3D kzalloc_objs(struct bio_vec, nbufs);
> -	if (unlikely(!array))
> -		return -ENOMEM;
> +	if (nbufs > ARRAY_SIZE(stack)) {
> +		/* Only what one lock hold walks. */
> +		nbufs =3D min(nbufs, PIPE_HOLD_BUFS);
> +		array =3D kmalloc_objs(struct bio_vec, nbufs);
> +		if (unlikely(!array))
> +			return -ENOMEM;
> +	} else {
> +		nbufs =3D ARRAY_SIZE(stack);
> +	}

[Severity: Medium]
Won't capping nbufs to PIPE_HOLD_BUFS multiply O_SYNC flushes and serialize
O_DIRECT writes on pipes larger than 1 MiB?

Each 256-buffer batch calls out->f_op->write_iter() synchronously via
init_sync_kiocb().  On O_SYNC or O_DSYNC files, every batch runs
generic_write_sync() -> vfs_fsync_range(), multiplying flushes by
ceil(buffers / 256).

On O_DIRECT files, each 1 MiB chunk blocks until completion before the next
is submitted, serializing large transfers.

[ ... ]

> @@ -757,16 +766,6 @@ iter_file_splice_write(struct pipe_inode_info *pipe,=
 struct file *out,
>  		if (ret <=3D 0)
>  			break;
> =20
> -		if (unlikely(nbufs < pipe->max_usage)) {
> -			kfree(array);
> -			nbufs =3D pipe->max_usage;
> -			array =3D kzalloc_objs(struct bio_vec, nbufs);
> -			if (!array) {
> -				ret =3D -ENOMEM;
> -				break;
> -			}
> -		}
> -

[Severity: Medium]
Can splitting a splice across multiple write_iter() calls regress O_DIRECT
and kernfs/sysctl targets?

When a pipe holds more than PIPE_HOLD_BUFS non-empty buffers, or a default
16-slot pipe is grown via F_SETPIPE_SZ while iter_file_splice_write() waits
in splice_from_pipe_next(), splice_batch_fill() now submits partial batches.

For O_DIRECT block devices (blkdev_dio_invalid()) and iomap filesystems
(iomap_dio_bio_iter()), a split batch whose length is not block-aligned
fails with -EINVAL even when the total splice length is aligned.

For kernfs (kernfs_fop_write_iter()) and /proc/sys
(proc_sys_call_handler()), each write_iter() invokes the write handler
separately, breaking whole-write semantics on split payloads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D59
