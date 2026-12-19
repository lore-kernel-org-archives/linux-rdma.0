Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706872;
	b=1VVCrrfWiURp20GOeijgkMB9iHydO3cVgKRPPhuG+0K4WnQvTr1VZEU790lD51pALlpm
	 FMXM/Pqy+aE3p6fobkYJ2HLTmNMB6kS86BgTdspVI4Z29h4grahavq/5aeOehVj3lCl1j
	 nyzXu7ZTcw5NBmBbmXKGZqGxpudQdcJJnhNIskFHditkqgkAoZKfeOBh7V9+OXIaKoHAQ
	 swaH0BaMVT5UKvnSocp78ZNR44nBAQlWGgH3wACz+oby1JyDDR/v5jUV8UJjETa+Nwkmo
	 +MBjVuGihb3uTtiZck3DmyCe/sNgQCFAKjwN0xu10dta1d0d1oQEKuqnZAusVoHZpyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MsJTD+41M6wTAOfNeqjToHX/BFp72rToDSLFOCTh51c=;
	b=wFYmBMnNVTasZXNBqX9j5eFAZTCZQa7B7P9ZqAjxsqXgbvW1O5QiV/6j7tIob61uRxQ0
	 n8Abe/2bu2AeDAF4arnvlctg0znP3F7D5+Ogb/R9i34PFAvsZj/svwqbCHbh/KErYRBhh
	 OOQWa1jmiFvbVdqsG9GkMXnsiDFbRfq/ZDB3JiCH/TMoflpHuiL0tB7a6cZuKXT83KxAQ
	 ynfd8aooBw1rtaYH6e7K/Xn7lFtoFZpppi5d6ZQL4wQEfo7cSiGFcrOsY39A/K3wRhsMo
	 M302CPZ9tvDuK00UcDQWcjY0EyWHMAT9qzsP0rIVkV4ZOvIlFiHwYKUWxBvSbAJ4ukQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tasoulas.net;
	spf=none smtp.mailfrom=tasoulas.net;
	dkim=pass header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k6ISXNK+;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDF9606A32F
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 19:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDDF9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k6ISXNK+
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso557737f8f.2
        for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 11:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tasoulas-net.20260707.gappssmtp.com; s=20260707; t=1797706870; x=1798311670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MsJTD+41M6wTAOfNeqjToHX/BFp72rToDSLFOCTh51c=;
        b=k6ISXNK+vHBQbce/2MzZkUMPECYzFn9FYbLAgvTc80dR16Dd7cQUsHzSNYSwzrkWyS
         fkmEsgXJ4DdRhFdmQQkERdcRyM9OXQtVAP8GVCkSrjjJOwEDXJj27e9283fdv4ZoQ8V7
         X5BHXwnT1ezYLUl09RM0nFzI5WqZB0n+SxVoukLWkn23nas2iNBcjD+JZW6uwQZBokSj
         Q5LkDYQApaVQlwLD6TdePFkb2buoT4KVYrPtFzPMXmOPvHYSDJOlFU5GMMHnPrQkz0je
         PU5W05jjLlSLisNqbBN1r4gT1SoOAqdmSpnuUpxX5ZHMHWzXxrrcxa2v51fRMB+TcbYP
         TkCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706870; x=1798311670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MsJTD+41M6wTAOfNeqjToHX/BFp72rToDSLFOCTh51c=;
        b=VG/uTH9uICpkaBSjW9ml3Z0z3MFKUa8m7rw81nxiXbz5N+25EWJOxj+O9XHfu/FSqS
         reGtA6/QxTY3/oQmQjjy0vXAFjFJfFTeUyVEL3+X1LVbyI9FlCuVzHmXz2/7bxfwAjwJ
         OIZ0c4Ccqu2pvs4ZMucyBuwEqzl9muTWJVtPHZDd2nLfGlxC1J0s1YhjbMYnOweOjRbg
         MfbT/i5w4Opbu/najbUQOXs7sLa3chUKptuH8L9l9O5RJ2P0aa7XOwIgToMToorHnZ6B
         Es2oHad/t4YHOMCGtc0dONsz/5Yb/jQkLcDjIgJf/tEJnJ5n6b9W+UuA1lOO9oxSyvm6
         8QTw==
X-Gm-Message-State: AB4q+uEYVFHbPFyg0N29N9OWl+5dA3TglDGzA7kbHjYtlCTsvXqDF/Ij
	w4l5BcchX6r2R8pJaHHdypmRrXMESVb53PkR/7kS75pTY6iK39O6AWnN+1G9PlbhAhE5cLJiyM/
	5s/ueefjEyM+i
