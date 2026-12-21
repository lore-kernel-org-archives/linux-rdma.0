Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890557;
	b=E/gYTVw5JbtQjLmJWYHk3FPH+bxaOnd/5mecq22JodkO8i2r25bW68GWClWGRJHxL3Bt
	 wV+qda32sUzRiokFepTEMjNyd4OPpGIsoMpEVT2xv+8Yz93LTQEXcAeMwhx1Sb2dU7UkH
	 uajhhFHnj3YakSeMGfWCjw981RL5UJZ0smBCPSGv5PK4jCTemSZWeVWHuhsoC5+W4Qovx
	 XS5wXqY3S4Gy4ZEko+bwVE7XMTYLpFBmuC2IdzxEsOQocHAxnCPJrPL4EYr0CJlw5jT9c
	 5YNf65vKnGUqXh2yqx5iGaZ44r0SlGZSyeezkYn8LKaD6qoQfVm1/ieyi/vXmKmMuIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GMomP3aMQtAOC7EC4nYIyi7FZPN9OEDHcCIGrmcC7/s=;
	b=khZkrcNnsaga7Uvi/ftjOu2Zb+hzR6vhIMGr/y5sYonIf4FPp6ZmO3/MimgWpFEEyVoJ
	 od7TrmxVIQmsS3cktyD0sN6FwG/5LqHI+yUGded78FoLO4SV1T3vpKGfX3n2bWD55ZhDG
	 p6HCMd9VnX0i4k/6qvEtqd+owHKnz//IiwsKhhRtUTaUimttucmm1YWCHuPjKpx1N+dKV
	 2Jp12AYH7lrc7EM04IFj+NzquhJI3Ddkbant93MU7z4sSi7ZpOtGMHkf18ovBc3fI7of9
	 K9HD+dAT7cw12ZOeUgOEnKjTEdiIpdSE3kZg3W9KPDYxoqLXiQSBKVe5Tz+HnQDTrQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxqvUeUl;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B430606A33C
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 22:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B430606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxqvUeUl
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71ad5f20016so161979eaf.1
        for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 14:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890556; x=1798495356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GMomP3aMQtAOC7EC4nYIyi7FZPN9OEDHcCIGrmcC7/s=;
        b=zxqvUeUl9yugovwAyDwMdCh1Zb7qBLoCqaa5UdheaAbIxOW6I78jzueO/uulIhhY2u
         Aec7ipgcZ6dwZ1dNiB3syeGrsc0lRmHpJhEaSkVIUaejeyAZEWyM1cnARDN/ZH1iiGh2
         MWNADiP0reTjdJc5SSIX0F1jEvqQQTC6Gq9jFcGEM/l8YmmbaxgYxn8VDep4VFxnnaAx
         lrlS53MztBTMwLQB5Av36K0uMvV/8V0r6PG/1RUXATi1rPqB5wKnX4gcRlWA1cbIBIHU
         eclS719ub7zhuLRY9PjlogiieExlBo5oiCgFkvPreNlu/vaAg1Rix68hcA9juioECXfZ
         rYWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890556; x=1798495356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GMomP3aMQtAOC7EC4nYIyi7FZPN9OEDHcCIGrmcC7/s=;
        b=tVvgHtpdyYFbuihyX6+Nr/4bg0TR8RpBMhL+qouNGJUxEQ8L8DJumgJ3xLmt1GWUw5
         MIstUA3eVfPth3k8Dw5WaWd7ZhSv8OLDpZLvgAF3LzrgPPr26zK1/y3djL8tS5H3qG6v
         Zb5BQf+IWeMIjGptXyeUje8RBooTXgkhHodsroy3n1Ut786FW5DMtiM1u3KEhnl97AbH
         niu0Ek0gfV7/LC3HO6PDKlFPuEi7Gti4y1aKZbL9zv66WXIt+gHUYlSTmr/IbgKABYky
         /joTAxOvYdC/7kRmMPA43roShvG5/jA4Pe1Oi10yUYNZUsEN5gkYePaCw5cpxblvF+Xy
         FMzQ==
