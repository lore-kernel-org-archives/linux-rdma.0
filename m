Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891470;
	b=BJUdXYBfzt9vxntxln8I6CksjeB5C+QBp+EsqSuxlN2GCQJH7jegM3+U5+r+oFMxF+XC
	 wiYrLExAwhguW8D4I2cc1+t6qTKDzPoFZ0iV3wnjqiQHel230jQJrXRxnZYqCIq2zb0nv
	 tRorK2+b3woLGrladKenZv2XDB+4QI1Xp97jn9631TeNTi5IiYWsXV7IoBZM71+pLYZRK
	 rYawB1BmWWnZH3ZI6hK2gvu7Yro77gjjjfN8vpZ9wR+3KW4LMNHHbyHWHoGr70Onfhz7s
	 qDJz8jpr0L44Ji9GDU0ChRvNj0f2xXwfd1sMGbUHVw1SAprjGJAVdigrS8t/gWbWiyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y1xB6WiL9UnEWydydNGeqHLQ2IhhlR1YihPULbsK8j0=;
	b=aMZ3FFKzoEsAwz7BrKsFM+Q5ecqoxInLtRCU0TX6oykYDEFa9M5WeSlABS6X53X3nsEQ
	 CNQVtqNrmJRwHXbgJIwnrbD4r0AwPMnNgmlryU6lSQaDmaNDidY3vZlXoWZcffRtcqXs5
	 Bsi/28XtA+LuhNiSy+cBr4GevJ0wh94LU52K6pMzifCVkp3q4YHn3I0CI3aXrIlevQvq/
	 INaSAAoniYuOZm+7Z87hDzSeG9MSmX9NACnrxtrkeD3ZJSuYLm4pdeSCM8R4OsoRZScrA
	 hknAQC/197Oh7M71Brl79HAMBNYPEFbz24JQepWo7KklOvYq+Drvd4sP2lswgi6AUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYtg+Pq+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2D1606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 22:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYtg+Pq+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 583BE1F000D9;
	Mon, 21 Dec 2026 22:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891469;
	bh=Y1xB6WiL9UnEWydydNGeqHLQ2IhhlR1YihPULbsK8j0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cYtg+Pq+I4QzLwEVuNXm+wBRkuN9UNoBFMjrd+cT3C6FZ2xqst7rzluAwzDeiXa3A
	 6ZsCHFANdMXo8CeXiloFtLl8tFCgtGv9bc9G67qsGHQmN2ZVlhbW3fl5ODQwG0fAUE
	 Eb3SMRWZtqvozBtftC1mMqRq0Z2cW0HjUJb6I7JBInRjVj9yY7ucAqdTPN3Oqqcaay
	 iadMoL5+Szlrovff79Nt+njwS1rmveEpkFISindccB1bmKR26f95zAQ3x99DZPDswZ
	 jFuzKzWXmb09xqr3+FROd5T2vNnbTdCkTc+34kUq0bgq85MKms2akOkLTvUef+gjJZ
	 LvuBhPYu98Sjw==
Message-ID: <sashiko-outbox-283389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 2/3] RDMA/rxe: Do not report success for a
 read whose data never arrived
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221220231.48411-2-evanfengff@gmail.com>
References: <20261220234734.16951-1-evanfengff@gmail.com>
 <20261221220231.48411-1-evanfengff@gmail.com>
 <20261221220231.48411-2-evanfengff@gmail.com>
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
Date: Mon, 21 Dec 2026 22:17:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/rxe: check_ack() treats non-start read response
  violation as retryable
--

commit 810b6a98a67e5eb295fd525c15493102aa495c38
Author: Yifan Feng <evanfengff@gmail.com>

RDMA/rxe: Do not report success for a read whose data never arrived

This commit changes check_ack() to return COMPST_ERROR_RETRY instead of
COMPST_ERROR when a response packet without RXE_START_MASK arrives while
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
> =20

[Severity: Medium]
Should check_ack() retry here instead of failing the WQE with an error
status?

A dropped RDMA_READ_RESPONSE_FIRST cannot reach this branch, because
check_psn() already discards read responses with pkt->psn > qp->comp.psn.
This path is only hit on a protocol violation, such as a peer sending a
middle or last read response at the expected starting PSN.

On an RC QP with infinite retry (qp->comp.retry_cnt =3D=3D 7), rxe_complete=
r()
never decrements retry_cnt in COMPST_ERROR_RETRY, leaving the QP retrying
forever instead of moving to IB_QPS_ERR.

Setting wqe->status (for example IB_WC_BAD_RESP_ERR or IB_WC_FATAL_ERR)
and returning COMPST_ERROR avoids both the false IB_WC_SUCCESS completion
and infinite retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220234734.1695=
1-1-evanfengff@gmail.com?part=3D2
