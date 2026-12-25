Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228217;
	b=MyqFEHmXJXrBD9JAJgCfHjmdAolVTpUS138oFl8WHlLBN7a05TRObXYVh1nZhYYIxlxs
	 R+1s5Dz637siUBVlbM/Eyc4kInjE6zZoxqRN+hGPW4DTezHzwrJKv9WyPQ/jUAHQ+8Dnt
	 eNYDAg8+5TmudfYMo6zbtbKzsfFYP+ChhdrXE/3QVI86+bjSQZ/IVsriwbQwK2o1eVIhE
	 jCLjrTNZanbR26tftPUualqLiFY39sJJlFdK8MvGrjsjz1DETK4UnTOQyfHnsAnfCMV2M
	 dW9bOzrUJZG4REW/OcujFqJY7e9S9hiENoVz+XIW6pRo9EO7F42znPgAgPgY/OK/khA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zKkoXycus4TK8yvaynG8BK7OOOawlUsD+ytEMVJb5RI=;
	b=ILEyq/PZeLNQwEpaTOR2EOAiCY/yI6yvueVWiAkN4UnGITy9lrm+TA0H9udy0G6Gbrtl
	 aHfhC5GC/zTjoUGdfawnr6RIe1ucmSLaJmQ1k8mdTnglVqEVYszzuJy5Qy+GCwS6jaPjr
	 nyZTWttY/HBGkxYHd/QI9Fj9YEviFgn/MY8aosjO5t9VNJiRfWfZmP1lw457ZdD8DO5kV
	 rVA9T3X8R5bp5KBi0B0JhFdpFEPewtJdqUh/WZeXhcsbvUYsEi6mVnJ8V3NgbowfJxrLW
	 zaXnIRtg2DlmP0QdPwVJ5d/Rd7xzivgHLJcKKHlzNzmUjk6lwxpBYTXlLEs/2RGJ1vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLR8ioiD;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2DB606A687
	for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 19:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC2DB606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLR8ioiD
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so4473940eec.0
        for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 11:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228216; x=1798833016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zKkoXycus4TK8yvaynG8BK7OOOawlUsD+ytEMVJb5RI=;
        b=PLR8ioiDbOwNTgx7rtZ3LrcCxeQlolNF+AdYcy/wjCKBsqG1hK+x6a3pbQZyycruev
         ovHwnogJ+YO5Z9rROqnBX4Sz24ZUhm8cXbGsMUaOJ001MO0JHxyOQRyofZIeE/jvnS0E
         AlQ5cPNvDEZmSk1Bvb/W8gA8OTH2RKdTxQpODl0Myy+LNV0QVPMMUmYB/tCwf9rT6aFv
         kTDfXnCNgJkk5IVYxNgbp0wy2a/woFs07f22yvy6DttD81xfl843g9Oe9DT8XVG1Swm0
         nD6NfQtJa2mg2WP7bCW1wdSXeKnd7iCGTIq221I13dKgyKOobGIrJEiBCur4cj2Vm7oq
         YJMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228216; x=1798833016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zKkoXycus4TK8yvaynG8BK7OOOawlUsD+ytEMVJb5RI=;
        b=RtmGwDSZbcsJuV9yvxsCxLSF2t/rnDq1EWNHVZf0R680c3VGS+U2aF7Ihgbsc5kZOF
         nCGe8nPnJTBfQrwDmukNI1tleAf6DUuxsxOhVAopW9y0hF83Q0HDftO3HoCXsI3mqI/y
         AJJhvUu5xIQ93/1GbIiELEQ8kTAOFSnlsI/mbEe0NyqLW2Dt2tus3pTovIBOjNV3mYWu
         QrjD4bc2aps6xB/muvz17hnbWxCf/clG7N7D2Sxs1NF0c4s2KrdKyu+2hSwXfriW6s1O
         Z7KNKL+3QB2M1dYPha/cnhYza1rLAsqiadtCv6tuC0/6rmRG4BXw0SkYw45Ronc/jSra
         qqPQ==
X-Forwarded-Encrypted: i=1; AL+hErGBqBoNXclvdCaz2Dhuul43sFfFvhZaIvPkEnQ07unjoLjPGHrxa+GERC4zQyEw0tFDAgmydBNvxcK/@vger.kernel.org
X-Gm-Message-State: AB4q+uFCG2b0gXDawrsrOo97+NXhrj0hjpkxA29vcgGpji0ItnYU6KaT
	C6FOIrXUi07GxAxLBuhyUoKH8hyQUSwkBNs5C4OFSd24Tph5nP4uxRNR
X-Gm-Gg: AZFdTZfMQhyQhVF4alBYQtLh+AUQAm3aBAlMZiLzyDXFu8H2Nw8ZSHJAhIP6TFd+yZD
	/fQRmTFHKUT+adk3wz9/BrFJDcaGn0i+i4eyuyNlVhTLaojSkRqudn0GcUSeUDKZZtEhebWHJaO
	3/g7sMbozqR/ycoFC8IbFrbac1OXeogcQcS8FZ48BmjOPe7hHW2mBm5nevOsdrg4oj/ofAihB8u
	UnOXtIueUS/D53FE3SmXvlRI3INxkv87AdWZcnni/x8IxOsoLqp5eOldNtX9HUefvdsUnU+bx9p
	sIZMOh6d3HckaAkZVZOCkn55O5p/uMtbXZv4nlWA1OiaK31yt6aq9y+lJ6aUdHgNRXngukWn6rq
	rgbD9swTvQdRRJH2tqmIl4PyjUOEIejs1l703Ln0+19vGB5x/YgjuqEbjv0YGXbz/NW3RFPrHyN
	jmnOSnYnVi5HQ55JrE0XT9ZbcCA5XozM9xrWrfU24trbPYUqWFF/JVOqLAKNAyVZUnQCIzD0Z0t
	CSnnchLfMPJ9hGvECpz8KqFOKbE6prPUa0iFUc+SvMfZ5/uEJ7x7c0R7qTRCN4MimGytfNr6OO4
	CB2IhhIVC9FBL8N6XXaEA8os4Vgt63B21DeXe91/LLPzgVWtOBUcciARC7LDcVHhiHxHry5haKH
	TsFGm82wVeLEPD8cpX3Ccxkdh67/0dJeDRFP3zVMWTD3uT1cXffR1AlEeS+E9JUkghxUg9PGsp2
	IRkVMKhIW0cB5ns36SH+s82il+rKQpCKrxSDS5m6+6TRif
X-Received: by 2002:a05:693c:2d8a:b0:38a:c23c:300b with SMTP id 5a478bee46e88-38b27aa673amr18417575eec.24.1798228215999;
        Fri, 25 Dec 2026 11:50:15 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm24729877eec.8.2026.12.25.11.50.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 11:50:15 -0800 (PST)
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
Subject: [PATCH rdma-next RESEND 3/3] RDMA/rxe: Set a completion status on the remaining check_ack() errors
Date: Fri, 25 Dec 2026 11:50:08 -0800
Message-Id: <20261225195008.54115-4-evanfengff@gmail.com>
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


Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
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

