Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890559;
	b=I3Bve9TNSOqPxrZWCAapDrSL42d+zAeE6S+O0tX/Ax+sysxPigoFMEd0PhNrEKccYGU/
	 0jpCWZVCw4Ay43IV9qk88PIB1hV8I46ODCmyiiO//7CvGDk9Sne1iKZ0hdekdohRpVY/q
	 LNGoM+RilpdJKf6ahEnzl00m91qhIx3gfVEtmGXOxVmqAmakfzhOeKzueLxUXvxFGbIBV
	 rpbxx78X0Yaf3MpkOrxJOrS5qGL5GsRV81Sbn2oeVx8vvH6xbbQUndjLOosEVasn2UQYI
	 6jEps5vpAeUbObYx80UweYjaI2urq4gwTqUHB6H6ntYbJojVY/urxMo/Md+PI50TLYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rx9P9hTBOxCBy4Og+QVX43oPf5/n5TaDThVMg9rm33k=;
	b=Xd96yWVAoraqdtFIGe5qAEBuoXXwu+YmT8SIwNcRvkilVyGuVGIhjq2iesjd4GJpcvMp
	 bXPge9Bxw/99PulR6UTXkdWVcwPd3cEPM9KHfk8iXApekNPaobD9Iu+hwz+rNSUlFxUU/
	 IUTKpXn+DNpa8WfJx7qiUeSP2nY6jZOmQ48/OFFIojtuvvS1ssaNIr8P13MGUfW1H+ywZ
	 n9aTzl+pvSYgOhLZyecYcr007Gway5rz/fDxvkbfEN+gKB/kQmBurgr838Ub7BBD1j8JD
	 vMdaB+cZUBbgTbCQmGWsmee8sLkkWaCOPkoeOsCgq5J20jTMDCtjXPI7fCgaj07HZcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0IwcjrN;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2797606A339
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 22:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2797606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0IwcjrN
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-514725ae55dso164876fac.0
        for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 14:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890557; x=1798495357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rx9P9hTBOxCBy4Og+QVX43oPf5/n5TaDThVMg9rm33k=;
        b=y0IwcjrN65oU1GtlTIqplYPtM0AO3CesAGuDE2BgnCFgNJNkZWoQct798P9cUMFALs
         Cy5mHWTwZP6u3LAMFHkUtzMS3V8v8T/ziZO/JXwbN6IDbGk63LauTaGL0G/IE/KPc57Y
         35FZH+aZNiiEsV9cn9rsKZVEXMl/ygvVln+/xBe8RTgAkN21hFgUchatBXIZgIENKxJR
         WwnoZwpPUZHdjpd57oMZggqnyna1i/ugYFIfYBbJbV0bSch9CljDK0dZVQyjdBhsIr7W
         KA1auS4rvr0SHzkd1JhpUacsoWtmWqyAfgXvNk2PK4EOyez5rqVsB31Lzn9q31buU+5j
         Dkzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890557; x=1798495357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rx9P9hTBOxCBy4Og+QVX43oPf5/n5TaDThVMg9rm33k=;
        b=r+8jKU/LidyWcC+Q81PO1pmXkhGMhYhkNnD13KKdwRHwvDqq22QIsnz/Hx9s80jfzg
         +a0/scsUIaVgo82rp1l4jNLsA3ZssZzhL2BUYivxp2exNKrebwZO2Nhb+0JPg6m+kSak
         Jpa+zwP7HorGxfWdFFojPFMTF0hozlFtfIe2+3rjBFG95F3jRUOvBBQx8ZfZVD6I05e3
         Tr+VlBGfuW6UlIw8ZXfW2LBJebnCT2CdUSdR6Ay0fYwJrwJYRNv5J+3aLqbAPUG5AWpE
         w38P+EnJMJA1jaa3uED2cvksJ6JHgazW3rIhPH+jF9tznszy+StMSRPr6aySwEEDIG6x
         z9iQ==
X-Forwarded-Encrypted: i=1; AL+hErGffIt6NlalN/izVDN2WSKcDsu+Ll3xxR5u0eGPieF+ZK9AFbnpZW3nNSS+fOW2AoqF83eIhBagf2R2@vger.kernel.org
X-Gm-Message-State: AB4q+uH7RyQ7v09+jdRHDLNCwk4UB9/+qGl/J0ARP3Ave1ZMecXnqKIe
	m50RGab0tMoDOj/iCVyRMvLuyZ7Vr2PVdmTzyHVyj3TQgd4lkmU5YlsF
