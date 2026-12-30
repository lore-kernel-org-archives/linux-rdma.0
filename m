Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602949;
	b=JXmCvsf6b7yNOYEMjKYzQHUp1NLmj8C8I+q16wLoQp1NaxITFks/rgRcR/u4Q9ssRadF
	 P/zx1ys/NlzWTalyVP28++GQvzEyazlquTcsvHXYSQ0V6pLg8LQXIm84OSAJvFJk2C8RU
	 9yNBWxWmOyCTeYvHiJvuOlaOiYn5kM0Vown/tGOTJnZdWqWqjjHGO+kqCW1ufwoWlnoO1
	 RYyVjTnhICGXaEKYoH6GLVparVfRXFJi+9Ug0ZrLrgcbBWWO4RgMeXcoCO0/bG0pCfcRN
	 guW6wd3zM2ZLdsQPaxakVCSaAG4D3vCXH9i6fMGdRGsc6RuGHEVror2+HH/T7WiQgKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602949;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=80zLZFjuasAjAq26MoJIZbTE6rg8mpicxfTL2WUZf9k=;
	b=T8BAzHMJwBep+ylyMGfsylAOI310RR4J11IF4lE0IOdww69TtksJWpROzcCbg+emtJvY
	 ajNkMu+l2dIW37PsL2S+N8X90Gs24LkF1wGnx09SIzkraIahXEFNfO9NUYcDkjuxMJnXx
	 uJ5U3pYS3bQDI/j6ZKSMc8iphuneUM7Lpn0am7ti1p2nU/NokCnMEXbQzxQ26Xk/TvICm
	 +mP0pROV6bKMWUTDvVQ8E+mB9zoWR0vzvftbfMe7xRrVEAR5hC9Jw34FTZ0dcf0DTRa5U
	 aUJHj1/sXynsXcimvumXpa0nNjs/CTJUlhnrchWLzz6JoL88r0gWi6dUS7wPxRvrctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnSFK0yE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FF5606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 03:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnSFK0yE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDC461F000D9;
	Wed, 30 Dec 2026 03:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798602948;
	bh=80zLZFjuasAjAq26MoJIZbTE6rg8mpicxfTL2WUZf9k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YnSFK0yEIPFvl7G5Xn4g+PYQZWzqzpYClvVC8BdSM50MwwFmfoAXxV9uxDg5w80jC
	 u9kQ6ob58i9/Oi4CUFRAKoAl2OXNyh/uz998W7qwzidWCKLFNaqrLOxMd8SPWL+KR8
	 nsVjm0MRuhVaQMkUIWS17LLY5BbCzcNf1aJdfOZuP9bYa1w9bT1WWI1MGcnqPKLA6E
	 Fj1/9wcKPHE0evxv5VprjNVeDkM+R8jSV/PJ0168KPMdLV5b1xwiTnuWzcvLYMVB8J
	 mJbOWFlVwGb0ZZg/FpZtUmkeknA5QCG6F/ODzQE176svZFBTBSzMzjECq7TxgMw+69
	 2fv6+QVrSnWbg==
Message-ID: <sashiko-outbox-292283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/ucma: Wake destination channel after ID
 migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261230034752.8811-1-evanfengff@gmail.com>
References: <20261230034752.8811-1-evanfengff@gmail.com>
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
Date: Wed, 30 Dec 2026 03:55:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/ucma: unconditional wakeup on idle migration in
  ucma_migrate_id()
--

commit 2ef81d9f0c0abcde283d5b95d987fdff85dd01dd
Author: Yifan Feng <yifan.feng@bytedance.com>

RDMA/ucma: Wake destination channel after ID migration

This commit calls wake_up_interruptible() on new_file->poll_wait in
ucma_migrate_id() after splicing pending events onto the destination
channel.

> diff --git a/drivers/infiniband/core/ucma.c b/drivers/infiniband/core/ucm=
a.c
> index c5ce094f91c45..2814472530c1f 100644
> --- a/drivers/infiniband/core/ucma.c
> +++ b/drivers/infiniband/core/ucma.c
> @@ -1740,6 +1740,7 @@ static ssize_t ucma_migrate_id(struct ucma_file *ne=
w_file,
>  	list_add_tail(&ctx->list, &new_file->ctx_list);
>  	list_splice_tail(&event_list, &new_file->event_list);
>  	mutex_unlock(&new_file->mut);
> +	wake_up_interruptible(&new_file->poll_wait);

[Severity: Medium]
Should this wake_up_interruptible() be gated on whether any events were
actually moved?

In the common server accept flow, migrating a newly accepted rdma_cm_id
from a listen channel to a worker channel leaves event_list empty, because
the connect request event belongs to the listening context.

Calling wake_up_interruptible() unconditionally acquires poll_wait.lock and
passes a NULL key, so ep_poll_callback() takes ep->lock and wakes
epoll_wait() threads only for them to find event_list empty and go back to
sleep.

Checking !list_empty(&event_list) before list_splice_tail() and waking
new_file->poll_wait only when events were spliced avoids these spurious
wakeups and lock contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230034752.8811=
-1-evanfengff@gmail.com?part=3D1