X-Forwarded-Encrypted: i=1; AL+hErEEIvaQiFIOP0jifJUpaKsli4FbYxAThY3aXrkumOgbh9VY0xFW6QzFZU4lFnMWc4Ve+4FkrbwPUvVl@vger.kernel.org
X-Gm-Message-State: AB4q+uHgqdV6EVxZGJaoSx3f+35q2TtivZjytZh9XMwGOeL4dV7ZAjqo
	fH5csiXMsgV4pawaiVzM0QU8HKW17CmFRXNpU82e1xE0J7iWHDMDfuy9
X-Gm-Gg: AZFdTZcnCsS9T2ehje1i1hzeaytgcnY+5uX9s0DqvAHguJGQO0CgbU1Hh71T8NVvNz4
	YrOTD48QbxlWFIW5+Ad9v5jNKddys4QXbLpy/CANVTLBOfem3vbWkmjW4risCCigy4afGujBE/2
	SjUgyJpuFf2dkYsL/o+pBvhU9YF7/8mA3kyvOCRosFzmWyRIPFw5wYU5IYifsXORYra9biPuxRG
	KdtcPw1XEnZLuj/3LMoA0ABUmSNqDMXos7kp3xo6gbiANWDUzMaVAzuxuEyLYB50K5tLcFRFcos
	px6QOHrSBaqANjlDKfUc5ndZJ/5kUV1/6JrFSg1viwqEV915qCd37rNTmKvqQaMrkoR5kNsED+G
	0pupTktxMFEQlSvgZppcAKehzAUUECBuezbG+KIJ8twOFhtuAAygLa74U3cZGYu3qU1KHX997PG
	Nnfrf7m2SzRFZ+qXMJ6ma+zPek5OuuFEHklRVXjwuR8TGmFNoLBznA7v3nQAw63PkAPpbXQ//W5
	0LGnKkKW0MP4H9m7VJgsnZ5H5VKIAFBPwv0yazNnwFOm7kYfeG5bAmAdB4MLiuhTvxupvLMobv3
	+ulCoBFKFND6nLRFJyzH3hzlwD6cSTEpANLleiXvSjuU50VJBg4zYvqXnkmt/4K2C/t7Ge4Bbu/
	UgUNvz2YSxmDBRIUBqwQKfX6OF5YJRazU9dcXgjnQQkXfvPT7GvxQP6c0k+xjWGPIBU24uQctsH
	7xLUoO
X-Received: by 2002:a05:6820:1513:b0:6da:453d:7cdf with SMTP id 006d021491bc7-73ac667ae1amr46961eaf.57.1797890556213;
        Mon, 21 Dec 2026 14:02:36 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm7486648fac.9.2026.12.21.14.02.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 14:02:35 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next 2/3] RDMA/rxe: Do not report success for a read whose data never arrived
Date: Mon, 21 Dec 2026 14:02:30 -0800
Message-Id: <20261221220231.48411-2-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261221220231.48411-1-evanfengff@gmail.com>
References: <20261220234734.16951-1-evanfengff@gmail.com>
 <20261221220231.48411-1-evanfengff@gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a read response that does not start a response sequence arrives
while the completer is not collecting one, that is qp->comp.opcode is
-1, check_ack() returns COMPST_ERROR without setting wqe->status.
do_complete() then reports the status the work request still carries, so
the application polls IB_WC_SUCCESS with byte_len set to the length of
the whole transfer for a read of which not one byte arrived, and the
WARN_ON_ONCE() of the COMPST_ERROR case fires.

Return COMPST_ERROR_RETRY instead, so the requester retries the
outstanding read instead of completing it with a false success.

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 drivers/infiniband/sw/rxe/rxe_comp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw/rxe/rxe_comp.c
index 2021e7301c8a..917963ea7c2b 100644
--- a/drivers/infiniband/sw/rxe/rxe_comp.c
+++ b/drivers/infiniband/sw/rxe/rxe_comp.c
@@ -293,7 +293,7 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 	case -1:
 		/* Will catch all *_ONLY cases. */
 		if (!(mask & RXE_START_MASK))
-			return COMPST_ERROR;
+			return COMPST_ERROR_RETRY;
 
 		break;
 
-- 
2.39.3 (Apple Git-146)

