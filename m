Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242628;
	b=k2F5V29hxzLAOG1GwEVtcMqoZTsXwyRPxEYMS2JcbbKF+2NTEdzKs8hMaV6gl38vXzEn
	 b63JHwoW/fp59OwSn+MqEqaCyBMpzH4ifmHAZeJWTitJdzGI0ZhBTCPsb8b9rEyfzi+VM
	 txinvwQnBzGsCAX7KFBi7AUcmei38bM6Up2ZkBpqqaANhTNf7EV9yX5HKKRWVRcWoTnFJ
	 1ccpxFvt9e0qNzd4lqMZ0sOpXixtKsgV89gwSsG9gSY4+hkqQg8IpoMZ8J/ngFQcESFQJ
	 7u9PdkWex9m2eYASEjd1XvQEaro6u+M/Ll0AInBzgFwGW97rH3CTrczS/1KoOnkZyhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9UYr+wm7ZvkKVag/cSWRsc0dSnHflLtOETPMpIuzMx0=;
	b=mP8lf7Gi0RixI0E+To610F5hP636NxUP4oNyxyVurKo5x0ZLeQVv5e/+Jd5T/TNLPmqE
	 8VTEkpFqS6FZWO/p6rlwA6yqxUcdjHXHYIfNmHoqMewPOkjEEwHOsVUFvaX1RUH3jp2Iq
	 rRYLbNWcxT6rKhPsCN1FWdcriWvLA261UfURyYm+PPmMwZlxr8tEoACnp2ylE7lZTw5/k
	 O7ZoPT/2bv1W/KiMvAIb4H4mp3UHZy3ZuXLVXY3tmOaKuKIvUfs+mPzOfnCaw7biQMKuR
	 HWSf6H5/IlN6XhR63/eyenLDgu5YXQzzda6sx1Kyny5kTDbHiE9LSLxMoKYvrrDZvAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQ1MooRf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6EA606A31D
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 10:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQ1MooRf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC7E1F00936;
	Mon, 14 Dec 2026 10:03:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242628;
	bh=9UYr+wm7ZvkKVag/cSWRsc0dSnHflLtOETPMpIuzMx0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TQ1MooRf6/6wDqA5wonpEl9PhhrUH8p87ityXNsxOoMO0XmX/B2pEUXHb50OQPTX0
	 ly4n75zIsOlOhzRrsZWZ7ZbF2M5YUJEuj5HJ66RBeUaxsFPz5jGz0ewasYQFCR5WOz
	 JJ7MPzJ/97AGF68GZXpMR9Cuya6VcQfycm3n8NHQJlvTxfrjLxOnj2hgGsq3xHlkHw
	 ogwKTl+1Csu+dqSRd0l/VZ5833TZhqu62HA5Q1xiJasfUiPBGsmY6OpyAe+798rsyv
	 KDwe8w2snBT4ZsdLM9wa46wjp1hu7DdYyH+BpnIWaBjNPVILLYhbIYeMA9cthf+Cug
	 CvLkrNZgklAeQ==
Message-ID: <sashiko-outbox-268258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/5] RDMA/rtrs-srv: zero the chunks when allocating
 them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mar Dominguez" <mar@talkjune.com>, linux-rdma@vger.kernel.org
In-Reply-To: <5wiAYhQI4wcsaq88Uvod6tTkosnaTt7BGnb9@talkjune.com>
References: <zmpgofQkCOtOIrcT7sR8l11xAqG8ktqrwjRI@talkjune.com>
 <5wiAYhQI4wcsaq88Uvod6tTkosnaTt7BGnb9@talkjune.com>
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
Date: Mon, 14 Dec 2026 10:03:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/rtrs-srv: synchronous chunk zeroing blocks CM listener
  and cm.wq
--

commit accd14227dafa6be2b5bf14cc831f0fd02aa3e8f
Author: Mar Dominguez <mar@talkjune.com>

RDMA/rtrs-srv: zero the chunks when allocating them

This commit adds __GFP_ZERO to the alloc_pages() call in
get_or_create_srv() so newly allocated session chunk pages are zeroed
before use.

Link: https://sashiko.dev/#/patchset/20260612-master-v1-1-70cde5c6fdc9@gmai=
l.com

> diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/=
ulp/rtrs/rtrs-srv.c
> index 20c6ba154930d..ba8bbe0d657a2 100644
> --- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
> +++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
> @@ -1493,7 +1493,7 @@ static struct rtrs_srv_sess *get_or_create_srv(stru=
ct rtrs_srv_ctx *ctx,
>  		goto err_free_srv;
> =20
>  	for (i =3D 0; i < srv->queue_depth; i++) {
> -		srv->chunks[i] =3D alloc_pages(GFP_KERNEL,
> +		srv->chunks[i] =3D alloc_pages(GFP_KERNEL | __GFP_ZERO,
>  					     get_order(max_chunk_size));
>  		if (!srv->chunks[i])
>  			goto err_free_chunks;

[Severity: Medium]
Can synchronously zeroing all session chunks here stall the RDMA CM
listener and the ib_cm workqueue during reconnect storms?

get_or_create_srv() runs synchronously from the
RDMA_CM_EVENT_CONNECT_REQUEST callback (cma_ib_req_handler() ->
rtrs_srv_rdma_cm_handler() -> rtrs_rdma_connect()) while
listen_id->handler_mutex is held.

Zeroing 64 MiB by default (up to 256 MiB under check_module_params())
serializes incoming connections on that device and port space, and
head-of-line blocks other IB CM events on the per-CPU max_active=3D1
cm.wq worker until the loop finishes.

On CONFIG_PREEMPT_NONE kernels, this loop also has no cond_resched(),
so zeroing chunks from the page allocator fast path runs
non-preemptibly on that worker CPU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/zmpgofQkCOtOIrcT7sR=
8l11xAqG8ktqrwjRI@talkjune.com?part=3D3
