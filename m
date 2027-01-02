Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867506;
	b=MgrUXJyWTfZKJiiyB7qMKOT8CZIKcDLx61VJibIOvs4DoRIc6lURKKT7Q+5lkFCjTzJV
	 G12Wd5v7JAH70zslGUbb8Kj/CJticGo/3D1MQiYqRw+MsXIj4vPTpuhG1C+LV2kwrifit
	 3NIWp5FtWj+cBHaVrUIrf+jcZ2Sk1C9gmltB0YiMmyayRJmMSbPuw8FzeF5qEUmnYaQSZ
	 AE8rxOj8py/At6yYG7RnIpgSTDKf6Di7jofgRjh6DKunyOMs2io13w19VpFTCiHiK9pk5
	 orfp5vviKD3iil1zjgP9JgejODU0jThCct6HBPy23LTpTHBUEgemBbqPp68qDBIpoKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uwz9qIcU3fGU0zZ/B1CAG2gWzAfMABtWFD3HnEm7qQE=;
	b=IeGfoWlX6Nvxsj2IllvY4Bn/+JlgK3OlkhBVxZOTNwJ9CQz5a4Sw182Ou+6JBww61ssv
	 t7MkCtJcy551olLVch8eUIIqkJY809aWGOHVUGx3bEELcLhGtOZgeXZmfKMF0lPsoQtYY
	 FNNad+1sVyvhA5TDhArgffN9e4T9BPWVqnDf44fh63KnUYuI+7/WSHm59f91IS7AJus3g
	 wrjgbEGrGki5uH13+UEIEv+IIdMFHtZd1PQJiMBp8TpQLEsluE7ojNIyqkHfSpT3SemKr
	 DDUST5DJ9rljeQZJhivQAtFtHszJHr8htRbUyp7i3ukhH38an8OpSJXO1A3vbwOnWKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQflxJk4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1D7606A31F
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 05:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQflxJk4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE4C61F000D0;
	Sat,  2 Jan 2027 05:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798867506;
	bh=uwz9qIcU3fGU0zZ/B1CAG2gWzAfMABtWFD3HnEm7qQE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AQflxJk4SoduwlXW3weBLFlMljO7mmOc+0TFCHar6PrsmYOvzIWKng0cjF+8ER/tk
	 Qt6zJN23YjC54HtMYvIFGILTgHAGQ4rSdp3x2ymF5y+MMMt6IThyfpG9+B0QwRE1Mh
	 QfZUGEIivyRsqPva36rbtIiJ3buIEN+xkHs7VcC3iU/Lk+kanWV7VBuSTxmttKTPwz
	 pCdi4R/tkJqKsqX2t+p1rDA+5MAkZW3C1k/w4NMcyvYSrVyFKlBnDqS9F6D+IPerPN
	 3wVwRUUX+DbpdC+OXn8NoWrVZdGogGfxnTUBpmzGdM8JV+Yym4Ro+6FdEhWfgIvqvv
	 S4a+qS1h1tErw==
Message-ID: <sashiko-outbox-295196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] RDMA/siw: use smp_store_release() when freeing RQE
 in siw_rqe_get()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Wang" <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <179886691778.2755348.1372299972330616768@otcaix.iscas.ac.cn>
References: <179881814711.715276.487582801297542677@otcaix.iscas.ac.cn>
 <sashiko-outbox-294838@kernel.org>
 <179886691778.2755348.1372299972330616768@otcaix.iscas.ac.cn>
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
Date: Sat, 02 Jan 2027 05:25:05 +0000

> In siw_rqe_get(), after copying rqe->id, rqe->num_sge, and rqe->sge[]
> from the non-SRQ receive queue ring, the slot is returned to the
> producer with smp_store_mb(rqe->flags, 0). Architectures using generic
> __smp_store_mb() (including ARM64 and RISC-V) expand that to
> WRITE_ONCE(var, value); smp_mb();, placing the barrier after the store
> instead of before it.
>=20
> smp_load_acquire(&rqe->flags) at entry does not stop the plain loads of
> rqe->id, rqe->num_sge, and rqe->sge[] from reordering past rqe->flags =3D
> 0. A concurrent siw_post_receive() on another CPU can observe rqe->flags
> =3D=3D 0 and overwrite the slot while siw_rqe_get() is still reading it,
> yielding torn SGE entries or a wrong wr_id.
>=20
> Replace smp_store_mb(rqe->flags, 0) with smp_store_release(&rqe->flags,
> 0) in siw_rqe_get() (nothing on the non-SRQ return path needs a
> post-store full barrier), and pair it with smp_load_acquire(&rqe->flags)
> and smp_store_release(&rqe->flags, SIW_WQE_VALID) in siw_post_receive().
> Also update the pairing comment in siw_rqe_get() to reference
> smp_store_release().
>=20
> Fixes: 8b6a361b8c48 ("rdma/siw: receive path")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179886691778.275534=
8.1372299972330616768@otcaix.iscas.ac.cn?part=3D1
