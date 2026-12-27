Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344212;
	b=ofvgWWNyCJmSSsk5ODHH9pDeqASIr/drM+i21gIG2UKoCFRcG2++w8CDQ68vdq8SUSwO
	 RWMXky8mVf1rzvhl+IDie9havgXJN+aMYdm12MsWTpIUhGBWhZ7HpHVqQXRhha18a+sg+
	 88NpItKQRKtfgd8XX0wYLVXcydzdRiTsd1vq5YO6RDHZq51Qg2QkWNqlJCmV9myBskGXa
	 yoLjcSyJVUxAMWncB4U9QN/5Mz3+wLMOb0AYIr9M4U+KdtdpMPxWfxjp9tYruakHtVsdz
	 1WrgAY0Bd+U3N2n1pnTQ1aMi40u/9jGJt4VkvCmdA2yatj6T2Gw7AwK/wALVshutbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=x82FU0DDT5554bOAa6aKT09oVEtuVgp7u9gJqTPlVvg=;
	b=Zy8AHsWcAZkAGPKMarxMemwMO2vwMnM+C7UvXRHSFc0lo+Ot+p/ditZJO0bcr4VsYfNd
	 afR0VtOraxdd9olBrVkDSWD3KHwVtOViFBt6R/1G4F2SXkmPynKIWCvhHJ+AKKtoxAGOo
	 aDheIx5okKRcv+3lTOagRKF9LEQE58KHUydLsPV7UBNypCNDcX8zZgeygIJhnKG+c6LVf
	 d85WmjPXILCL3zQ6rb3qnuN5sKv3n+SLqs0GyfovI8/fe2JafMpmUERjhyfvk6gCK2F8f
	 Q8sDvehSPppAToocBydKr+umHJomrTHpEtLbVU7m8/OSbm5FBCN4YLMGHW5Q5rzvepw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zPKr99/h";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F0A606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 04:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPKr99/h
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa699ce1cso7337709eec.1
        for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 20:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798344211; x=1798949011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x82FU0DDT5554bOAa6aKT09oVEtuVgp7u9gJqTPlVvg=;
        b=zPKr99/hXrHqswj4Ro3Zm2L+smtueRW1qUqyceNSBVz7Xq8xSJiZVrQpWuSgymNGQI
         kmWXU+riSMS8+m8Wc2EV2HDJ2OqWbG/s1EGpdbxWmSKpQXCDYKu9uJg7ZYkavFc7v1nA
         P/ifsT0KcWBEL1JBOqP6nzopOcv9mKoZluCnHKKdht5HqCOLs/SrnWH/XdWw1EQF2z7i
         6kmBiR6o3Bcv3+0rWQ/A0HQmV1VwmYRbjbHBDJFX2K0BTPtVO3XpAQQ/YdwYor1P5ep4
         3vM7femT9fi3hRQ9aUfx950Z7ZXhUiiyVm+O6ZaYWliUzjHFPF9tmezfpB2YIA70mfzq
         AglQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798344211; x=1798949011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x82FU0DDT5554bOAa6aKT09oVEtuVgp7u9gJqTPlVvg=;
        b=tr1ikxuSMf86E5omeKYNYzdEc4I16iHQwQMMJiXocjFJmiyCbwL5OcbiRDYIbh2HnU
         wAQpBxWfkETkx4t3qHBJ1Ihigp6/TzppWH+CNbU9jYiiDY25PrM4U29xX3o+rpfUw/Rh
         jNelDPtsaCC9GRs3BLKW0Q/2v4vhvVVd9JpBokIbMi1GxurDcLHURr0qvibEjkt0N+20
         /J6ETuttv8aWQKSJxyh/LuRo6RxbSamrGslVYfxgxib+zaWeFi/Ducj9A1U+dNi664DT
         PBwIDRYaNMpm4bG3NeoKqlbrcFfr9qBtxE/VEoCtasJaUa4MN752BmhpBfh8x+0sAwqD
         z+Tg==
