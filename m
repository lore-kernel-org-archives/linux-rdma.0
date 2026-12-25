Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228215;
	b=QMaj9CbbvSnx/olEm9pdg7TqdiDZQKoddInBrPH0LPy8q7vCpo3/kBnfKRqP4PqjOKyh
	 aJNoLGdPQ3kgXZNDZ9arX3E1nckimQoYWYj805izVzm7uQO1StuCR+xNrcShcwdg1W9Z0
	 NVSWuXnkOID5bmGvAnWxEInblw3kY7x0f2+wY4LqgzZDvaeth8PoHWX0ccUniL6Uy45Ej
	 k/Kpfgotm/oWTYUU5tPvO+YTBTBc070OyipxRCZPhcld8r6nc/dnoWuB6AAht4u0LjnGP
	 6b3hSdevPdWup/q1AfmkbLSolGnXzpZMtnnUq88mkusN6et1PGo7zg+ua330zaKPskA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ba/YxKkTZBtkLddeVPiqbl0E4BYSWtx2t3HOL8ZNpIk=;
	b=a1xHyeCUvaeXIUVQ3Gi8Mk2MxP06r8Gh2yoMVN5Iywq4d1s8vU/pIX/3z9sz3GcPFvRI
	 ZBjouUE1Muug/ctaLODkPH8jDqvDHjMWg5gJ/LZxAMWhsYgEUvx/RQ+XD4rpuhNL+Ju2i
	 du+wHSPouiVfvFgInK9h9KtX6KAOKPwYj7lsBgMx2wNoJSeMrcNID6atu1hhzQQvn/gKO
	 tOa+8U1Sff/cwsc6a9VddQ4wfPyyDyFf5Gt3RuTAPrLpxF+M71xQI68aA34kuOFffL3yJ
	 NWXW/65sVdDn0m14s5n53get4TyramJKC7qXwlAZJnEzz5fuXiFXLMjL0DfLz4Eo4DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GP8zdXEf;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F406606A683
	for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 19:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F406606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GP8zdXEf
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa699ce1cso6257904eec.1
        for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 11:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228214; x=1798833014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ba/YxKkTZBtkLddeVPiqbl0E4BYSWtx2t3HOL8ZNpIk=;
        b=GP8zdXEfGivq15ULjIZrIPrnl2fpEOe8l5CrEz+KsRi89iC9tVcSA2uJpglZ/YwyHN
         /un/hdhLSsiyesvPRlRp+8QF/CAyVHEc+5HGQ5KFgOsYgSnhIv0KDBSPXqB7M57Jhc/6
         Oe47fbLYyP44UBUvKPkT0LiH4SkoJLDO7+n+LW02RsTxRpcprU0t2wUajg7tgHWRUZQW
         u5upp1ZVlxh32K8r/5tN4tT7uqHLjTNckLSCYtcS5PUnmvwghOeASlnQsRF4swy70CmJ
         LYHMk5qhJFynlgw8jDFKhWBM13tInsEKUMEsrCYlJtukS4BjVVfgMYdfn5B2sHrmTWUE
         ivUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228214; x=1798833014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ba/YxKkTZBtkLddeVPiqbl0E4BYSWtx2t3HOL8ZNpIk=;
        b=XLA4Suex4EkP8ZTZxTxt5Lqg1Y5BKTpur6uv83xyPjPJnBtP+tUfMMkoyiKQGwU7yj
         gAGuTAZmQD1bjsnzHRFyxcDYOvXkk4rlIZYfGiA+qtE0h6yHtfjFx3JifA4gs1h6LwPR
         umvvHnNzoJf2LAsTexnQ+w1FHU7GDI8bJlu1OF7rfS7VPBXubzX96cs50EcAB5deTU/E
         7Q7GFS3qvZVe2RDmIqmH6MEL1Cq2X5SrWwFhHkmt63WalBgx3fiO6a0+tIBDJow6cvrE
         dKBMYWbiMIVuM0QVHRAmeApobKikMKYhecUm/Yv9BlpkRJwv6gI5UGK4wfxuFKesCTwm
         OoNw==
X-Forwarded-Encrypted: i=1; AL+hErEw5SK8GNJFw6W+NNqtDyujpUavxMAkVDtIAMY0VosSvVPC0/2CJO198Zp5I6NaxBqLR7wHaUq5+M6j@vger.kernel.org
X-Gm-Message-State: AB4q+uG2YUHHrQT3YFFd9OAP+vZmae7ZmsHrQny/JjBwNellGqsLYIE4
	Mwilhfp015CbMbxXGj28rwUBcLutsXJpTPj7C9IyRpb/wiVvZo3OCSHObkZEuN3X
X-Gm-Gg: AZFdTZe3iPwVwdP/nVpxFm3DoViCWISaW7pAF16GK2ATS/JHZkM3GJzZ5qf4bVo7XBe
	A8SWdzkyQogPeKwLtqshya3Aad4cmvCuyTNox+PAtraKpywPrL6Ul5wRF8fMe+8NYiV+5yR5Hxi
	nrbN3QwI1uPmHgoMkcgKM1pv9Vqmeuv0tUkvxJ3FizYJTib6++qrDbgB5fba/uloqs0OUuqKvp6
	myRlH9T6cW2YRs7Hyy/IwhISSCsnhBHZtKII770hdno6YikC/QhZyMfjSs3mo1ddQz+xZoBDb1i
	204YcgzkbyUSH76rxbcqQschBwQhj4QGKtsVERyp7WMSemURw1BusyDUY8o5WVYPCk8pth6BB5x
	cjtfCmVBd9t1RLTCf4VGwAL3EYpHDoEsBhunQfgRzGCz6PXcQDCrQKnA+1RHZjGGxCeBJHZpF3C
	8kDmjzDtWwfaqrjvrmZDUR6YN6DuAMHvU7DMCyPip5IkTE5CRketmLzkmE6MFAAj7Pk55ycf6ft
	l+f5R/uWHk8aY0vANgglVR1yXmRIXp0vj+SQGo03v2Ba+SuarwKEspqZgOq1F/zH5GDmJNt3Xe4
	1Rb8No5Pg38nGSYCjdCeaYZztOSO1irGbqQGfU2FFlKguUOzy6vINIdn1NZ6WWlJLFkI0ua1HAT
	3DISQANPfPAAI4pVWZ5uAOYFD4ZWoetppvZn6jtIB9mnqelloc+SfzUFpJTK2kaBSa7h8K0HGlS
	mCVioxSfLRT9AgJnv0ey2BqF0=
X-Received: by 2002:a05:7300:5b83:b0:38a:43f3:f05a with SMTP id 5a478bee46e88-38b278826acmr17390244eec.13.1798228214409;
        Fri, 25 Dec 2026 11:50:14 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm24729877eec.8.2026.12.25.11.50.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 11:50:14 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH rdma-next RESEND 2/3] RDMA/rxe: Do not report success for a read whose data never arrived
Date: Fri, 25 Dec 2026 11:50:07 -0800
Message-Id: <20261225195008.54115-3-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261225195008.54115-1-evanfengff@gmail.com>
References: <20261225195008.54115-1-evanfengff@gmail.com>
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

From: Yifan Feng <yifan.feng@bytedance.com>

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


Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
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

