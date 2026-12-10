Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888337;
	b=R4Bdce/Yaodiv3hLE3oBZ7EuQqr2+by01imiHgAgOYfcSNDmfWOctOt21mlJSTSu3gAY
	 +RbnSTy0mraOLfKUuNJBykPL0l6MeEYEv0ULzxDmVkff5Oz/GYQWGRjMaITWN9EG1wmYJ
	 kPX8AJ1sewIsLEMwhPHhEwvAblso7vJM/aYWQGtVN74zeQVoSNui5iw6v9Rjzp8FexoxG
	 ds1XudnyBDJRkb8RMj5aEoDJU01OB5nTiXBkJ//JZtpbh+qZd9qz80ea+2S5p8VMbBJk7
	 Le2vXlo+zYjxLp5hXO3DYTAS49sZoc6Vk/P0lMPbT7/mBKuKEzNrlqooIcreJtgY8Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4ikjUoaio64Q+2d9c8N6cHCmeb2phD6yRDqW9iWPslk=;
	b=R7itJJhn65PyJROde3GIcp7MsiGydQWrmHssYTBtGU4B3inNnAIAtP4e5U/uBp8VWUxk
	 Y3FF/ZE7BmsoEWFm7/dXg9fDGtyUW5J/OARJsWLB2T3JCkj0aiY2po/zJyzjZ42R8cw5Y
	 yfY6ZLG+o2sF6aNXE6J7kdDXOOzVBa4+4YFdwrt9tpuE3AC1mlflkxH0CM31GCfg7rbgx
	 hnX9Tzo4m5YcbqKjI8bcv9qlj8Lc441s/h9E96qs0yRP6PpGZRLfEk138VoWovSU/3N+J
	 Lvpn8LIrf2u7sLRK4k678EeQ/nXndkAO0vbM1DxEyKEj3EcbsV1iDskF5yzQCv0QL0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvNHyqxA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3F2606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 07:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvNHyqxA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 059661F0092B;
	Thu, 10 Dec 2026 07:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888337;
	bh=4ikjUoaio64Q+2d9c8N6cHCmeb2phD6yRDqW9iWPslk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZvNHyqxAh61WQQdAz8hg8KVeZS9HFWQuHYDBb0W/0Vcn+b2nsmuohk/fXA8lpwRoy
	 fnuuhG2P26i49dRFKyFFFecVYJAUbJO45PAg+862seu3NM7RH9Mhi8r+lJqXRpMJdC
	 RvU+dBIYvmzg/hzfoRlSmV3xUeDAsBEvL2TtbJtB8+TL0PqrL0n6CE8KRVDkXynlQa
	 fW2xaoDGPbpUnFmCKn+jcq3oVoeqa6sJToovxPacpC6/0kCH1l7exM1YfXIyth0y5o
	 C5BE2pe1WCEanmhb2IcuCSxtEwTPFYuX5RoylINrg0xxqjRN3f/6Bcz2z3wS+dD8nC
	 KjOUzDbUPK91w==
Message-ID: <sashiko-outbox-260421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] RDMA/rtrs-srv: do not send more than the read data
 to the client
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mar Dominguez" <mar@talkjune.com>, linux-rdma@vger.kernel.org
In-Reply-To: <ilhVMdotg795EWB1Di8RD58qCYJTTUpnPs4l@talkjune.com>
References: <ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talkjune.com>
 <ilhVMdotg795EWB1Di8RD58qCYJTTUpnPs4l@talkjune.com>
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
Date: Thu, 10 Dec 2026 07:38:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] RDMA/rtrs-srv: TOCTOU bypass of desc[0].len check in
  process_read()
- [Medium] rtrs-srv: process_read() omits close_path() on invalid
  descriptor length
--

commit 66ad21adb64e8fe65ff28064da7e1b8584251d8f
Author: Mar Dominguez <mar@talkjune.com>

RDMA/rtrs-srv: do not send more than the read data to the client

This patch computes data_len earlier in process_read() and rejects READ
requests whose descriptor length exceeds data_len.

Link: https://sashiko.dev/#/patchset/20260612-master-v1-1-70cde5c6fdc9@gmai=
l.com

> diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/=
ulp/rtrs/rtrs-srv.c
> index 096c619f176eb..197276c2e1403 100644
> --- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
> +++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
> @@ -1071,6 +1071,14 @@ static void process_read(struct rtrs_srv_con *con,
>  		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);
>  		return;
>  	}
> +	data_len =3D off - usr_len;
> +	if (le16_to_cpu(msg->sg_cnt) &&
> +	    le32_to_cpu(msg->desc[0].len) > data_len) {
> +		rtrs_err_rl(s,
> +			    "Processing read request failed, descriptor length %u exceeds dat=
a length %zu\n",
> +			    le32_to_cpu(msg->desc[0].len), data_len);
> +		return;
> +	}

[Severity: Medium]
Should this error path call close_path(srv_path) before returning?

With always_invalidate enabled (the default), rtrs_srv_rdma_done()
invalidates srv_path->mrs[buf_id].mr before process_read() runs.
Because the MR is only re-registered when sending a response, a bare
return leaves it permanently invalidated on a connected path.

This also changes behavior for desc[0].len > max_chunk_size, which
previously failed in rdma_write_sg() and triggered close_path(srv_path)
in rtrs_srv_resp_rdma().

>  	rtrs_srv_get_ops_ids(srv_path);
>  	rtrs_srv_update_rdma_stats(srv_path->stats, off, READ);
>  	id =3D srv_path->ops_ids[buf_id];
> @@ -1078,7 +1086,6 @@ static void process_read(struct rtrs_srv_con *con,
>  	id->dir		=3D READ;
>  	id->msg_id	=3D buf_id;
>  	id->rd_msg	=3D msg;
> -	data_len =3D off - usr_len;
>  	data =3D page_address(srv->chunks[buf_id]);
>  	ret =3D ctx->ops.rdma_ev(srv->priv, id, data, data_len,
>  			   data + data_len, usr_len);

[Severity: High]
Can a remote peer bypass the desc[0].len check via a TOCTOU overwrite of
msg in srv->chunks[buf_id] while the read I/O is in flight?

process_read() validates msg->desc[0].len in place and stores the raw
pointer id->rd_msg =3D msg.  In a multipath session, map_cont_bufs() maps
the shared srv->chunks[] pages writable on every path, while
rtrs_srv_rdma_done() invalidates only the receiving path's MR.

Server (path 0)                     Remote peer (path 1)
process_read()
  desc[0].len <=3D data_len (ok)
  id->rd_msg =3D msg
  ctx->ops.rdma_ev() (async I/O)
                                    RDMA write to srv->chunks[buf_id]
                                      desc[0].len =3D max_chunk_size
... I/O completes ...
rtrs_srv_resp_rdma()
  rdma_write_sg(id)
    re-reads id->rd_msg->desc[0].len  <-- bypasses data_len check

rdma_write_sg() checks the re-read length only against max_chunk_size, so
the peer can still read up to max_chunk_size bytes of stale chunk data
and headers.

Through the same double-fetch, flipping msg->sg_cnt from 0 to 1 when off
is max_chunk_size - sizeof(struct rtrs_msg_rdma_read) causes
rdma_write_sg() to read id->rd_msg->desc[0] 16 bytes past the end of
srv->chunks[buf_id].

Snapshotting the validated sg_cnt, flags, and desc[0] into struct
rtrs_srv_op in process_read() and consuming only that copy in
rtrs_srv_resp_rdma() and rdma_write_sg() would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ADQwIcKbGOIdusHYunh=
WcRwvX5hHsbq2Nj8H@talkjune.com?part=3D3
