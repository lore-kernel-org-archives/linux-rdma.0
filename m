Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892594;
	b=kbvf5VU30ox1vogY78g8Jf64BevkpbX7aeh0XsD8u9eHgWmKIJ0k8wpvye5XqI6BlTde
	 g4YApKpI5HeFe0lF6DELx2lksOWWJ3iKPtEWRw4+rucaf3aMkLS6nC8Vdfir2GcXW5cCA
	 gWuC26xHJsvKhFxr1zWi/o/K3+z4nNSUdOL/VJ0giDVfH84Ysju23nhny8MsUrmzhQIeY
	 qfH1NxbfrgpHikHTiHUvl6hNFNeOFrO0RpVjNlAXaNvn07g8yWvGWyUWuPKhXwQCkrgDm
	 iTP58i9zlDVn+05JC23xhjlehi3Lunctg7TL8Aq1eiKduhNQ4gc7qGQohhBKHzsICLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DU+jlUpmyEGsaRG+rG50Gc1tevd9YHTKJoJiB1pnw+E=;
	b=2AOhyPisUk1zzQfGUNF1XtFwdxTuz5zpzTA1PqxLcLABxYfamJ7ATHTkVQLUPpqkw22i
	 btwcJpVlm34uCMK8Oee5IPG/htr1hIFC0gpniSG6fXEE8OxZNc12vx+3WKUXxM4yariyR
	 hS9/oEwbzwInIcKruPcfj8jmem7RAcPYh7sySi5mZEj/32bdxk0J9gIrqi7TzuNj4UDa6
	 QBVq3zimHpLtVo0DeoTdAjUC/HVeHqBCa8MdXGxpeqYfVJOLDfpOknksjt1K0sId1eGMr
	 N1PR9itBn6yJeLfwY7FuWiNa4DckNRSlA/NERBYEfadXYq6jGbmkkrsQJ9QxZlMP0xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgRqeHyw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F75606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 08:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgRqeHyw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0C7F1F0092B;
	Thu, 10 Dec 2026 08:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892593;
	bh=DU+jlUpmyEGsaRG+rG50Gc1tevd9YHTKJoJiB1pnw+E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LgRqeHywa7QXDeqmGuu/tGLqnoO14d4xMko9lSmXWgaC7b0QmEHZ+YCMu6OJg5tgZ
	 3jOkLXl6OKphBZMrj7Y/OzfzpxxUALn4GyvFtj0gQxflj0kJdzAe+wiUc8yRJmNxpf
	 4EMse2xeM8e6kcufCnbZI0ufYK0LbqjqtmeH2PcCyHHdsjOMPoEtEG8pTEGYQRohhq
	 iCuHiROwwz4LH1Fdt5DqER1Y1PdWZhT8DF2MHwTPkKGFK+kN7ZCZOybVY6Rwxp7ehj
	 agOvjSOI8RGlhN8Ydvij4B/YC5xKOjZUljI+Vz25trRora0Zd7tSwTWoU/q/UTFnjV
	 lUPWy3LeIl1yA==
Message-ID: <sashiko-outbox-260575@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] RDMA/rtrs-srv: answer a READ from a copy of its
 request header
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mar Dominguez" <mar@talkjune.com>, linux-rdma@vger.kernel.org
In-Reply-To: <QK9l2zEBd6dga9JQmXqkKn5gpqql5nDBw7t8@talkjune.com>
References: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
 <QK9l2zEBd6dga9JQmXqkKn5gpqql5nDBw7t8@talkjune.com>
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
Date: Thu, 10 Dec 2026 08:49:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/rtrs-srv: missing READ_ONCE() on header fields in
  process_read()
--

commit 94d8ddfb50349c2473369631b9dfcf0d09e79faa
Author: Mar Dominguez <mar@talkjune.com>

RDMA/rtrs-srv: answer a READ from a copy of its request header

This commit snapshots sg_cnt, the invalidate flag, and desc[0] from the
READ request header into struct rtrs_srv_op during process_read(), and
uses that copy in the response path instead of re-reading from
srv->chunks[buf_id].

> diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/=
ulp/rtrs/rtrs-srv.c
> index 5314599d29fe1..b38f88879dbc7 100644
> --- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
> +++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c

[ ... ]

> @@ -1055,11 +1053,19 @@ static void process_read(struct rtrs_srv_con *con,
>  			     rtrs_srv_state_str(srv_path->state));
>  		return;
>  	}
> -	if (msg->sg_cnt !=3D 1 && msg->sg_cnt !=3D 0) {
> +	/*
> +	 * The client can rewrite the chunk until we have answered, so read
> +	 * each field of the header once and work on that copy from here on.
> +	 */
> +	sg_cnt =3D le16_to_cpu(READ_ONCE(msg->sg_cnt));
> +	need_inval =3D le16_to_cpu(READ_ONCE(msg->flags)) & RTRS_MSG_NEED_INVAL=
_F;
> +	if (sg_cnt > 1) {
>  		rtrs_err_rl(s,
>  			    "Processing read request failed, invalid message\n");
>  		return;
>  	}
> +	if (sg_cnt)
> +		desc =3D msg->desc[0];
>  	usr_len =3D le16_to_cpu(msg->usr_len);
>  	if (usr_len > off) {
>  		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);

[Severity: Medium]
Should msg->desc[0] and msg->usr_len also be read with READ_ONCE() here?

Without READ_ONCE(), the compiler can reload msg->usr_len between the
usr_len > off check and data_len =3D off - usr_len.  If a client rewrites
the chunk concurrently, data_len underflows and passes an out-of-bounds
data + data_len pointer to ctx->ops.rdma_ev().

The plain struct copy desc =3D msg->desc[0] can similarly be reloaded by
the compiler, which would let a later check on desc.len (as added in
commit "RDMA/rtrs-srv: do not send more than the read data to the
client") be bypassed and leak chunk memory to the client.

process_write() has the same plain load of req->usr_len before its
usr_len > off check.  Copying desc's addr, key, and len fields with
READ_ONCE() and reading msg->usr_len and req->usr_len with READ_ONCE()
would enforce the single-read invariant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/AeNKJ93rUEoOmlxAbrw=
4ZjRHl8Zxomz2sPw7@talkjune.com?part=3D1