X-Gm-Gg: AZFdTZcKCFUyXT2cByN6osO/2OiZt+XiKL0ovAKaqurPK0xxnQHMVcy1Lmrvzvj1fUd
	MhdFt1hdmPJqVhM6tmbNbz5QzGxVI4pwrxw0nEUZyp6U80qmvZQp0lV/WeVuH0YhFJqmUeV/mh1
	aSHCiMB+jKOhWF+Nk8mOHNfLTRXx+TBUW3TXkR9nNGa638bloJOiV9QjEZIcbkv1qg5Ij+6IOnA
	tZ79N1FB3U6693LGUsh7boJ1ExkN9/sUnriVvDEwTXID+nHQObclVY5csIxaPmJ6TrLqfqS0DoM
	AKq6Q+2QGnKlXjv1Shn7OgY1bAssReT3mCJjSnmd06aH9z06SU+9MLuexBQ2DU+nasyXZVoQtG6
	QCPhWKXI43TFaPjS/gI22a2Xr5OCENsuibDe7uhOtf6YiO9+76BBiUF1C2F9Waut9/VEYebbAQf
	zBRF89CEsHTqbEX1JYNDinocCGZDPJ5RxsDG1C86FY0DyEOH2keoc/xqa2Cb3UW3sx3kFgzsqhA
	N+vsrV/S04x852ry9glxDgPQhaY/NNBpqeAaSKb4YpSm4OZVXFG1hWZ5a4u/5mZgMr00XW3bCRK
	EZYdvX2LGXQI4XOsNcGDK3Y+9PBeB/ZXzDpKl5D4ubfqCLDXS4TMp+Ed4wOYf5qxtSilCC/lHQs
	+YRIgXpe89pwt+P/Zx+6at1LWuW8KfkFglb67giiEfuvcLe0t/xt1s/UfovbBJK/62qYHGuNII0
	54Kcoe
X-Received: by 2002:a05:6870:a195:b0:494:2141:c0e4 with SMTP id 586e51a60fabf-51a788cd4e4mr29379fac.29.1797890557453;
        Mon, 21 Dec 2026 14:02:37 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm7486648fac.9.2026.12.21.14.02.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 14:02:37 -0800 (PST)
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
Subject: [PATCH rdma-next 3/3] RDMA/rxe: Set a completion status on the remaining check_ack() errors
Date: Mon, 21 Dec 2026 14:02:31 -0800
Message-Id: <20261221220231.48411-3-evanfengff@gmail.com>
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

check_ack() returns COMPST_ERROR in six places without setting
wqe->status: a read response or an atomic acknowledge whose AETH
syndrome is not an ACK, an atomic acknowledge for a work request that is
not an atomic, an unexpected read response opcode while a read is in
progress, a reserved AETH type and an unexpected opcode.

rxe_completer() warns about a work request that reaches COMPST_ERROR
with IB_WC_SUCCESS and completes it anyway, so a response packet that
takes one of these paths completes the work request with IB_WC_SUCCESS
and byte_len set to the full length while no data was placed in the
buffer.

Set IB_WC_FATAL_ERR, as the sibling path for a read response of a
non-read work request already does.

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 drivers/infiniband/sw/rxe/rxe_comp.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw/rxe/rxe_comp.c
index 917963ea7c2b..84517990dca3 100644
--- a/drivers/infiniband/sw/rxe/rxe_comp.c
+++ b/drivers/infiniband/sw/rxe/rxe_comp.c
@@ -316,6 +316,7 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 			     IB_OPCODE_RC_RDMA_READ_RESPONSE_ONLY))
 				break;
 
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
 		}
 		break;
@@ -330,8 +331,10 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 	case IB_OPCODE_RC_RDMA_READ_RESPONSE_ONLY:
 		syn = aeth_syn(pkt);
 
-		if ((syn & AETH_TYPE_MASK) != AETH_ACK)
+		if ((syn & AETH_TYPE_MASK) != AETH_ACK) {
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
+		}
 
 		if (wqe->wr.opcode == IB_WR_ATOMIC_WRITE)
 			return COMPST_WRITE_SEND;
@@ -352,12 +355,16 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 	case IB_OPCODE_RC_ATOMIC_ACKNOWLEDGE:
 		syn = aeth_syn(pkt);
 
-		if ((syn & AETH_TYPE_MASK) != AETH_ACK)
+		if ((syn & AETH_TYPE_MASK) != AETH_ACK) {
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
+		}
 
 		if (wqe->wr.opcode != IB_WR_ATOMIC_CMP_AND_SWP &&
-		    wqe->wr.opcode != IB_WR_ATOMIC_FETCH_AND_ADD)
+		    wqe->wr.opcode != IB_WR_ATOMIC_FETCH_AND_ADD) {
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
+		}
 		reset_retry_counters(qp);
 		return COMPST_ATOMIC;
 
@@ -408,6 +415,7 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 			}
 
 		default:
+			wqe->status = IB_WC_FATAL_ERR;
 			return COMPST_ERROR;
 		}
 		break;
@@ -416,6 +424,7 @@ static inline enum comp_state check_ack(struct rxe_qp *qp,
 		rxe_dbg_qp(qp, "unexpected opcode\n");
 	}
 
+	wqe->status = IB_WC_FATAL_ERR;
 	return COMPST_ERROR;
 }
 
-- 
2.39.3 (Apple Git-146)

