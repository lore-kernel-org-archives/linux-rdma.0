Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622914;
	b=LGcHVwCoJazHbuNPWXRfrxYADerwQFm9N6ZRwhzw0Va3CFTboGA/9+Vh5prOXSK2Nj2m
	 o6ITsnJDVjBbTeLderfZUauurXeI+e8AMjpyM+4t3HXJzFpTyJair+Mk+WFLooB7bRMd1
	 RqOeozxq/FVAjeSoYC14Xhw/JlnITIPYD0zaUbkggV8F2YETEOcyRUmkFv4HQMWNIQQFd
	 SaGtbHYUj9zV3g1TKxxYIRKrFZqq6eDLBiCyPAYQiJzhMuYky+6wuEkt0U2pnMgisaBLr
	 i1rRxZOii9tYP3V5lJ5iEYfKlYzDQddcDcZiBIbxzwks2fVatecUQ8/TRUz/bLx+LGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622914;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+NRhqZQI/iR7w6C89gGO4We/e+uf50L931hIiz3V8i8=;
	b=fvCDxYF7794ffGmmgFphTgmUXdlSdU4NrDQPJscjctIGgOv7mO0fDi10/4FAFzNsr+kY
	 +uBHNm/S+3GnS7byqpfE2R5+33zFSmk1Uws1trekAXbm4JyvUCUMRW7VNf5Zs3aZ/BRj3
	 oknXA0eJDhYWhFE/9H0fyNAnBYaKFlQ1FhhIhe2R+UklC+6fcpSfmt/ZJtzsNluAMNT+b
	 cwaI3Ad+lkUoPyFIXA8PPtEwIOTtXJwNsJZSZGo5uubPbPjIaO5foqi/8WPc593AzpjGY
	 RasXe2XwWWJBog1wmHKG1r5FSVz8IcZZ+SmiYguMQ1m0rdaLpPIDvTxZM/ijE0yO7VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfwOKkCH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A564606A32D;
	Fri, 18 Dec 2026 19:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfwOKkCH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44AE41F000D9;
	Fri, 18 Dec 2026 19:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622914;
	bh=+NRhqZQI/iR7w6C89gGO4We/e+uf50L931hIiz3V8i8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dfwOKkCH2RZ8Qqac8Mh/i6foeLU+djC9jO16PtsNVXB+vJCy0uXfr0ObybbqCjFhF
	 4221mTjLWKZsWZF2hrj558+apT+w+ZDXYA9KBZ65QFW87nYT+pfm3ECITaC79XpDn/
	 A91Q0yagUH/+7o30ZzshE7WoF4q6KOOiOcPzd5kQA0TGsJejYSZtcwNgdjs8TVISYg
	 PZ5zbDlXlwyvLE/XKSSdUdtAJ0AbVe1Zcc+AN1T7OOXdkgiQCC1v3CTKB4fb7dYDuX
	 v83loHPQ2g3voeH9BSgp9mCQK800V7Yutq0f6ipYFQ3mg523P7jRDYTlAMxwwX9t2f
	 0fFs2PITHnhyA==
Message-ID: <sashiko-outbox-278554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 09/83] virtio_console: don't wait for the host with
 the pipe locked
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-9-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-9-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:41:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] virtio_console: hot-unplug NULL deref/UAF in
  port_fops_splice_write()
- [Medium] virtio_console: spurious EOF return in
  port_fops_splice_write()
- [Low] virtio_console: Fixes tag cites eb5e89fc70bb instead of
  2b4fbf029dff
- [Low] virtio_console: lockless empty check races with
  pipe_resize_ring()
--

commit af98b31ce394bea1e01775f0e30539a3b57c432e
Author: Christian Brauner <brauner@kernel.org>

