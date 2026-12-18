Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622624;
	b=FNO1oSLXkFDffDsiCjGccygh7cEddUTS4yjdOowscKc5wbCvt88G5AZstwlx7XObfldY
	 PfHex87Tfx+nBKGMHgUkx99TPkaIorOdr3Jfe/nJPBXFq6Zo/GQjSFL4kgD0ybOFcHAO9
	 gxyXpF++mRpYMemKVBzzfTGf+jgHGILlmQ4XbFu+ioy95QYIRLIn+3FXTxIARG00OENYi
	 JF6zHeVg7SEt/6pKQ+EhLKafhfmAzseO6JD8AuVLuZmuXU3fKjaYIFe0KfvnQeX0U4h45
	 EOD4zKpBYjTb5ZVLxQmwogstFHHPmy/JlSlkSrozNwh1nEb9TXoZKaOJK7ce1ApF9Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622624;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6878yhs/Zd9hp/1S+cmqrkW2aPBj1XQJkbWM2xlk3sU=;
	b=xmFuNb1zieXivbETth5p+pVMD7Aec69HWlF133i10XdNm+Q14pWvtAVH62xyh6ep+Th+
	 MW16jjspcYOAO0XrUC0ZF5g2bC0sIsQar6szLl5t6bGGlKR79ggKpbePYDE2Xf0KGrhxc
	 VxenXA53Y1BS0RRLsL0gB4MfwDpiU5DIykiaWEIDJ15/3MbXo10Wo4phb+VYj/wmUwTbk
	 qgsyWgiBX5CNdquIFe1lcskbkOfAYkyCWgM6NGcCGkKmhbsuf1+VRr5Tw0e5tehDiEbSa
	 w0sIrKDwF8iJngVIWx/PxMyFqoxhDqwC6Q7DGqbDbADqUFjBkvEeRY0n7z/ZLRYocVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3WFjUke;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CB6606A32D;
	Fri, 18 Dec 2026 19:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3WFjUke
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2CDC1F000D9;
	Fri, 18 Dec 2026 19:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622623;
	bh=6878yhs/Zd9hp/1S+cmqrkW2aPBj1XQJkbWM2xlk3sU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y3WFjUke60HpPrPj5hQqQxiU7JIutsgr5z9oqy4RehaSBBOfddah0jwPQgaZLUqhX
	 JxjIEJG87MU/sYXEe9QIfS82MQVLopaWH+eTs7sqtBdY9T+125fa1+Ae8ZSUn3nX9F
	 mNkCUvEFOo3fV7nPrcLVKgMjPh5BAFCMBsQNYguigdMP76W/bDByMbDmxc3NYtxVXk
	 94pFnp0qIyKtOHQIgkbFioN0cf6B2abJvebDqLfUE4eTCsxV/+aIrldW5JUjV9hz8u
	 pS+UkqWfQ6ynULHTXOjfMk+NF0KKdpdytccRpI4PcQOvj1RXgA38ybA5r5RJ7aaXK1
	 Xx566HNtCdQWw==
Message-ID: <sashiko-outbox-278536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 08/83] pipe: add pipe_is_{empty,full}_lockless()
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-8-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-8-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:37:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pipe: pipe_readable() and pipe_writable() duplicate new lockless
  helpers
--

commit 5514917e790634511e6b96bb9aa4c418f4cc26b6
Author: Christian Brauner <brauner@kernel.org>

pipe: add pipe_is_{empty,full}_lockless()

This commit adds pipe_is_empty_lockless() and pipe_is_full_lockless() to
atomically read pipe head and tail without holding the pipe lock, and
uses them in ipipe_prep() and opipe_prep().

> diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
> index 95f6236c5c5b9..e56d8f264c15d 100644
> --- a/include/linux/pipe_fs_i.h
> +++ b/include/linux/pipe_fs_i.h
> @@ -213,6 +213,32 @@ static inline bool pipe_is_empty(const struct pipe_i=
node_info *pipe)
>  	return pipe_empty(pipe->head, pipe->tail);
>  }
> =20
> +/**
> + * pipe_is_empty_lockless - Check if the pipe is empty without the pipe =
lock
> + * @pipe: the pipe
> + *
> + * Head and tail are read in one go. The answer may be stale.
> + */
> +static inline bool pipe_is_empty_lockless(const struct pipe_inode_info *=
pipe)
> +{
> +	union pipe_index idx =3D { .head_tail =3D READ_ONCE(pipe->head_tail) };
> +
> +	return pipe_empty(idx.head, idx.tail);
> +}
> +
> +/**
> + * pipe_is_full_lockless - Check if the pipe is full without the pipe lo=
ck
> + * @pipe: the pipe
> + *
> + * See pipe_is_empty_lockless().
> + */
> +static inline bool pipe_is_full_lockless(const struct pipe_inode_info *p=
ipe)
> +{
> +	union pipe_index idx =3D { .head_tail =3D READ_ONCE(pipe->head_tail) };
> +
> +	return pipe_full(idx.head, idx.tail, READ_ONCE(pipe->max_usage));
> +}

[Severity: Low]
Can pipe_readable() and pipe_writable() in fs/pipe.c be converted to use
pipe_is_empty_lockless() and pipe_is_full_lockless()?

Both currently open-code the same READ_ONCE(pipe->head_tail) and
pipe_empty()/pipe_full() checks.  A later patch in this series, commit
"pipe: let a splice reserve slots in a pipe", converts pipe_writable() to
pipe_is_full_lockless(), while pipe_readable() remains open-coded even
though it can call !pipe_is_empty_lockless(pipe) ||
!READ_ONCE(pipe->writers) directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D8
