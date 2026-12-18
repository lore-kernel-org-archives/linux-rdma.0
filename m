Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623833;
	b=yN7nkMt4be3qa/Dp27Q8Fkfa0PjacyMKn2MUazE5gQcBevO0I8cgLIDueKvZRJpy/ldP
	 9oMwg22tyttJowtRMmrWLI+bbnpUdzuTA6GxSsIWt5TsY2RJaZDcQ6Ur5XYFc0TzS1tGi
	 FGitEQm66IpO/oA1ARQey6EuN+3BgBlYDnv15c0I704C4lTdWbAuASs2NOu8JF2rk0zC7
	 4Ct9lBFsI111tqD0DvIAZFgj3VzFd30gulW4YZtWQgVUUIuIktaOFS9g9yMIzRFn7bEv6
	 pWKdU+842DWx6cFbS4BUz04MVZiIrN0LIiG9Ot0QZ8D4RQCvt9SP1hcjUOB3Wqux1SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623833;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gXp3uixcPlwzeIKnj1wfe0qaU249B5ovSpaleWtuIqE=;
	b=ufqa9AB1uEn/EZIw3+LU5Oj6nmhSiYErzcyaa5JEvLRasiAnSazCueuFrJSOM/CePy3/
	 u5s7O8bFvpqknYe++xnsdguZbuB5iqcoC4vIsAKbP993Yu4igstaVY9r+jbGC5N4GOy1a
	 +mn/xMfrLbYG1psm/nY7g8jfHHEhpJUhlLsOd+AXmtUk/5mqRtcvMPuZVqvllAQAJzf0s
	 uoYJnC7clrn5IUom/czpM73C2wWqZF6n6vSfWSMdHIpa28F0W51Cx/lyY9WYhcgDPGOZj
	 X4rLf/b8wMszGrJp1lHgrBgz+YL3WFASbtkjgjI9Ca899kTYrSZrCcgv05nH2WmoyfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJslmpLW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370E2606A333;
	Fri, 18 Dec 2026 19:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJslmpLW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DE361F000D9;
	Fri, 18 Dec 2026 19:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623833;
	bh=gXp3uixcPlwzeIKnj1wfe0qaU249B5ovSpaleWtuIqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DJslmpLWvZhS5xJCuN92/qV8Ng6X4CKngHEpIN/g4sf1hQNEVZ3y33BQv10B63bZh
	 K6oGy6T3qV266C8syII2PrQ+tkB7Heq0EzJbphQ7UyBBRPi0QTuA2laPLN4GldE9iO
	 JPscXQD3GemKRuagVJRmuClCRVBbsMNAo6yhJdNJk7WHmxAYE0+J1oQh5ip+Q+fK84
	 hkbPn/IKA6Hzf1milfUn9KAcSOvVMCt4uY7T0cCpvuxh2GjVSBb5BSXrU7STPE+hSj
	 nxQNd7plEbCDzwXftfqvOlfPlTy6h73KUD7VSKfGxg3pLdzKF1IKaGE1IIveC38UgM
	 hUkwd26n1N1hg==
Message-ID: <sashiko-outbox-278598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 63/83] pipe: don't allow ->release() to sleep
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-63-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-63-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:57:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pipe: non_block_start() in __pipe_buf_release_nosleep()
  breaks PREEMPT_RT
--

commit 9f6173d179e058f57d224ae7c51baf09bbca4f00
Author: Christian Brauner <brauner@kernel.org>

pipe: don't allow ->release() to sleep

This commit documents that pipe_buf_operations->release() must not sleep
and wraps its invocation in non_block_start()/non_block_end() when
CONFIG_DEBUG_ATOMIC_SLEEP is enabled.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index e91b27c1dc2b1..e5758b750c61b 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -329,6 +329,19 @@ void generic_pipe_buf_release(struct pipe_inode_info=
 *pipe,
>  }
>  EXPORT_SYMBOL(generic_pipe_buf_release);
> =20
> +#ifdef CONFIG_DEBUG_ATOMIC_SLEEP
> +/* What pipe_buf_release() calls to check that ->release() doesn't sleep=
. */
> +void __pipe_buf_release_nosleep(struct pipe_inode_info *pipe,
> +				struct pipe_buffer *buf,
> +				const struct pipe_buf_operations *ops)
> +{
> +	non_block_start();
> +	ops->release(pipe, buf);
> +	non_block_end();
> +}
> +EXPORT_SYMBOL_GPL(__pipe_buf_release_nosleep);
> +#endif

[Severity: Medium]
Does calling non_block_start() around ops->release() break CONFIG_PREEMPT_RT
kernels with CONFIG_DEBUG_ATOMIC_SLEEP enabled?

On CONFIG_PREEMPT_RT, regular spinlock_t acquisitions call
rtlock_might_resched() -> __might_resched(), which rejects a non-zero
current->non_block_count even for RTLOCK_RESCHED_OFFSETS.

Routine ->release() paths take spinlock_t locks when freeing pages, such as
anon_pipe_buf_release() -> put_page() -> __folio_put() ->
free_frozen_pages() -> free_pcppages_bulk() acquiring zone->lock.

Every such release logs "BUG: sleeping function called from invalid context"
and taints the kernel even when uncontended, and logs "BUG: scheduling in a
non-blocking section" if contended.  Skipping the non_block_start() check on
CONFIG_PREEMPT_RT would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D63