> virtio_console: don't wait for the host with the pipe locked
>
> port_fops_splice_write() takes the pipe lock and then waits for the port
> to become writable. If the host doesn't read from the port that takes
> forever and so does everything else that wants the pipe. Reads, writes,
> opens of a fifo and even close() all sleep on the pipe lock and none of
> them can be killed.
>
> Wait for the port first and only then take the pipe lock. The pipe may
> have been emptied in the meantime so check again. Other writers could
> always fill the port between the wait and the write so nothing changes
> there.
>
> Fixes: eb5e89fc70bb ("virtio/console: Add splice_write support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

[Severity: Low]
Commit eb5e89fc70bb ("virtio/console: Add splice_write support") had
neither wait_port_writable() nor pipe_lock(pipe).  The lock-held wait was
introduced later, so should this be:

  Fixes: 2b4fbf029dff ("virtio/console: Add pipe_lock/unlock for splice_wri=
te")

> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index 69046ae583ba0..36588f8cefd89 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c
> @@ -944,13 +944,21 @@ static ssize_t port_fops_splice_write(struct pipe_i=
node_info *pipe,
>  	if (is_rproc_serial(port->out_vq->vdev))
>  		return -EINVAL;
> =20
> -	pipe_lock(pipe);
> -	ret =3D 0;
> -	if (pipe_is_empty(pipe))
> -		goto error_out;
> +	/* This is speculative and checked again with the pipe locked. */
> +	if (pipe_is_empty_lockless(pipe))
> +		return 0;

[Severity: Low]
Can pipe_is_empty_lockless() race with pipe_resize_ring() and return a
spurious 0 on a non-empty pipe?

pipe_resize_ring() updates pipe->tail and pipe->head with two separate
plain stores.  Because this path returns 0 directly instead of taking
pipe_lock(pipe) to confirm (as ipipe_prep() does), a concurrent resize via
fcntl(F_SETPIPE_SZ) can expose head =3D=3D tail while data is still buffere=
d:

CPU0                              CPU1
pipe_resize_ring()
  pipe->tail =3D 0
                                  port_fops_splice_write()
                                    pipe_is_empty_lockless(pipe)
                                      reads head =3D=3D tail =3D=3D 0
                                    return 0  <-- spurious EOF
  pipe->head =3D n

Later commit "pipe: keep head and tail when the ring is resized" removes
these stores from pipe_resize_ring(), but standalone stable backports of
this patch would still be exposed.

> =20
> +	/*
> +	 * The host may never make space. Don't wait for it with the pipe
> +	 * locked.
> +	 */
>  	ret =3D wait_port_writable(port, filp->f_flags & O_NONBLOCK);
>  	if (ret < 0)
> +		return ret;
> +
> +	pipe_lock(pipe);
> +	ret =3D 0;
> +	if (pipe_is_empty(pipe))
>  		goto error_out;

[Severity: Medium]
Can port_fops_splice_write() now return a spurious 0 (EOF) while pipe
writers are still open?

Because wait_port_writable() now runs without pipe_lock(pipe), another
reader can drain a non-empty pipe while port_fops_splice_write() waits.
Once the port becomes writable, pipe_is_empty(pipe) succeeds and returns 0
instead of checking pipe->writers, returning -EAGAIN for SPLICE_F_NONBLOCK,
or waiting for data like splice_from_pipe_next() does, causing userspace
splice loops to stop early.

Similarly, pipe_is_empty_lockless() above returns 0 immediately during a
concurrent pipe_write() without locking the pipe or checking pipe->writers,
which also contradicts the comment claiming it is checked again with the
pipe locked.

> =20
>  	occupancy =3D pipe_buf_usage(pipe);

[Severity: High]
Can a port hot-unplug while blocked on pipe_lock(pipe) cause a NULL
pointer dereference or use-after-free in alloc_buf()?

Previously pipe_lock(pipe) ran before wait_port_writable(), so an unplug
while waiting on the lock was caught by wait_port_writable() returning
-ENODEV.  With pipe_lock(pipe) moved after wait_port_writable(),
port->guest_connected and port->portdev are not re-checked before
dereferencing port->portdev->vdev in alloc_buf():

CPU0                              CPU1
port_fops_splice_write()
  wait_port_writable() -> 0
  pipe_lock(pipe)  [blocks]
                                  virtcons_remove()
                                    unplug_port()
                                      port->guest_connected =3D false
                                      port->portdev =3D NULL
                                    kfree(portdev)
  [acquires pipe_lock]
  alloc_buf(port->portdev->vdev,
            ...)  <-- NULL deref / use-after-free

Even though alloc_buf() ignores vdev when pages > 0, evaluating
port->portdev->vdev crashes or reads freed memory.  Without re-checking
port->guest_connected after pipe_lock(pipe), __splice_from_pipe() would
also drain the pipe before __send_to_port() sees !portdev, discards the
data, and returns 0 instead of -ENODEV.

Later commit "virtio_console: allocate before the pipe is locked in
splice_write" moves alloc_buf() ahead of pipe_lock(pipe) and commit
"pipe: turn the pipe lock into a spinlock" changes pipe_lock(), but
standalone stable backports keep the blocking window and the unsynchronized
port->portdev->vdev dereference remains.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D9
