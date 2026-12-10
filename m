Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888404;
	b=uMEp6lsG90MoMknw+w+IhN+teR75iUg5fPtNLymYryfnOaMQ1h5LiSheywOjJG81fejP
	 SEqlvcGpYUjO8ebtF7C98P4MFJ38cMReP6jEbSipIB7KHbPKSMjXq+15VZ7Jy41+tq8E3
	 69pX3CCcBP+mmxM+OHQn7shZgtQ6ZDqQlM7pnb0X0dn0RsiZSxvD+/sW2GrSkpapVFX5F
	 HUhOjWD746PXSLUA42M7bSML9zJZg9S4X9enSyc1IM3NLNBs8jNY0pXqj4nsOy8a49t3e
	 SLDa5KCEN04JitTdlsE2dJYiATQj91pkOZEaMpZEQXjpVbWKj7TJPuaceRvq4g4nGzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rkSuMROy5VlO/GXfQvRXZBRiKt/NfsLV+sEleIlaCbY=;
	b=E/5Xu/5Mk4z49f07C1/uF7FuJSr4+8VYghEh02YDoenFxW+fvps2VwBcMIelSY5H2dWY
	 X4xXoxab3p7TuFVuexvJRgFwhmjFBDfmKHWP0N87GqAU7o6/uS1dxQXOidWg/7JHt50o6
	 kHVbw2D8asdCSWuDjnBtbpW3dAx4S+Xs4WaAS8y3uMwx5XlbdvSRnkZLB4Ph1sOjTjlyw
	 uma0i7OkeNbxuYLxCB57iHtfUbICXUdmnO6E7TxT+7RfEWH1EDvA7APtECN1jZIHxyeXb
	 v99+aJb8Nsqgps3xuwsIaQvKKyYiot7EJBvX2+ABkuWtSWZREuXADgfM6WUfZzInrog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2J+vnB8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCED606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 07:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2J+vnB8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C19D61F0092B;
	Thu, 10 Dec 2026 07:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888403;
	bh=rkSuMROy5VlO/GXfQvRXZBRiKt/NfsLV+sEleIlaCbY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=C2J+vnB8sdYdMEq1AEuT39VEBvj7/vhj2rIOlav9yjg4woIX6l/ICjtdiGpDAnDm+
	 4TXc1e07sjcmcJX8SidRqabmEOM/y9sISg8gkhrjbVkojDx1auDB+DHl9H9dwEOZXq
	 Nyz/hfheCWT4nXHGj72UM/3Xw7tEjfaJ3RTslJfkRGZ1HtBVPbx7ZyoVO65Ru8JQsX
	 gdAHqYTiPJIdRLsrkHajHLlrytmC3Vg2VcrqMBQhxd8nXXNzSihggdzP4dZS4CqwRo
	 D1J3ye2L9+CTGrtYXYT9Q40Mxy0juZV35ylV3DmLDuk6/tDPOZ2D0mLorQIiKG6/QE
	 QS3AFogMFbN+w==
Message-ID: <sashiko-outbox-260423@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] RDMA/rtrs-srv: check that an I/O request header
 fits in its chunk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mar Dominguez" <mar@talkjune.com>, linux-rdma@vger.kernel.org
In-Reply-To: <bBIhbVa2SOF1oNzJTcjFDNNiYrVL2YdFN7gl@talkjune.com>
References: <ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talkjune.com>
 <bBIhbVa2SOF1oNzJTcjFDNNiYrVL2YdFN7gl@talkjune.com>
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
Date: Thu, 10 Dec 2026 07:40:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] RDMA/rtrs-srv: TOCTOU OOB read of desc[0] via un-snapshotted
  msg->sg_cnt
- [Medium] RDMA/rtrs-srv: missing close_path() in process_read()
  descriptor check
--

commit 6b2716b4a22cd18b71f79966a432f9a80650e32e
Author: Mar Dominguez <mar@talkjune.com>

RDMA/rtrs-srv: check that an I/O request header fits in its chunk

This patch adds bounds checks in rtrs_srv_rdma_done(), process_io_req(),
and process_read() to verify that the I/O request header and any read
descriptor fit within the chunk starting at the client-supplied offset.

Link: https://sashiko.dev/#/patchset/20260608134802.5019-1-aurelien@hackers=
.camp
Link: https://sashiko.dev/#/patchset/20260617-rtrs-srv-usr-len-underflow-v1=
-1-942e6414150a@gmail.com

> diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/=
ulp/rtrs/rtrs-srv.c
> index 5314599d29fe1..43d92630561bd 100644
> --- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
> +++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
> @@ -1060,6 +1060,12 @@ static void process_read(struct rtrs_srv_con *con,
>  			    "Processing read request failed, invalid message\n");
>  		return;
>  	}
> +	if (struct_size(msg, desc, le16_to_cpu(msg->sg_cnt)) >
> +	    max_chunk_size - off) {

[Severity: High]
Can a remote peer bypass this descriptor bounds check by modifying
msg->sg_cnt after process_read() validates it?

In a multipath session, map_cont_bufs() maps the session-shared
srv->chunks[] into independent remote-writable MRs on each path, so
invalidating one path's MR still leaves sibling paths able to write it.

process_read() checks msg->sg_cnt in chunk memory and saves the live
pointer id->rd_msg =3D msg without snapshotting the header:

Server (path A)                   Remote peer (path B)
process_read()
  sg_cnt =3D=3D 0 fits at off
  id->rd_msg =3D msg
  ctx->ops.rdma_ev()
                                  RDMA write msg->sg_cnt =3D 1
rtrs_srv_resp_rdma()
  rdma_write_sg()
    id->rd_msg->desc[0]  <-- out-of-bounds read

With off =3D max_chunk_size - sizeof(struct rtrs_msg_rdma_read),
rdma_write_sg() or send_io_resp_imm() re-reads id->rd_msg->sg_cnt and
reads desc[0] 16 bytes past srv->chunks[buf_id], which can fault or
leak 4 bytes of adjacent memory in IB_WR_SEND_WITH_INV.

Snapshotting sg_cnt, flags, and (when sg_cnt =3D=3D 1) desc[0] once into
struct rtrs_srv_op in process_read() would close both the double fetch
and the TOCTOU.

> +		rtrs_err_rl(s,
> +			    "Processing read request failed, descriptor does not fit in the c=
hunk\n");
> +		return;
> +	}

[Severity: Medium]
Should this error path call close_path(srv_path) like the new size
checks in rtrs_srv_rdma_done() and process_io_req()?

When always_invalidate is true, rtrs_srv_rdma_done() has already
invalidated srv_path->mrs[buf_id].mr via rtrs_srv_inv_rkey() before
process_read() runs.  Returning early without closing the path or
re-registering the MR leaves chunk slot buf_id permanently wedged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ADQwIcKbGOIdusHYunh=
WcRwvX5hHsbq2Nj8H@talkjune.com?part=3D1
