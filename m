Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231009;
	b=2/xhAAKms6bJ+s3vwgGUE5q4qnpzeaZ+APr1uWIS/qrInB0WvR62qTsZ6YZKGP/bzbW6
	 z+P2GkHecXqVQ1SBZD79yOULuENDnkJcbYMfMLDtgOmXAUYdVFpM0iOvAiA8Pla9RUDLz
	 GLdOoUzGLM9yxktKlhAWqBOPkKmOtn8TlLFajAVcSXArGd6o6wlNC7toVq0K0qkIm2h0P
	 cVUntcFcP1lH9Bln3hoeswGKBELeDJ9hy2oa+WoE8kc2Z5S7B3DO34GdRoglw6x8++Grz
	 xHqBwEZO9ebMKbzWCzxTSNnWjG0EFAVBdtxBUelsGblTKec2O5YmXJabdfwdtyAWmOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SwB4wgUzYRu4pXf21kmU/cw+DvbtfAKdV/8m3C/iYEo=;
	b=M1MZyc0nAsiV4wKhNYPnsV3xNOGe2vIq77jHoaUH8WwsLiX4/ztoFWW4sSSAXWdxHJfY
	 pOR7GZDCLD6lusw0eaMtyPAE8QDnrEwiEcvSiVhxaRV6weaMWp3b6e6yVO1hTR6nFFvd+
	 UNMvAGoNYk0q6jh4m5e90RSxC1QrwYLBK4ac/p2dg83M3wUEzftcQ5ICILsrP2br1BlNO
	 +T+FJnR0WhGe1XTOcG6nX5UtRD66vWH4h0vr9o4SpRqG4ax0l9oUjI9gJw83Q3eOmnCPr
	 SPx+d0rCc5QTUmDud4j47dJXzYcTQfUnDixcGcNADTbHvaPeViNVWwaz3sXYFDd96Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWrQwUeS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCD7606A334
	for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 20:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWrQwUeS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 720121F000E4;
	Fri, 25 Dec 2026 20:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798231009;
	bh=SwB4wgUzYRu4pXf21kmU/cw+DvbtfAKdV/8m3C/iYEo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BWrQwUeS+0EzqPdz7SVW3smv/pyZ01tRbkzR5XAWNA8iHabVkwAcqrpBn+2LAJoS+
	 WvKfF/pdGRNxKEShT57Vdkv+nB+W5PUx+xsf+YFBZyEA5LF3VSvOHKCVTC+588YCVB
	 KhxaJ0AJnxFwQt4z5iz1y+i5yo14Oao4tru+6h88Gv6w1YsRXhUS6e/YoUSAH16KKo
	 UmyMKD9tQu4fdaBqmSQ9YgZo42TgTmykuoAbDdyquUiudhkbVD0agG9lT4nhBN+ATD
	 p7yosDMa6VA17aiI8lo0MDuzZgfFOm6QYOlW48NFaGwE20gnxtyY//Fo8gEP68GDk2
	 TF5Q0mULCyq4A==
Message-ID: <sashiko-outbox-288443@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next RESEND 2/3] RDMA/rxe: Do not report success
 for a read whose data never arrived
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261225195008.54115-3-evanfengff@gmail.com>
References: <20261225195008.54115-1-evanfengff@gmail.com>
 <20261225195008.54115-3-evanfengff@gmail.com>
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
Date: Fri, 25 Dec 2026 20:36:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/rxe: check_ack() retries instead of failing on non-start
  response
--

commit 76288e22fee9f4aae8ebc7a98ce139138173c104
Author: Yifan Feng <yifan.feng@bytedance.com>

RDMA/rxe: Do not report success for a read whose data never arrived

This commit changes check_ack() to return COMPST_ERROR_RETRY instead of
COMPST_ERROR when a response without RXE_START_MASK arrives while
qp->comp.opcode is -1.

> diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw=
/rxe/rxe_comp.c
> index 2021e7301c8a9..917963ea7c2b7 100644
> --- a/drivers/infiniband/sw/rxe/rxe_comp.c
> +++ b/drivers/infiniband/sw/rxe/rxe_comp.c
> @@ -293,7 +293,7 @@ static inline enum comp_state check_ack(struct rxe_qp=
 *qp,
>  	case -1:
>  		/* Will catch all *_ONLY cases. */
>  		if (!(mask & RXE_START_MASK))
> -			return COMPST_ERROR;
> +			return COMPST_ERROR_RETRY;
> =20
>  		break;

[Severity: Medium]
Should this branch set wqe->status and keep returning COMPST_ERROR instead
of retrying?

Only read response middle and last packets lack RXE_START_MASK, and
check_psn() already drops packets with pkt->psn > qp->comp.psn for read
WQEs.  A dropped first read response cannot reach this check, so it is
only hit on a responder protocol violation.

Turning that into COMPST_ERROR_RETRY stalls the QP permanently when
qp->attr.timeout is 0, because retrans_timer is never armed and
rxe_completer() skips retries once qp->comp.started_retry is set.

It also loops forever when qp->attr.retry_cnt is 7, and retries send or
write WQEs on a middle/last read response instead of failing them with
IB_WC_FATAL_ERR like the WQE opcode check does for first/only responses.

Setting wqe->status (for example IB_WC_FATAL_ERR or IB_WC_BAD_RESP_ERR)
and returning COMPST_ERROR would prevent the false IB_WC_SUCCESS
completion without turning a protocol violation into a retry loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225195008.5411=
5-1-evanfengff@gmail.com?part=3D2