X-Gm-Message-State: AB4q+uEGkZ1pV2lOR3z0jjLGQLQrXUKASWfKMu+vFSQVkEtg5mS2P/2I
	UsA7TsYs2OYfTACkL2+Nh2MIEIRn3IXJBZCasvlmZ/UdZ7m5S3UaRTyrOp4OGFnW
X-Gm-Gg: AZFdTZfLzX8Va8GWlfXsBmWc0UPglMmd9R8MiIEhxoJPD1VXlVd8vZuupZ1l+DyS8Fn
	efgo7138/b8Vxvg0rcxtmctJZRiI4RrcV+p7t5Pbbeyqj3K7hNx03ZGMLUtA9RT5pawrmXNI4bv
	hgXBzOtDH1/+f2Vu+PykXIjxKsWCYcNCub6u5PapWiFIjPWpiboOD1J7+z7OtflARYbtb6/0ru/
	jET039TzedD0BdouPLiT9RiISF/+DavdC3dbEzlplSzXpiGYnCsGZSIGb0HulP7YULpb+Uhqw5K
	fshdhCPHa+p1c6goqEy1ZftONfHOCotFBzS8HGqV/wKSnQwJqq2qPS+ILxR6wJN14T6uHQOVsnZ
	n67xVzUT6ABLGNnkSOwnm/8JmOsIUT1BT6A5rX9AboFUohBslejUzrFw7OUDP+knFDWv6EZ6hJN
	7xZHe0n5BjbGTcmwbjggUTTWqa5n/Bwb71xlLw2GQbjOOCgiRFF8LIXhBOpsKW9lT9pD9zlAJl8
	LmCDPvEe9BRs4/sjnwVFP/GkpbPsxRLjLrqaeCpm6UBoxkZjljo0yjs1slCI9Dhjgnb9oNlag+w
	AW4HJXxLEorKSom0Ul05g7bh58bSMqzw+70aSGCGXvtH08AGjt2dNyIQMw4v/I+jC++mezTmTRF
	sG11fm8vzQqWKVoSpydb3hCat5ky3osgOW4cgR+LNOd7e
X-Received: by 2002:a05:7300:181f:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38b2783ccdfmr24496689eec.9.1798344211385;
        Sat, 26 Dec 2026 20:03:31 -0800 (PST)
