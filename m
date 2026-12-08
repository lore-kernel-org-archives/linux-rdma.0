Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695014;
	b=vbfygNiHKluGkXdDgxu1MQUnOqD/7uj/qFt64df6vK4TVvOh6VNjrvCeEGZG8BfixL74
	 t27kw0n60kDZaWHKNYv6+JrsOeHiwGX4dL5nc8Qo0OL29IFpb4hE74TmvIyCAt2BPoFRU
	 V7lEktMUMzaJJbMeLWDWUpVxNiOZ3PESSnc20HQw0o7jA5YGopzG4pPDT32RX482aBCk/
	 Yk2pM7zJNLEHJ1BYnOpd5KktGwftoQ1q0ERK4zUvhffRjMRk7IDGpP+DQmCvJ3dKZbjlb
	 xu7tGLFIv+tx+eyVywirQQlC1WzLwHFdqTiDppjeNHZD0Hs6jE/AV21uaZyBXWNZK0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Btn9LI731GvM30rC/67G+EMP8bsCOegZlFdp3u8ydv4=;
	b=jkmxcRq/0G8/ZTXfYinSW34vTH6dIJpEWpEPx1+CDzOa7XAfNlIZ/2sBSU0oePcq5srD
	 /20rbM8GjRZ9PnwccXVoefr+Ba3GLZGFPEUWELuvdk8jJFivvFIJQV0DIRK5xn7VBK/7y
	 ASAwDdkYJi5yIdFszBcYCC7Vt4vNKnG1lXryF6dnq4fnAwYIAhzr/g42sjN++Q2cuiHFI
	 VWVYc/etwI5mseOs878w86cBq9CjC8FT8m8YNjuR+CxkxLkhfA+WT0bhwtT/1SnApufr2
	 0tjqNSwoTHP3jrYkMlBmaIJ+AUzotNQajv9GkGHomTftviJt+qlRAk/K6oLJs9Vu4cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bcb7TROS;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BD9606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 01:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BD9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bcb7TROS
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso625568585a.3
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 17:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796695013; x=1797299813; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Btn9LI731GvM30rC/67G+EMP8bsCOegZlFdp3u8ydv4=;
        b=Bcb7TROSV+UUfZok2nYmQhtGyA2T/Hn77jtjK1AYVV2To2wPWoXe4ulFn6zuPEKSje
         Ik4sf4HCx8XDyLNhB5NoFSwRePJw7igMkQyFXiIhYQVWhF663nhZ7bj03HO3dj0ylM3j
         Zx8XodiePtNWwbeZTZT7tVNvYb1qfkpLDQSjPd7flwIQzesUaBFUyQHk/t5x9hMC6ACW
         2+T/yjiKQzwsAmi2Nc5xzb6DWQ0ne6Qb68wNkcgLQc0evA9Nc8shBKKv3tQj93xXP89v
         TMrxLQmMttGmyDcUD8eqTYMHmgV/5Bjqz4zLSq1uo/FxiE5UPr73MnHS98XtZyhm72Ig
         FGFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796695013; x=1797299813;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Btn9LI731GvM30rC/67G+EMP8bsCOegZlFdp3u8ydv4=;
        b=fHTlu2ikqqzrA+YVwnPDEMGH1S90oAYiOxIZNDu2V+W6kMPdZA3IXn5moyLx7Y1PE5
         U+8ib9kzIvHCx5xoypHenifrKkQzx7vsuyEeLmHDIDW1ZcJ7RSZDb3AgcbXM5OlbTqz7
         88a0hNtybUhmrift9UxS+qJNTD+Ik80ntetUa/8e/eLRRiB3MQpPOVyhnRz9V2I+EJo5
         1Blvuv1hDaWFW582OGyo2nlAJiL0FkMrJJDwBIq0HgYyB98F+cMnCSQTc/AOqzQSTqtx
         TsIiHt+3gFvP4y9KCeanI3K0FGZ/7D5qJbVDNS8ZaS1lVk3ZClzplLiSqt3bfmnnEaSo
         9lxg==
X-Gm-Message-State: APuU4Z91oCKXmUVpA4WwB6GcDhG3n1ASvVP4tIXWLtQmtYMCk6jcYPb1
	5eceMj0QNjZpsmFg0enTVIa4p4TOKZqfhKNs2YFksTXzXQHigqAhoZ8E0FTtgl13/RuQPXVWDMz
	jf8C7s3PLNQ==
X-Received: from qknto7.prod.google.com ([2002:a05:620a:4c87:b0:949:4c6b:168d])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4446:b0:94a:7665:6eac
 with SMTP id af79cd13be357-94a82e102a0mr1930771685a.52.1796695012471; Mon, 07
 Dec 2026 17:56:52 -0800 (PST)