X-Gm-Gg: AZFdTZeWNLU1OXtFvF+l4Pc49/QsujACBaKfN9O+V+bOwmYYAwPrFgdWiFqH42yMJbk
	sNJYZgRORqUncxLJFa3kerb0HwmCLKD1Y570QJ/x8USq/niYqVJmufI0NVAKhzJ0JXmBJKIGiov
	fkjju7JSvfRT3JlgDt/LQwQprfNLHf2PgpbOTWAaQlzAA9NHNgZIXMgJtdbLytvy6dUkVdBh28U
	RZwxywQQPNw7TTu00aLQcKS4FdxKggt4cNe4Ty75sN+lh33drvpSxCcrM7fFEduz31XyDSZaj0a
	Rt9xAlPv8h2D1kx41tMfZBEfnHoS6WlwunDeMbMH33vtmfLpIP0WqB4leXEJ4fNxbATXWBiDXrI
	ILhq9nOiCmwj5UHIgClWU1bZ8gP3JFd/1csX6rXPh6jlcxEJCRVJ2qZZBtrYGb5oidU11QCCkkv
	oOPx8i3e+gsWwDXAs9gTg8JsqYBBZDbwdpNJD3hz8oqeCSEsfDM6BztKbJjMWKq1drRIMVhlq52
	Mz2Y6WfJT9PbDfvjW0g6tnyh21IEJ2uy4xnYFII/OaMl6zoWumZ7QuX1b3liRdd4YQhlaqVH+pI
	2v8G37AObVwRLQ7/Y72Bf7h3ywJP1O0K7U5vHXteAYRx9Wu0Qo3MYu2MB06ffQ==
X-Received: by 2002:a05:6000:4a0a:b0:4ed:ae18:d4c3 with SMTP id ffacd0b85a97d-4eee4625afemr4244372f8f.43.1797706870210;
        Sat, 19 Dec 2026 11:01:10 -0800 (PST)
Received: from aurora.localdomain ([194.154.40.91])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4634bsm5881616f8f.19.2026.12.19.11.01.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:01:09 -0800 (PST)
From: Vangelis Tasoulas <vangelis@tasoulas.net>
To: linux-rdma@vger.kernel.org
Cc: zyjzyj2000@gmail.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	vangelis@tasoulas.net,
	vangelis@meta.com,
	wguay@meta.com,
	dagmoxnes@meta.com
Subject: [PATCH 3/3] RDMA/rxe: Complete over-length SENDs with IB_WC_LOC_LEN_ERR
Date: Sat, 19 Dec 2026 21:00:33 +0200
Message-ID: <20261219190033.1659786-4-vangelis@tasoulas.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219190033.1659786-1-vangelis@tasoulas.net>
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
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

A SEND whose data segments sum past the port's maximum message size
is a Local Length Error (IBTA spec 11.6.2), and the work request is
to be completed with IB_WC_LOC_LEN_ERR. rxe_requester() has no check
for it: the WQE instead fails later, in the DMA copy, when the length
runs past the memory region, and the request path stamps it
IB_WC_LOC_QP_OP_ERR.

Check the WQE's length sum in rxe_requester() and complete it with
IB_WC_LOC_LEN_ERR, placing the QP in the error state so the WQEs
behind it flush.

Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>
---
 drivers/infiniband/sw/rxe/rxe_req.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/infiniband/sw/rxe/rxe_req.c b/drivers/infiniband/sw/rxe/rxe_req.c
index add15708dc29..5a79c1dd3a49 100644
--- a/drivers/infiniband/sw/rxe/rxe_req.c
+++ b/drivers/infiniband/sw/rxe/rxe_req.c
@@ -782,6 +782,18 @@ int rxe_requester(struct rxe_qp *qp)
 		goto err;
 	}
 
+	/* A length sum past the port's maximum message size is a Local
+	 * Length Error (IBTA spec 11.6.2): complete the wqe with
+	 * IB_WC_LOC_LEN_ERR and let the error path place the QP in the
+	 * error state, so the wqes behind it flush (Table 83).
+	 */
+	if (unlikely(wqe->dma.length > RXE_PORT_MAX_MSG_SZ)) {
+		rxe_dbg_qp(qp,
+			   "message length exceeds the port maximum (local length error)\n");
+		wqe->status = IB_WC_LOC_LEN_ERR;
+		goto err;
+	}
+
 	if (rxe_wqe_is_fenced(qp, wqe)) {
 		qp->req.wait_fence = 1;
 		goto exit;
-- 
2.43.0

