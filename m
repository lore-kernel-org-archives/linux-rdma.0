Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892419;
	b=e9JlCVUar0mYxhbGKLkxuxpNJhwPNyvA55IZbsg8KVbOw2jLkQrb9OF51CW1Rz4o0fAf
	 CA0+vtYa6kL2XbV88ZVHWATuCtwm3zFSJfUkwA0AicewArVH3cjOT+4P6rauANZmCNuOV
	 Kvr6dS60RfoxWYIzDcW2LnJuwmkROtPOvF4bOc/COUNp54qB3hjOUuLHnZtlvXp+37EuD
	 e6CodbpofVAUsvVKrNw2opaBWVoJTlUM8pt8dRd86ZxkiKfAmFGDcVubk0m/h7o29CPfq
	 zGXbzRzXbnjHFl6GzVahpntlKXCyqXxPFPVo2wKaosg93jwLptwpP1u37GPyKn4hOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oPEf3VfyTx2pcYDIbt7bN0W8pF9jyWtA4c6Hg3CysK4=;
	b=4HDNTkdCnnYFIaLW7hJlWm39LatF/X3efkwowSdQBjrS/D28jin7OMAdHyg3u/ibh79B
	 U31Wb29zqUUXpg8kNRfN7sE+nPh8Ku+BnxeoXKZeehDTxy4PWJecTU7LgkzAZ3ge2Rx6I
	 tfohfeJyE9fqve8sioIxg5wLFBmwv0C2skr7qjC7inpfw+d1MPdakrMHALuwbXt4kn9UE
	 gFwegdi3ukldgs+ZArM1S2zdnowOoGzGLdHXC2w2wGqNbSyQ1WFiTUuY/lY9b6KlGLnYw
	 rgiLjbY8r1Je0jgzKLlLkKityoqCdi2Xs7bJaXDAxAQvKQD40UGztFzQQDXo1zNSHlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xym68QGJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6B6606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 08:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xym68QGJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B1F81F0092B;
	Thu, 10 Dec 2026 08:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892418;
	bh=oPEf3VfyTx2pcYDIbt7bN0W8pF9jyWtA4c6Hg3CysK4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Xym68QGJbpJ+6DxNYbaqiOaNaqSv3+oneNXVoTFKFYS9PeOnAAC/MvF0ut4o0R3zY
	 9gJfaQcPaPxXz+N1em+kkOzARP7WnySm0gEbx0+iCIcJa+X5jA+qwH8qb3BmOPeF0d
	 hWZPY+7j/RAmstwmE9kLipsMhJtKc7VzGHPy9sqZsUxVfvb06Lmx/fYQIisGaFlEdw
	 5+7NdBbB/EXPnDLaCHs5z2qTvozKN8d39FS/m2I8MsMMFJOuwA/5QS2muYoSmtKlKB
	 pm6wRHMkSfHG5k049tpNdB+FObU7ObDHcPkTc+BuFY5qKF6D6IXh6f0OvEuG4O4Jga
	 lHrAKEfTenvcQ==
Message-ID: <sashiko-outbox-260567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] RDMA/rtrs-srv: do not send more than the read
 data to the client
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mar Dominguez" <mar@talkjune.com>, linux-rdma@vger.kernel.org
In-Reply-To: <pK89RpZ84E3VVL8VA35PlKTf4tX9LKHiNkuW@talkjune.com>
References: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
 <pK89RpZ84E3VVL8VA35PlKTf4tX9LKHiNkuW@talkjune.com>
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
Date: Thu, 10 Dec 2026 08:46:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/rtrs-srv: missing READ_ONCE on msg->desc[0] in
  process_read()
--

commit eb86734d852dc4c99b12a3906b017ef1bd430648
Author: Mar Dominguez <mar@talkjune.com>

RDMA/rtrs-srv: do not send more than the read data to the client

This commit rejects READ requests in process_read() when the descriptor
length exceeds data_len and closes the path.

Link: https://sashiko.dev/#/patchset/20260612-master-v1-1-70cde5c6fdc9@gmai=
l.com

> diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/=
ulp/rtrs/rtrs-srv.c
> index 6d10bf874e31e..ee9d104a909b9 100644
> --- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
> +++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
> @@ -1077,6 +1077,14 @@ static void process_read(struct rtrs_srv_con *con,
>  		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);
>  		return;
>  	}
> +	data_len =3D off - usr_len;
> +	if (sg_cnt && le32_to_cpu(desc.len) > data_len) {
> +		rtrs_err_rl(s,
> +			    "Processing read request failed, descriptor length %u exceeds dat=
a length %zu\n",
> +			    le32_to_cpu(desc.len), data_len);
> +		close_path(srv_path);
> +		return;
> +	}
>  	rtrs_srv_get_ops_ids(srv_path);
>  	rtrs_srv_update_rdma_stats(srv_path->stats, off, READ);
>  	id =3D srv_path->ops_ids[buf_id];
> @@ -1086,7 +1094,6 @@ static void process_read(struct rtrs_srv_con *con,
>  	id->sg_cnt	=3D sg_cnt;
>  	id->need_inval	=3D need_inval;
>  	id->desc	=3D desc;

[Severity: Medium]
Can the compiler reload msg->desc[0].len between the new length check and
id->desc =3D desc?

Just above this hunk, desc =3D msg->desc[0] is a plain struct copy without
READ_ONCE().  Because desc.addr and desc.key are unused on the early
returns, the compiler can check msg->desc[0].len here and sink the full
copy down to id->desc =3D desc, reading len again from the chunk.

If a remote peer modifies msg->desc[0].len concurrently (for example via a
sibling path's MR), the check is bypassed and rdma_write_sg() can write up
to max_chunk_size bytes from srv->chunks[buf_id], leaking the rest of the
chunk.

Reading the fields of msg->desc[0] (and msg->usr_len) with READ_ONCE()
would ensure id->desc holds the checked length.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/AeNKJ93rUEoOmlxAbrw=
4ZjRHl8Zxomz2sPw7@talkjune.com?part=3D4
