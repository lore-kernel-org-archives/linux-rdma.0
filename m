Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685350;
	b=wGsr/sk9Swh+wNfharxbejjbM/Nw0bargs4kmWMwQbbRpzf9z3wx3c4D6f1MhBtyXyyc
	 xHBCevY+GgWVss6J7GlZMoiU32u56nAdWZNh76QHt2XJHpMrURDQB7h3NBHkHRnQPyeE9
	 WOD0cYAWuo0YyygBNRkyYkEjA1vF56X+oDI/tGb+1yt71XGXjFKvip6SsVsw4WlX+AaJj
	 0z/uhmPRCwz2aq40E4LCfd+Nt4F4kEv5jF7EOrNGL8xBKto9C/g2YgzAg14R/KJ6S6Xyd
	 Z3MDcOSN3w8k0XYoL8YV6JTxFlfGyrQZuWnp80nSIBnf6xTmN7zDZq4OnW7kKzi8JTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=Ws9djrK/viHqHk2TSqT1NvKKDKyNapXI4YLlwbwEclk=;
	b=vd/8yvXghR9n1OwcIZCHpyuqXQSdnIe/GDSl+B26CuRMOEnLaceyl+cp5UGt2eL4+wSS
	 OGFwZYXIk93y22RUixJl6NIKQc0PcCx9UWvYlq6/CPvzsYfivQauA5nbJTB1Yrsrqj/fm
	 tXHU3ch1HNWpE57fvde/co7+99xGA/e3uvI/PsamcVgXBNBZKwo71SXSpAM2t8ktmGBu2
	 Rfx4TR7QCtHuS+ZWtqtfgbIkOkLnWbpI8k8Ypt/JbmYGxOZ2BvN/YlwsQA96p8qQ8v6Qt
	 qnpou+Xtn+W3vnwrZFzsdsFQVDL0vE+LC/mAvYcqsO5FnEzeW1KvujJ5MUQbyY+Ad6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmLI35kT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3937606A32F;
	Sat, 19 Dec 2026 13:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmLI35kT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F30B1F000D9;
	Sat, 19 Dec 2026 13:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685350;
	bh=Ws9djrK/viHqHk2TSqT1NvKKDKyNapXI4YLlwbwEclk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GmLI35kThv3ydjX8kPZ56GSkHZU+we1bSyda/CebEBKUVzG9yTYWqMsqvO3R3YJUR
	 Dq6fRNwgZFBVOX+mzeu+2QZwTTsDTqT2BIB3fRc9lxh4O46qYUs2OMjjtAhNgPxbMF
	 WbvFPmCJtB8A5NFpBXI4I9pukEvmiuI3gsZKdaWO0ReD2zsF8Kqr0i6mPFA0RGdEbS
	 I9VOBvCw5weOdbGc6EZwIWYCWb6lgdwuERRXbB60+v0+jEMLaCcqN+SvX6f9sfXZjx
	 AoDa89M9VopYsltzqfYtRRIaLNFbnSrfY8c05Kg8uSnWvmKfdNLW9gkGGAALKKcLXO
	 ynfQ87ID6FDDg==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Linus Torvalds" <torvalds@linux-foundation.org>,
	"Jeff Layton" <jlayton@kernel.org>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	"David Hildenbrand" <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	"Jan Kara" <jack@suse.cz>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	"Jens Axboe" <axboe@kernel.dk>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 28/83] pipe: let a splice reserve slots in a pipe
Date: Sat, 19 Dec 2026 14:02:21 +0100
Message-ID: <20261219-information-zeitumstellung-armer-3f1b000b26c3@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278569@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-28-363587629cf2@kernel.org> <sashiko-outbox-278569@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1110; i=brauner@kernel.org; h=from:subject:message-id; bh=Ws9djrK/viHqHk2TSqT1NvKKDKyNapXI4YLlwbwEclk=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoBdwXWsRoh+aqrq6Ldz7fh//8TbB7DECi/aP RVzRlEcKOmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAXQAKCRCOsFbVPuyx LXSjD/9Akl2iwJhHErgvFtrlCi96p9GcuO7ilUilpxI26hYMbivhmtcgNQhwx37dvLOviQMHwO3 6F1eca9zX6esbtczGmpxfKsa5YPyNNpkaSgmEQNXGe3HeV/qrABLIwC8GGEKdZQ6ZXKI9FBkc3O aPf91DI5hPd3MhNBrHviBZGDHWF4txGV6ScMc+w/55kAZOTRKteK4rTX47QleL8PG4Vp2AyJJ1Z UkhQDxHlEGWX4ucVBdQkC8r/xcCBFQ8rXWgGnBoU4gxI6ATkItvaGySiAvg42bafUcjGoMbtIpH 6ERPRNwlUOQ7ID8GVBGxAJVwZN5UxiNS8mnjZ+km4QCWPnKKZAHsX/3H9/RNBoM6Hj/EJC21csJ wOt7RHrZuNCcYDSJx8W5RH7UjMX0ZnpMu6EerVJ1g4n3Iqz/Mb3giKeCFifoTWNjqrwQFaRaPhe 59u/SfWp04zE+VuwwSwe76ZzgzDquaQff7W0lR6OMKx2ECMU5OJdWhAJdkJzlIP9bvEeqrBfAjP 3LkE+WJ3eUTmMWKYR5+I3pPhMpam+UlQqZ4/4H1m1wXBLBcvtqYBcq9ZKJ5keimfffKoZVkD4+w p5kNtUIzNkRftO+V/YKJhXTueowZ8d/HNGUuFwe+9F0A9VeTBXGH7OTaJLputlzwQdtuA1oyLyF 38cEnKFyg7
 6ZXtg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:45:34PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can wake_up_all(&pipe->wr_wait) cause a thundering herd of blocked writers?

That only happens while an F_SETPIPE_SZ waits for a reservation to end.
Not worth optimizing.

> [Severity: Medium]
> Can sharing the single PIPE_RESERVE_WAITERS bit as the wait condition lose
> a wakeup and hang a shrinking F_SETPIPE_SZ caller?

This is correct. Will fix.

> Also, if a reader drains buffers or a writer adds them while a single
> shrink waiter sleeps here, neither anon_pipe_read() nor anon_pipe_write()
> clears PIPE_RESERVE_WAITERS, so the waiter stays blocked until the
> reservation ends even when its target now fits or should immediately return
> -EBUSY.

Intentional. It waits for the reservation to end and then checks again.

> [Severity: Low]
> Can pipe_resize_ring() transiently publish an unadjusted pipe->max_usage
> and race with lockless readers?

The first store is only ever larger than the second one. So a lockless
reader can only see space a bit too early which is harmless.