Received: from DESKTOP-TQQQPP3 ([211.226.111.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm49033604eec.0.2026.12.26.20.03.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:03:30 -0800 (PST)
From: GeunSoo Son <soovwv@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/cma: Fix a use-after-free in cma_ib_req_handler()
Date: Sun, 27 Dec 2026 13:03:10 +0900
Message-ID: <20261227040310.891478-1-soovwv@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

cma_ib_req_handler() can use an rdma_cm_id that is already freed.

cma_ib_id_from_event() finds the rdma_cm_id for a connection request under
the global lock, but returns it without a reference. The handler uses it
after the lock is dropped. This is safe only if destroying the rdma_cm_id
waits for the handler. In two cases it does not wait:

- It is a listener that shares its IB CM ID. Listeners on the same device,
  port space and port number share one, for example when they listen on
  different addresses. When one of them is destroyed, ib_destroy_cm_id()
  only lowers the share count and returns.

- It is bound to the port but not listening. The lookup can return it too,
  and it has no IB CM ID. Such a request is still rejected; this patch
  only fixes the lifetime.

rdma_destroy_id() can then free it while the handler still uses it:

  BUG: KASAN: slab-use-after-free in cma_ib_req_handler+0xf3f/0x1f48
  Read of size 4 at addr ffff8881055201d4 by task kworker/1:0/25
  Workqueue: ib_cm cm_work_handler
  Call Trace:
   cma_ib_req_handler+0xf3f/0x1f48
   cm_process_work+0x39/0x136
   cm_work_handler+0x3516/0x8235

KASAN also reported writes, when the handler locks and unlocks the
handler_mutex of the freed rdma_cm_id.

An ordinary user with access to /dev/infiniband/rdma_cm, which is 0666 by
default, can cause this with rdma_cm_ids of their own.

To fix it, take a reference while the lock is held, and drop it when the
handler is done with it. rdma_destroy_id() already waits for the last
reference. If the event handler refuses the connection, drop it before
destroying conn_id. Destroying conn_id can wait for its work on cma_wq, and
the work ahead of it there can be destroying the listener and waiting for
this reference.

I led this work and used an AI coding assistant as a tool for research,
code, tests and text.

Fixes: 4c21b5bcef73 ("IB/cma: Add net_dev and private data checks to RDMA CM")
Fixes: 51efe394bcab ("IB/cma: Share ib_cm_ids between rdma_cm_ids")
Cc: stable@vger.kernel.org
Signed-off-by: GeunSoo Son <soovwv@gmail.com>
---
I tested on 204d9a62039b in a virtual machine with rxe, as an ordinary
user, with KASAN and PROVE_LOCKING on. I have no RDMA hardware.

The test destroys and creates one rdma_cm_id in a loop while requests
arrive, and a second one listens on the same port. KASAN reports a
use-after-free without the patch, and nothing with it. Runs with a report:

  port space    without patch    with patch (60 s each)
  TCP           9 of 9           0 of 3, 925221 listeners destroyed
  UDP           6 of 6           0 of 2, 682447 listeners destroyed
  TCP, bound    3 of 3           0 of 1, 436468 rdma_cm_ids destroyed

In the last row the destroyed one is only bound, not listening.

Requests are still handled with the patch: 358375 of the destroyed
listeners had received one, and in a run with two UDP listeners left open
all 37632 connections were established. In two more runs the event handler
refused more than 30000 requests, also with no report.

With only one rdma_cm_id on the port there was no report on either kernel.

The patch also applies on top of Yoav Cohen's pending patch to
cma_ib_id_from_event() [1], which does not change this problem.

A reproducer is available and can be sent privately to the maintainers.

[1] https://lore.kernel.org/r/20261213181107.37439-2-yoav@nvidia.com

 drivers/infiniband/core/cma.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index a872384..49fba7f 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -1904,6 +1904,9 @@ cma_ib_id_from_event(struct ib_cm_id *cm_id,
 				rdma_ps_from_service_id(req->service_id),
 				cma_port_from_service_id(req->service_id));
 	id_priv = cma_find_listener(bind_list, cm_id, ib_event, req, *net_dev);
+	/* The IB CM ID does not keep this rdma_cm_id alive */
+	if (!IS_ERR(id_priv))
+		cma_id_get(id_priv);
 err:
 	rcu_read_unlock();
 	mutex_unlock(&lock);
@@ -2419,7 +2422,7 @@ static int cma_ib_req_handler(struct ib_cm_id *cm_id,
 	trace_cm_req_handler(listen_id, ib_event->event);
 	if (!cma_ib_check_req_qp_type(&listen_id->id, ib_event)) {
 		ret = -EINVAL;
-		goto net_dev_put;
+		goto put_listen_id;
 	}
 
 	mutex_lock(&listen_id->handler_mutex);
@@ -2461,6 +2464,8 @@ static int cma_ib_req_handler(struct ib_cm_id *cm_id,
 		/* Destroy the CM ID by returning a non-zero value. */
 		conn_id->cm_id.ib = NULL;
 		mutex_unlock(&listen_id->handler_mutex);
+		/* Destroying conn_id can wait, so do not hold listen_id here */
+		cma_id_put(listen_id);
 		destroy_id_handler_unlock(conn_id);
 		goto net_dev_put;
 	}
@@ -2475,6 +2480,9 @@ static int cma_ib_req_handler(struct ib_cm_id *cm_id,
 err_unlock:
 	mutex_unlock(&listen_id->handler_mutex);
 
+put_listen_id:
+	cma_id_put(listen_id);
+
 net_dev_put:
 	dev_put(net_dev);
 

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