Date: Tue,  8 Dec 2026 01:55:37 +0000
In-Reply-To: <20261208015538.1050656-1-jmoroni@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208015538.1050656-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208015538.1050656-2-jmoroni@google.com>
Subject: [PATCH rdma-next 2/2] RDMA/irdma: Generate IB_EVENT_QP_LAST_WQE_REACHED
 on error transition
From: Jacob Moroni <jmoroni@google.com>
To: tatyana.e.nikolova@intel.com, jgg@ziepe.ca, leon@kernel.org
Cc: linux-rdma@vger.kernel.org, Kang Pu <kpu@google.com>, 
	Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Kang Pu <kpu@google.com>

Per the InfiniBand specification, when a Queue Pair (QP) associated
with a Shared Receive Queue (SRQ) transitions to the Error state, the
driver must generate the IB_EVENT_QP_LAST_WQE_REACHED asynchronous
event once all pre-existing WQEs have been flushed and no further WQE
references remain.

Currently, irdma flushes SQ and RQ WQEs synchronously during the
modify_qp transition to IB_QPS_ERR, but never dispatches
IB_EVENT_QP_LAST_WQE_REACHED. Upper-layer protocols and applications
relying on this event to track SRQ WQE completion (such as
__ib_drain_srq() during nvmet-rdma teardown) hang waiting for the event
until timeout.

Add IRDMA_QP_EVENT_LAST_WQE_REACHED and emit it via
irdma_ib_qp_event() after synchronous WQE flushing completes when an
SRQ-attached QP transitions to IB_QPS_ERR and is not pending
destruction. Also record flush_issued under iwqp->lock so a concurrent
modify_qp does not duplicate the event.

Fixes: 563e1feb5f6e ("RDMA/irdma: Add SRQ support")
Signed-off-by: Kang Pu <kpu@google.com>
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/infiniband/hw/irdma/user.h  | 1 +
 drivers/infiniband/hw/irdma/utils.c | 3 +++
 drivers/infiniband/hw/irdma/verbs.c | 9 ++++++++-
 3 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/irdma/user.h b/drivers/infiniband/hw/irdma/user.h
index c7f115b28498..62e450b87342 100644
--- a/drivers/infiniband/hw/irdma/user.h
+++ b/drivers/infiniband/hw/irdma/user.h
@@ -218,6 +218,7 @@ enum irdma_qp_event_type {
 	IRDMA_QP_EVENT_CATASTROPHIC,
 	IRDMA_QP_EVENT_ACCESS_ERR,
 	IRDMA_QP_EVENT_REQ_ERR,
+	IRDMA_QP_EVENT_LAST_WQE_REACHED,
 };
 
 enum irdma_cmpl_status {
diff --git a/drivers/infiniband/hw/irdma/utils.c b/drivers/infiniband/hw/irdma/utils.c
index c2b89e166ffe..89c83c36f29b 100644
--- a/drivers/infiniband/hw/irdma/utils.c
+++ b/drivers/infiniband/hw/irdma/utils.c
@@ -2374,6 +2374,9 @@ void irdma_ib_qp_event(struct irdma_qp *iwqp, enum irdma_qp_event_type event)
 	case IRDMA_QP_EVENT_REQ_ERR:
 		ibevent.event = IB_EVENT_QP_REQ_ERR;
 		break;
+	case IRDMA_QP_EVENT_LAST_WQE_REACHED:
+		ibevent.event = IB_EVENT_QP_LAST_WQE_REACHED;
+		break;
 	}
 	ibevent.device = iwqp->ibqp.device;
 	ibevent.element.qp = &iwqp->ibqp;
diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 9266dfc278dd..858f8d80b9f7 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -1727,11 +1727,18 @@ int irdma_modify_qp_roce(struct ib_qp *ibqp, struct ib_qp_attr *attr,
 			}
 			if (iwqp->ibqp_state > IB_QPS_SQD &&
 			    !iwqp->flush_issued) {
+				bool last_wqe_event;
+
+				iwqp->flush_issued = 1;
+				last_wqe_event = iwqp->ibqp_state == IB_QPS_ERR;
 				spin_unlock_irqrestore(&iwqp->lock, flags);
 				irdma_flush_wqes(iwqp, IRDMA_FLUSH_SQ |
 						       IRDMA_FLUSH_RQ |
 						       IRDMA_FLUSH_WAIT);
-				iwqp->flush_issued = 1;
+				if (last_wqe_event && iwqp->ibqp.srq &&
+				    !iwqp->sc_qp.qp_uk.destroy_pending)
+					irdma_ib_qp_event(iwqp,
+							  IRDMA_QP_EVENT_LAST_WQE_REACHED);
 			} else {
 				spin_unlock_irqrestore(&iwqp->lock, flags);
 			}
-- 
2.56.1.987.g2ec0ab4260-goog

